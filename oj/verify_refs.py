#!/usr/bin/env python3
"""ยืนยันการย้ายโจทย์: รันโค้ดเฉลย (=== ref ใน grader/problems/src/wNN.txt) ผ่านตัวตัดสินใหม่ ทุกข้อต้องได้ 100

  python verify_refs.py [--jobs 4] [CODE ...]
"""
import argparse
import glob
import os
import re
import sys
from concurrent.futures import ThreadPoolExecutor

import judge

SRC = os.path.join(os.path.dirname(os.path.abspath(__file__)), "..", "grader", "problems", "src")


def refs() -> dict:
    out = {}
    for f in sorted(glob.glob(os.path.join(SRC, "w*.txt"))):
        week = int(re.search(r"w(\d+)\.txt", f).group(1))
        cur = None
        for line in open(f, encoding="utf-8").read().replace("\r\n", "\n").split("\n"):
            m = re.match(r"^##### (\S+)\s*$", line)
            if m:
                cur = {"code": f"W{week:02d}_{int(m.group(1)):02d}", "sec": None, "ref": []}
                out[cur["code"]] = cur
                continue
            if cur is None:
                continue
            m = re.match(r"^=== (\w+)\s*$", line)
            if m:
                cur["sec"] = m.group(1)
            elif cur["sec"] == "ref":
                cur["ref"].append(line)
    return {k: "\n".join(v["ref"]).strip() + "\n" for k, v in out.items()}


def main() -> int:
    ap = argparse.ArgumentParser()
    ap.add_argument("codes", nargs="*")
    ap.add_argument("--jobs", type=int, default=4)
    a = ap.parse_args()
    r = refs()
    codes = a.codes or sorted(r)

    def one(code):
        res = judge.judge(r[code].encode(), judge.load_problem(code))
        return code, res

    bad = 0
    with ThreadPoolExecutor(a.jobs) as ex:
        for code, res in ex.map(one, codes):
            ok = res["status"] == "done" and res["score"] == res["max_score"] and not res.get("static")
            if not ok:
                bad += 1
                print(f"FAIL {code}: status={res['status']} score={res['score']} static={res.get('static')} "
                      f"verdicts={[c['verdict'] for c in res['cases']]} {res.get('compile_log', '')[:200]}")
    print(f"ตรวจ {len(codes)} ข้อ ผ่าน {len(codes) - bad} ไม่ผ่าน {bad}")
    return 1 if bad else 0


if __name__ == "__main__":
    sys.exit(main())
