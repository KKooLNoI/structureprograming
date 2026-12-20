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

## โจทย์เดิมจากระบบเก่า (119 ข้อ) และกฎโครงสร้างโค้ด
- `python import_legacy.py` แปลง `grader/problems/data.json` เป็นโฟลเดอร์ `problems/Wสัปดาห์_ข้อ/` (เช่น `w04-5` → `W04_05`)
  แล้ว `python seed_problems.py > db/seed.sql` เพื่อโหลดเข้าฐานข้อมูล (test ที่ไม่ใช่ตัวอย่างถูกตั้งเป็น hidden, ตัวอย่างต่อท้ายคำอธิบายโจทย์)
- `python verify_refs.py` รันโค้ดเฉลยของระบบเก่าผ่านตัวตัดสินใหม่ — ครบ 119/119 ข้อได้เต็ม
- โหมดเทียบ output: `exact` · `tokens` (ทีละคำ) · `float` (คลาดเคลื่อน 1e-5) · `unordered` (ไม่สนลำดับบรรทัด)
- กฎโครงสร้างโค้ด (C): `require` ต้องมีฟังก์ชันชื่อที่กำหนด, `forbid` ห้ามใช้คำที่กำหนด (ตัดคอมเมนต์/string ก่อนตรวจ)
  **ผ่านทุก test แต่ผิดกฎ = 0 คะแนน** (ระบบเก่าแสดงเป็นสถานะ RULE ไม่มีคะแนน) หน้าผลลัพธ์แสดงข้อความกฎที่ผิด
  ตั้งค่าได้ในหน้าแอดมินของแต่ละโจทย์
- ฐานข้อมูลที่สร้างไว้ก่อนหน้านี้ ให้รัน `docker compose exec -T db psql -U oj oj < db/migrations/003_rules_ratelimit.sql`
  แล้วรัน `db/seed.sql` อีกครั้ง

## Rate limit
- login: ผิดครบ 5 ครั้งใน 15 นาที (ต่ออีเมล) → ถูกบล็อกจนครบ 15 นาทีนับจากครั้งแรก แม้ใส่รหัสถูก; ล็อกอินสำเร็จจะล้างตัวนับ
  และถ้ารู้ IP จะจำกัด 30 ครั้ง/15 นาทีต่อ IP ด้วย · สมัครสมาชิก: 10 ครั้ง/ชั่วโมงต่อ IP
- เก็บใน PostgreSQL (ตาราง `login_failures`) จึงไม่หายเมื่อรีสตาร์ท
- IP อ่านจาก `X-Forwarded-For` เฉพาะเมื่อตั้ง `TRUST_PROXY=true` (อยู่หลัง tunnel/reverse proxy ของเราเอง) — ถ้าไม่ตั้ง จะจำกัดเฉพาะต่ออีเมล
  (ข้อแลกเปลี่ยน: คนอื่นพิมพ์รหัสผิดใส่อีเมลของคุณ 5 ครั้งก็ล็อกคุณได้ 15 นาที)

## เปิดเครื่องแล้วรันเอง (auto-start)
ทุก service ตั้ง `restart: unless-stopped` ไว้แล้ว — เมื่อ Docker เริ่มทำงาน db/web/worker จะขึ้นเองโดยไม่ต้องสั่งอะไร
(ทดสอบแล้ว: หยุด Docker daemon แล้วเปิดใหม่ ทั้งสามตัวกลับมาเอง ข้อมูลและประวัติการส่งยังอยู่ และ worker ลองเชื่อมฐานข้อมูลซ้ำจนติดเอง)
สิ่งที่ต้องตั้งคือให้ **Docker เองเปิดอัตโนมัติ**:

- **macOS (Docker Desktop):** Settings → General → ติ๊ก *Start Docker Desktop when you sign in to your computer*
  - Docker Desktop เริ่มตอน **login** ไม่ใช่ตอนบูต ถ้าเครื่องต้องรันโดยไม่มีคนนั่งหน้าจอ ให้เปิด Automatic login (System Settings → Users & Groups)
  - เครื่องต้องไม่หลับ: System Settings → Battery/Energy → ตั้งไม่ให้หลับเมื่อเสียบสายไฟ (หรือรัน `caffeinate -s` ค้างไว้) และอย่าปิดฝาเครื่อง
- **Windows (Docker Desktop):** ติ๊กตัวเลือกเดียวกันใน Settings → General
- **Linux/VPS:** `sudo systemctl enable --now docker` (Ubuntu ที่ติดตั้ง Docker Engine จะเปิดไว้ให้อยู่แล้ว)
- ถ้าใช้ Cloudflare Tunnel เข้าจากนอกบ้าน ให้ติดตั้งเป็นบริการด้วย (`sudo cloudflared service install <token>` บน Linux, `brew services start cloudflared` บน macOS) ไม่งั้นต้องรันเองทุกครั้ง

หมายเหตุ: ถ้าเคยสั่ง `docker compose down` หรือกด Stop เอง container จะไม่ขึ้นเองจนกว่าจะสั่ง `docker compose up -d` อีกครั้ง
(ใช้ `docker compose restart` หรือรีบูตเครื่องได้ตามปกติ) ตรวจสถานะด้วย `docker compose ps`

## ใช้งานจากนอกบ้านแบบไม่เสียเงิน
ระบบรันบนเครื่องคุณ (ฟรี) แล้วเลือกวิธีเข้าถึงจากมือถือ:

**A. Tailscale (แนะนำ — ฟรี, ลิงก์คงที่, ไม่เปิดสู่อินเทอร์เน็ต)**
1. สมัคร tailscale.com (ฟรีสำหรับใช้ส่วนตัว) ติดตั้งแอปบน Mac และมือถือ แล้ว login บัญชีเดียวกัน
2. เปิดจากมือถือที่ `http://<ชื่อเครื่อง Mac>:<WEB_PORT>` (ดูชื่อเครื่องในแอป Tailscale) — ทราฟฟิกเข้ารหัสด้วย WireGuard จึงไม่ต้อง HTTPS
3. ถ้าอยากให้คนอื่นที่ไม่มี Tailscale เปิดได้ ใช้ `tailscale funnel <WEB_PORT>` จะได้ลิงก์ `https://<เครื่อง>.<tailnet>.ts.net` คงที่ (ฟรีเช่นกัน; ตั้ง `COOKIE_SECURE=true` `TRUST_PROXY=true`)

**B. Cloudflare Quick Tunnel (ฟรี ไม่ต้องสมัคร แต่ลิงก์เปลี่ยนทุกครั้งที่เริ่มใหม่)**
```bash
# ใน .env: COOKIE_SECURE=true และ TRUST_PROXY=true
docker compose --profile tunnel up -d
docker compose logs tunnel | grep -o 'https://[a-z0-9-]*.trycloudflare.com'
```
ลิงก์สาธารณะ ใครรู้ก็เปิดหน้า login ได้ — แนะนำ `ALLOW_SIGNUP=false` หลังสมัครบัญชีของคุณแล้ว (Cloudflare ระบุว่า Quick Tunnel ไม่รับประกันความพร้อมใช้งาน เหมาะกับใช้ส่วนตัว)

**C. เซิร์ฟเวอร์บนคลาวด์ฟรีจริง:** Oracle Cloud *Always Free* (VM ARM ฟรีถาวร) ติดตั้ง Docker แล้วทำตามขั้นตอนเดียวกับด้านบนได้เลย
แต่ต้องใส่บัตรยืนยันตัวตนตอนสมัคร (ไม่ตัดเงินถ้าอยู่ในโควตาฟรี) และบางภูมิภาคจองเครื่องฟรีไม่ได้ ส่วน Render/Railway/Vercel รัน worker ไม่ได้เพราะไม่มี Docker daemon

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
- เปิดจากมือถือนอกบ้าน: ใช้ tunnel (เช่น Cloudflare Tunnel/Tailscale) ไม่ต้องเปิดพอร์ตตรง ๆ และตั้ง `COOKIE_SECURE=true` เมื่อเข้าผ่าน HTTPS

## รันบน Supabase + Vercel
- ฐานข้อมูล: สคีมา `oj` ใน Supabase (role `oj_app`) · เว็บ: Vercel (root `oj/web`)
- env ที่ Vercel: `DATABASE_URL` (Transaction pooler, พอร์ต 6543), `PGSSL=no-verify`, `PG_POOL_MAX=2`, `COOKIE_SECURE=true`, `TRUST_PROXY=true`, `ADMIN_EMAIL` (username แอดมินคนแรก)
- worker ยังต้องรันบนเครื่องที่มี Docker โดยตั้ง `DATABASE_URL` ให้ชี้ Supabase
