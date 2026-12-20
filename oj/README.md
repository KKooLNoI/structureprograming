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

# เฟส 2 — เว็บ Next.js + Supabase

```
oj/
  supabase/migrations/001_init.sql   ตาราง + RLS + claim_submission() + view my_scores + bucket 'submissions'
  supabase/seed.sql                  โจทย์/test case (สร้างจาก problems/ ด้วย `python seed_problems.py > supabase/seed.sql`)
  worker.py                          ดึง pending -> ตรวจด้วย judge.py -> เขียนผลกลับ
  web/                               Next.js (App Router) + Tailwind: /login, / (โจทย์+อัปโหลด), /score, /submissions, /submissions/[id]
```

## ตั้งค่า
1. สร้างโปรเจกต์ Supabase → รัน `supabase/migrations/001_init.sql` แล้วรัน `supabase/seed.sql` ใน SQL editor
2. (ทางเลือก) Auth → ปิด "Confirm email" ถ้าอยากสมัครแล้วใช้ได้ทันที
3. เว็บ: `cd web && cp .env.example .env.local` ใส่ URL + anon key แล้ว `npm install && npm run dev`
4. worker (เครื่องที่มี Docker): 
```bash
docker build -t oj-sandbox .
export SUPABASE_URL=... SUPABASE_SERVICE_ROLE_KEY=...   # service_role ใช้ฝั่ง worker เท่านั้น ห้ามใส่ในเว็บ
python worker.py
```

## ความปลอดภัยฝั่งเว็บ
- `test_cases` ไม่มี RLS policy ให้ client → อ่านไม่ได้ · ผลของ hidden test ไม่มี input/expected/actual
- ผู้ใช้เห็น/ส่ง submission ได้เฉพาะของตัวเอง (RLS) และ insert ได้เฉพาะแถว `pending` คะแนน 0
- อัปโหลดผ่าน `/api/submit`: เฉพาะ `.c` ≤ 100KB ตรวจฝั่งเซิร์ฟเวอร์ ตั้งชื่อ `<user_id>/<uuid>.c` เอง; bucket เป็น private จำกัดโฟลเดอร์ตัวเอง
- โค้ดผู้ใช้รันเฉพาะใน Docker sandbox ของ worker

---

# เฟส 3 — Python/SQL, แอดมิน, rejudge, คะแนนรวม

- **ภาษา**: โจทย์มี `language` = `C` | `Python` | `SQL` (ส่ง `.c` / `.py` / `.sql` ตรวจนามสกุลตามภาษาของโจทย์ฝั่งเซิร์ฟเวอร์)
  - Python: ตรวจ syntax ก่อน (พังเป็น Compile Error) แล้วรัน `python3` ใน sandbox เดิม (ไม่มีเครือข่าย, read-only)
  - SQL: test case `input` = setup SQL (CREATE/INSERT) → รัน SELECT ของนักศึกษาบน SQLite ในหน่วยความจำ
    ด้วย authorizer อนุญาตเฉพาะอ่าน (ห้าม DROP/INSERT/ATTACH/PRAGMA/load_extension, คำสั่งเดียว) · output เป็นแถวคั่นด้วย `|`
    `compare_mode = unordered` เทียบแบบไม่สนลำดับบรรทัด (ไม่ต้อง ORDER BY)
  - ตัวอย่าง: `W05_01` (Python แฟกทอเรียล), `S01_01` (SQL)
- **แอดมิน** (`/admin/problems`, `/admin/scores`): เพิ่ม/แก้โจทย์ เพิ่ม/ลบ test case (weight, ซ่อน), Rejudge ทั้งโจทย์ หรือรายการเดียวจากหน้า submission
- **คะแนนรวม**: `/admin/scores` ตารางผู้ใช้ × โจทย์ (คะแนนสูงสุด) + `Export CSV` (BOM ให้ Excel อ่านไทยได้, กัน formula injection)

## ตั้งค่าเพิ่มเติม
1. รัน `supabase/migrations/002_phase3.sql` แล้วรัน `supabase/seed.sql` ใหม่ (`python seed_problems.py > supabase/seed.sql`)
2. ตั้งตัวเองเป็นแอดมิน (ทำใน SQL editor เท่านั้น — ผู้ใช้แก้ `is_admin` เองไม่ได้):
```sql
update public.profiles set is_admin = true where id = (select id from auth.users where email = 'you@example.com');
```
3. worker เดิมใช้ได้เลย (อ่านภาษาและ compare_mode จากตาราง `problems`)
