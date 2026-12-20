#!/usr/bin/env python3
"""Judge worker: ดึง submission pending จาก Supabase ไปตรวจทีละงาน (ใช้ service_role key ฝั่ง worker เท่านั้น)

env: SUPABASE_URL, SUPABASE_SERVICE_ROLE_KEY, [POLL_SECONDS=2]
รัน:  python worker.py          (หรือ --once เพื่อตรวจ 1 งานแล้วออก)
"""
import argparse
import json
import os
import sys
import time
import traceback
import urllib.error
import urllib.parse
import urllib.request

import judge


class Supabase:
    def __init__(self, url: str, key: str):
        self.url, self.key = url.rstrip("/"), key

    def _req(self, method, path, body=None, headers=None, raw=False):
        h = {"apikey": self.key, "Authorization": f"Bearer {self.key}", **(headers or {})}
        data = None
        if body is not None:
            data = json.dumps(body).encode()
            h["Content-Type"] = "application/json"
        req = urllib.request.Request(self.url + path, data=data, method=method, headers=h)
        with urllib.request.urlopen(req, timeout=30) as r:
            payload = r.read()
        return payload if raw else (json.loads(payload) if payload else None)

    def claim(self):
        rows = self._req("POST", "/rest/v1/rpc/claim_submission", {})
        return rows[0] if rows else None

    def problem(self, problem_id: int):
        rows = self._req("GET", f"/rest/v1/problems?id=eq.{problem_id}&select=*")
        if not rows:
            raise LookupError(f"ไม่พบโจทย์ {problem_id}")
        p = rows[0]
        cases = self._req("GET", f"/rest/v1/test_cases?problem_id=eq.{problem_id}&select=*&order=n")
        return {"code": p["code"], "title": p["title"], "language": p["language"],
                "time_limit_ms": p["time_limit_ms"], "memory_limit_mb": p["memory_limit_mb"],
                "max_score": float(p["max_score"]), "compare_mode": p.get("compare_mode", "exact"),
                "statement": p.get("statement", ""),
                "cases": [{"n": c["n"], "input": c["input"], "expected": c["expected_output"],
                           "weight": c["weight"], "hidden": c["is_hidden"]} for c in cases]}

    def download(self, path: str) -> bytes:
        return self._req("GET", "/storage/v1/object/submissions/" + urllib.parse.quote(path), raw=True)

    def finish(self, sid: int, status: str, score: float, detail: dict):
        self._req("PATCH", f"/rest/v1/submissions?id=eq.{sid}",
                  {"status": status, "score": score, "detail_json": detail},
                  headers={"Prefer": "return=minimal"})


def process_one(db: Supabase) -> bool:
    sub = db.claim()
    if not sub:
        return False
    sid = sub["id"]
    try:
        problem = db.problem(sub["problem_id"])
        res = judge.judge(db.download(sub["source_path"]), problem)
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
    db = Supabase(os.environ["SUPABASE_URL"], os.environ["SUPABASE_SERVICE_ROLE_KEY"])
    poll = float(os.environ.get("POLL_SECONDS", "2"))
    while True:
        try:
            worked = process_one(db)
        except (urllib.error.URLError, OSError) as e:
            print("network error:", e, file=sys.stderr, flush=True)
            worked = False
        if a.once:
            return 0
        if not worked:
            time.sleep(poll)


if __name__ == "__main__":
    sys.exit(main())
