#!/usr/bin/env python3
"""ตัดสินโค้ดนักศึกษา:  python judge.py solution.c --problem W04_05 [--json]"""
import argparse
import json
import os
import re
import shutil
import sys

import sandbox
from compare import outputs_match

PROBLEMS_DIR = os.path.join(os.path.dirname(os.path.abspath(__file__)), "problems")

STATUS_TH = {"pass": "PASS", "fail": "WA", "tle": "TLE", "re": "RE", "ole": "OLE", "mle": "MLE"}


def load_problem(code: str, root: str = PROBLEMS_DIR) -> dict:
    if not code.replace("_", "").isalnum():          # กัน path traversal
        raise ValueError(f"รหัสโจทย์ไม่ถูกต้อง: {code}")
    d = os.path.join(root, code)
    with open(os.path.join(d, "problem.json"), encoding="utf-8") as f:
        meta = json.load(f)
    cases_meta = meta.get("cases", {})
    cases, n = [], 1
    while os.path.exists(os.path.join(d, f"in{n}.txt")):
        with open(os.path.join(d, f"in{n}.txt"), encoding="utf-8") as f:
            inp = f.read()
        with open(os.path.join(d, f"out{n}.txt"), encoding="utf-8") as f:
            out = f.read()
        cm = cases_meta.get(str(n), {})
        cases.append({"n": n, "input": inp, "expected": out,
                      "weight": cm.get("weight", 1), "hidden": cm.get("hidden", False)})
        n += 1
    if not cases:
        raise ValueError(f"โจทย์ {code} ไม่มี test case")
    return {"code": code, "title": meta.get("title", code), "language": meta.get("language", "C"),
            "time_limit_ms": meta.get("time_limit_ms", 1000),
            "memory_limit_mb": meta.get("memory_limit_mb", 64),
            "max_score": meta.get("max_score", 100),
            "compare_mode": meta.get("compare_mode", "exact"),
            "require": meta.get("require", []), "forbid": meta.get("forbid", []),
            "statement": meta.get("statement", ""), "cases": cases}


EXT = {"C": ".c", "Python": ".py", "SQL": ".sql"}

# ตัดคอมเมนต์และ string/char literal ในรอบเดียว (กัน // ใน string ถูกมองเป็นคอมเมนต์)
_CODE_TOKEN = re.compile(r"""//[^\n]*|/\*[\s\S]*?\*/|"(?:\\.|[^"\\\n])*"|'(?:\\.|[^'\\\n])*'""")


def strip_code(src: str) -> str:
    def repl(m):
        t = m.group(0)
        return '""' if t[0] == '"' else "''" if t[0] == "'" else " "
    return _CODE_TOKEN.sub(repl, src)


def static_checks(code: str, problem: dict) -> list[str]:
    """กฎโครงสร้างโค้ด (เฉพาะ C): ต้องมีฟังก์ชันที่กำหนด / ห้ามใช้คำที่กำหนด"""
    if problem.get("language", "C") != "C":
        return []
    src, issues = strip_code(code), []
    for fn in problem.get("require") or []:
        if not re.search(r"\b" + re.escape(fn) + r"\s*\([^;{}]*\)\s*\{", src):
            issues.append(f"ต้องมีฟังก์ชันชื่อ {fn}()")
    for kw in problem.get("forbid") or []:
        if re.search(r"\b" + re.escape(kw) + r"\b", src):
            issues.append(f"ห้ามใช้ {kw} ในข้อนี้")
    return issues


def judge(source: bytes, problem: dict) -> dict:
    """คืน dict (ใช้เป็น detail_json ได้) — hidden test ไม่ส่ง expected/input กลับ"""
    lang = problem.get("language", "C")
    mode = problem.get("compare_mode", "exact")
    wd = sandbox.new_workdir()
    try:
        ok, log = sandbox.prepare(wd, lang, source)
        if not ok:
            return {"status": "compile_error", "score": 0, "max_score": problem["max_score"],
                    "compile_log": log, "cases": []}
        total_w = sum(c["weight"] for c in problem["cases"])
        got_w, results = 0, []
        for c in problem["cases"]:
            r = sandbox.run_binary(wd, c["input"], problem["time_limit_ms"], problem["memory_limit_mb"], lang)
            if r.status == "ok":
                verdict = "pass" if outputs_match(r.stdout, c["expected"], mode) else "fail"
            else:
                verdict = r.status
            if verdict == "pass":
                got_w += c["weight"]
            item = {"n": c["n"], "verdict": verdict, "ms": r.ms, "hidden": c["hidden"]}
            if not c["hidden"]:
                item.update(input=c["input"], expected=c["expected"], actual=r.stdout[:2000],
                            stderr=r.stderr[:500])
            results.append(item)
        score = round(got_w / total_w * problem["max_score"], 2)
        issues = static_checks(source.decode("utf-8", "replace"), problem)
        if issues:      # ผ่าน test แต่ผิดกฎโครงสร้างโค้ด -> ไม่ได้คะแนน (เหมือนสถานะ RULE ของระบบเก่า)
            score = 0
        return {"status": "done", "score": score, "max_score": problem["max_score"], "static": issues,
                "passed": sum(1 for x in results if x["verdict"] == "pass"),
                "total": len(results), "cases": results}
    finally:
        shutil.rmtree(wd, ignore_errors=True)


def print_report(problem: dict, res: dict) -> None:
    print(f"โจทย์ {problem['code']}: {problem['title']}")
    if res["status"] == "compile_error":
        print("Compile Error\n" + res["compile_log"])
    else:
        for c in res["cases"]:
            tag = STATUS_TH[c["verdict"]]
            print(f"  test {c['n']}{' (hidden)' if c['hidden'] else ''}: {tag} ({c['ms']} ms)")
            if c["verdict"] == "fail" and not c["hidden"]:
                print(f"    expected: {c['expected']!r}\n    actual:   {c['actual']!r}")
        print(f"ผ่าน {res['passed']}/{res['total']} test case")
        for msg in res.get("static", []):
            print(f"  ผิดกฎ: {msg}")
    print(f"คะแนน: {res['score']}/{res['max_score']}")


def main(argv=None) -> int:
    ap = argparse.ArgumentParser()
    ap.add_argument("source")
    ap.add_argument("--problem", required=True)
    ap.add_argument("--json", action="store_true")
    a = ap.parse_args(argv)
    problem = load_problem(a.problem)
    want = EXT.get(problem["language"])
    if not want or not a.source.endswith(want):
        print(f"โจทย์นี้ต้องส่งไฟล์ {want} ({problem['language']})", file=sys.stderr)
        return 2
    with open(a.source, "rb") as f:
        src = f.read()
    res = judge(src, problem)
    print(json.dumps(res, ensure_ascii=False, indent=2)) if a.json else print_report(problem, res)
    return 0


if __name__ == "__main__":
    sys.exit(main())
