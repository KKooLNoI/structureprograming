# OJ Grader — เฟส 1 (judge CLI)

ตัดสินโค้ด C ด้วย Docker sandbox (`--network none`, read-only, non-root, drop caps, จำกัด mem/cpu/pids, timeout, จำกัด output)

## รัน
```bash
docker build -t oj-sandbox .
python judge.py solution.c --problem W04_05          # แสดงผลและคะแนน
python judge.py solution.c --problem W04_05 --json   # รูปแบบ detail_json
python -m pytest -q tests                            # เทสต์ทั้งหมด (ต้องมี docker)
```

## โจทย์ (`problems/<CODE>/`)
`problem.json` (title, language, time_limit_ms, memory_limit_mb, max_score, `cases`: `{"4": {"weight": 2, "hidden": true}}`) + `in1.txt/out1.txt ...`
ตัวอย่าง: `W04_05` บวกเลข, `W04_06` ค่ามากสุด 3 จำนวน
คะแนน = Σweight ที่ผ่าน / Σweight ทั้งหมด × max_score · hidden test ไม่ส่ง input/expected/actual กลับ

## ไฟล์
`judge.py` CLI+ตัดสิน · `sandbox.py` คอมไพล์/รันใน Docker · `compare.py` ตัวเปรียบเทียบ output

---

---

# ระบบเต็ม (เฟส 2–3) — Docker Compose ในเครื่อง ไม่ใช้ Supabase

```
docker compose:  db (PostgreSQL 16) · web (Next.js) · worker (Python) · sandbox-image (สร้าง image ตรวจโค้ด)
db/schema.sql     ตาราง users/sessions/problems/test_cases/submissions + claim_submission()
db/seed.sql       โจทย์ตัวอย่าง (สร้างจาก problems/ ด้วย `python seed_problems.py > db/seed.sql`)
web/              Next.js + Tailwind: /login, / (โจทย์+อัปโหลด), /score, /submissions, /admin/*
worker.py         ดึง pending จาก Postgres -> judge.py -> เขียนผลกลับ
```

## เริ่มใช้
```bash
cp .env.example .env        # แก้ POSTGRES_PASSWORD (และ WEB_PORT ถ้าต้องการ)
docker compose up -d --build
```
เปิด http://localhost:3000 แล้ว **สมัครบัญชีแรก — ผู้ใช้คนแรกของระบบเป็นแอดมินอัตโนมัติ**
เสร็จแล้วตั้ง `ALLOW_SIGNUP=false` ใน `.env` และ `docker compose up -d` เพื่อปิดรับสมัคร (ถ้าใช้คนเดียว)

คำสั่งที่ใช้บ่อย
```bash
docker compose logs -f worker                         # ดูการตรวจ
docker compose exec -T db psql -U oj oj < db/seed.sql   # อัปเดตโจทย์จากโฟลเดอร์ problems/ (upsert)
docker compose exec db pg_dump -U oj oj > backup.sql    # สำรองข้อมูล
docker compose down                                    # หยุด (ข้อมูลอยู่ใน volume pgdata)
```

## ภาษาและโจทย์
- `language` = `C` | `Python` | `SQL` (ส่ง `.c` / `.py` / `.sql` ตรวจนามสกุลตามภาษาของโจทย์ฝั่งเซิร์ฟเวอร์)
  - Python: ตรวจ syntax ก่อน (พังเป็น Compile Error) แล้วรันใน sandbox
  - SQL: test case `input` = setup SQL → รัน SELECT ของนักศึกษาบน SQLite ในหน่วยความจำ ด้วย authorizer อนุญาตเฉพาะอ่าน
    (ห้าม DROP/INSERT/ATTACH/PRAGMA/load_extension, คำสั่งเดียว) · `compare_mode = unordered` ไม่สนลำดับบรรทัด
- แอดมิน: `/admin/problems` เพิ่ม/แก้โจทย์และ test case · Rejudge ทั้งโจทย์หรือรายการเดียว · `/admin/scores` คะแนนรวม + Export CSV

## ความปลอดภัย
- โค้ดผู้ใช้รันเฉพาะใน sandbox container แยกต่อ test: `--network none`, read-only, non-root, drop caps, จำกัด mem/cpu/pids, timeout, จำกัด output
- โค้ดที่ส่งเก็บในคอลัมน์ `submissions.source_code` (≤100KB, ไม่มีชื่อไฟล์จากผู้ใช้ถึงระบบไฟล์) · test case เฉลยอยู่ฝั่งเซิร์ฟเวอร์ · ผล hidden test ไม่ส่ง input/expected/actual
- สิทธิ์บังคับที่เว็บ: ทุก query ฝั่งผู้ใช้กรองด้วย `user_id` ของ session; หน้า/การกระทำของแอดมินตรวจ `is_admin` ฝั่งเซิร์ฟเวอร์ (ไม่ใช่แอดมิน = 404)
- รหัสผ่านเก็บด้วย scrypt, session เป็น token สุ่มใน cookie httpOnly (เก็บเฉพาะ hash ในฐานข้อมูล)
- Postgres ไม่เปิดพอร์ตออกนอก compose network

## ข้อควรระวัง
- **worker เมานต์ `/var/run/docker.sock`** เพื่อสร้าง sandbox ซึ่งเท่ากับมีสิทธิ์ควบคุม Docker บนเครื่อง
  โค้ดผู้ใช้ไม่เคยรันใน worker เอง (รันใน sandbox ที่จำกัดสิทธิ์) แต่ก็ไม่ควรเปิดระบบนี้ให้คนที่ไม่ไว้ใจใช้งานผ่านอินเทอร์เน็ต
  หากต้องการแยก ให้รัน worker บนเครื่องโดยตรง (`pip install -r requirements.txt && DATABASE_URL=... python worker.py`) แล้วเอา service `worker` ออกจาก compose
- ไม่มี rate limit ตอน login — ใช้ในเครื่อง/วงปิดเท่านั้น หรือวางหลัง reverse proxy ที่มี rate limit
- เปิดจากมือถือนอกบ้าน: ใช้ tunnel (เช่น Cloudflare Tunnel/Tailscale) ไม่ต้องเปิดพอร์ตตรง ๆ และตั้ง `COOKIE_SECURE=true` เมื่อเข้าผ่าน HTTPS
