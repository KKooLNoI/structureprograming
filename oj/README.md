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
