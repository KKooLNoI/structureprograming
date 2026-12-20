#!/usr/bin/env python3
"""Judge worker: ดึง submission pending จาก PostgreSQL ไปตรวจทีละงาน

env: DATABASE_URL, [POLL_SECONDS=2]
รัน:  python worker.py          (หรือ --once เพื่อตรวจ 1 งานแล้วออก)
"""
import argparse
import os
import sys
import time
import traceback

import judge


class Db:
    def __init__(self, url: str):
        import psycopg
        from psycopg.rows import dict_row
        self.psycopg = psycopg
        self.url = url
        self.conn = psycopg.connect(url, autocommit=True, row_factory=dict_row)

    def _c(self):
        if self.conn.closed:
            self.conn = self.psycopg.connect(self.url, autocommit=True, row_factory=self.conn.row_factory)
        return self.conn

    def claim(self):
        return self._c().execute("select * from claim_submission()").fetchone()

    def problem(self, problem_id: int):
        c = self._c()
        p = c.execute("select * from problems where id = %s", (problem_id,)).fetchone()
        if not p:
            raise LookupError(f"ไม่พบโจทย์ {problem_id}")
        cases = c.execute("select * from test_cases where problem_id = %s order by n", (problem_id,)).fetchall()
        return {"code": p["code"], "title": p["title"], "language": p["language"],
                "time_limit_ms": p["time_limit_ms"], "memory_limit_mb": p["memory_limit_mb"],
                "max_score": float(p["max_score"]), "compare_mode": p["compare_mode"],
                "require": list(p["require_fns"]), "forbid": list(p["forbid_kw"]),
                "statement": p["statement"],
                "cases": [{"n": x["n"], "input": x["input"], "expected": x["expected_output"],
                           "weight": x["weight"], "hidden": x["is_hidden"]} for x in cases]}

    def finish(self, sid: int, status: str, score: float, detail: dict):
        from psycopg.types.json import Jsonb
        self._c().execute("update submissions set status=%s, score=%s, detail_json=%s where id=%s",
                          (status, score, Jsonb(detail), sid))


def process_one(db) -> bool:
    sub = db.claim()
    if not sub:
        return False
    sid = sub["id"]
    try:
        problem = db.problem(sub["problem_id"])
        res = judge.judge(sub["source_code"].encode("utf-8"), problem)
        status = "compile_error" if res["status"] == "compile_error" else "done"
        db.finish(sid, status, res["score"], res)
        print(f"[{sid}] {status} score={res['score']}", flush=True)
    except Exception as e:  # ไม่ให้ worker ตาย และไม่ปล่อยงานค้าง running
        traceback.print_exc()
        db.finish(sid, "error", 0, {"error": type(e).__name__})
    return True


def main(argv=None) -> int:
    ap = argparse.ArgumentParser()
    ap.add_argument("--once", action="store_true")
    a = ap.parse_args(argv)
    poll = float(os.environ.get("POLL_SECONDS", "2"))
    db = None
    while True:
        try:
            db = db or Db(os.environ["DATABASE_URL"])
            worked = process_one(db)
        except Exception as e:  # DB หลุด/ยังไม่พร้อม -> ลองใหม่
            print("db error:", e, file=sys.stderr, flush=True)
            db, worked = None, False
        if a.once:
            return 0
        if not worked:
            time.sleep(poll)


if __name__ == "__main__":
    sys.exit(main())
