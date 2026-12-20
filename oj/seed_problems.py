#!/usr/bin/env python3
"""สร้าง db/seed.sql จากโฟลเดอร์ problems/ :  python seed_problems.py > db/seed.sql"""
import os
import sys
import judge


def q(s: str) -> str:
    return "'" + s.replace("'", "''") + "'"


def arr(items) -> str:
    return "array[" + ",".join(q(x) for x in items) + "]::text[]"


def main():
    for code in sorted(os.listdir(judge.PROBLEMS_DIR)):
        p = judge.load_problem(code)
        print(f"insert into problems (code,title,language,time_limit_ms,memory_limit_mb,max_score,statement,compare_mode,require_fns,forbid_kw) "
              f"values ({q(code)},{q(p['title'])},{q(p['language'])},{p['time_limit_ms']},{p['memory_limit_mb']},{p['max_score']},{q(p.get('statement',''))},{q(p['compare_mode'])},{arr(p['require'])},{arr(p['forbid'])}) "
              f"on conflict (code) do update set title=excluded.title, time_limit_ms=excluded.time_limit_ms, "
              f"memory_limit_mb=excluded.memory_limit_mb, max_score=excluded.max_score, statement=excluded.statement, compare_mode=excluded.compare_mode, require_fns=excluded.require_fns, forbid_kw=excluded.forbid_kw;")
        for c in p["cases"]:
            print(f"insert into test_cases (problem_id,n,input,expected_output,weight,is_hidden) "
                  f"select id,{c['n']},{q(c['input'])},{q(c['expected'])},{c['weight']},{str(c['hidden']).lower()} "
                  f"from problems where code={q(code)} "
                  f"on conflict (problem_id,n) do update set input=excluded.input, expected_output=excluded.expected_output, "
                  f"weight=excluded.weight, is_hidden=excluded.is_hidden;")


if __name__ == "__main__":
    sys.exit(main())
