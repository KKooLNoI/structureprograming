#!/usr/bin/env python3
"""นำเข้าโจทย์จากระบบเก่า (grader/problems/data.json) มาเป็นโฟลเดอร์ problems/<CODE>/

  python import_legacy.py [--src ../grader/problems/data.json]

- รหัสโจทย์: W<สัปดาห์ 2 หลัก>_<ข้อ 2 หลัก> เช่น w04-5 -> W04_05
- compare (float/tokens) require forbid ถูกแปลงเป็นฟิลด์เดียวกันใน problem.json
- test ที่ไม่ใช่ sample ถูกตั้งเป็น hidden (ระบบเก่าถือเป็น "test ที่ซ่อนเพิ่ม")
- ตัวอย่าง (sample) ถูกต่อท้ายคำอธิบายโจทย์ เพราะระบบใหม่แสดงเฉพาะ statement
- เขียนทับโฟลเดอร์ของโจทย์ที่นำเข้า (ไม่ลบโฟลเดอร์อื่น) รันซ้ำได้
"""
import argparse
import json
import os
import sys

HERE = os.path.dirname(os.path.abspath(__file__))


def code_of(p: dict) -> str:
    return f"W{int(p['week']):02d}_{int(p['no']):02d}"


def statement_of(p: dict) -> str:
    out = p["statement"].rstrip()
    samples = [t for t in p["tests"] if t["sample"]]
    for i, t in enumerate(samples, 1):
        out += f"\n\nตัวอย่างที่ {i}\ninput:\n{t['input'].rstrip()}\noutput:\n{t['output'].rstrip()}"
    return out


def main(argv=None) -> int:
    ap = argparse.ArgumentParser()
    ap.add_argument("--src", default=os.path.join(HERE, "..", "grader", "problems", "data.json"))
    ap.add_argument("--out", default=os.path.join(HERE, "problems"))
    a = ap.parse_args(argv)
    data = json.load(open(a.src, encoding="utf-8"))
    for p in data:
        d = os.path.join(a.out, code_of(p))
        os.makedirs(d, exist_ok=True)
        meta = {"title": p["title"], "language": "C",
                "time_limit_ms": int(p.get("timeout", 2) * 1000), "memory_limit_mb": 256, "max_score": 100,
                "compare_mode": p.get("compare") or "exact",
                "require": p.get("require", []), "forbid": p.get("forbid", []),
                "statement": statement_of(p),
                "cases": {str(i): {"hidden": True} for i, t in enumerate(p["tests"], 1) if not t["sample"]}}
        with open(os.path.join(d, "problem.json"), "w", encoding="utf-8") as f:
            json.dump(meta, f, ensure_ascii=False, indent=1)
        for i, t in enumerate(p["tests"], 1):
            for name, text in ((f"in{i}.txt", t["input"]), (f"out{i}.txt", t["output"])):
                with open(os.path.join(d, name), "w", encoding="utf-8", newline="") as f:
                    f.write(text)
    print(f"นำเข้า {len(data)} โจทย์ -> {a.out}")
    return 0


if __name__ == "__main__":
    sys.exit(main())
