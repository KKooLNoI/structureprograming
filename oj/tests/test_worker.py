"""ทดสอบ worker กับ Supabase จำลอง (HTTP server) — ยืนยันว่า worker เขียนผลกลับและไม่ทำให้ hidden รั่ว"""
import json, os, sys, threading
from http.server import BaseHTTPRequestHandler, HTTPServer
sys.path.insert(0, os.path.dirname(os.path.dirname(os.path.abspath(__file__))))
import judge, worker

FX = os.path.join(os.path.dirname(os.path.abspath(__file__)), "fixtures")


def make_server(state):
    class H(BaseHTTPRequestHandler):
        def log_message(self, *a): pass
        def _send(self, obj, raw=False):
            b = obj if raw else json.dumps(obj).encode()
            self.send_response(200); self.send_header("Content-Length", str(len(b))); self.end_headers(); self.wfile.write(b)
        def do_POST(self):
            assert self.headers["Authorization"] == "Bearer SECRET"
            self.rfile.read(int(self.headers.get("Content-Length", 0)))
            self._send([state["queue"].pop(0)] if state["queue"] else [])
        def do_GET(self):
            if self.path.startswith("/rest/v1/problems"):
                p = judge.load_problem("W04_05")
                self._send([{"id": 1, "code": "W04_05", "title": p["title"], "language": "C", "time_limit_ms": 1000,
                             "memory_limit_mb": 64, "max_score": "100"}])
            elif self.path.startswith("/rest/v1/test_cases"):
                p = judge.load_problem("W04_05")
                self._send([{"n": c["n"], "input": c["input"], "expected_output": c["expected"], "weight": c["weight"],
                             "is_hidden": c["hidden"]} for c in p["cases"]])
            elif self.path.startswith("/storage/v1/object/submissions/"):
                name = self.path.rsplit("/", 1)[1]
                if name == "missing.c":
                    self.send_response(404); self.send_header("Content-Length", "0"); self.end_headers(); return
                self._send(open(os.path.join(FX, name), "rb").read(), raw=True)
        def do_PATCH(self):
            body = json.loads(self.rfile.read(int(self.headers["Content-Length"])))
            state["results"].append((self.path, body))
            self._send(None, raw=b"")
    return HTTPServer(("127.0.0.1", 0), H)


def run_worker(queue):
    state = {"queue": queue, "results": []}
    srv = make_server(state)
    threading.Thread(target=srv.serve_forever, daemon=True).start()
    db = worker.Supabase(f"http://127.0.0.1:{srv.server_port}", "SECRET")
    while worker.process_one(db):
        pass
    srv.shutdown()
    return state["results"]


def test_worker_grades_and_writes_back():
    res = run_worker([
        {"id": 7, "problem_id": 1, "source_path": "u/sum_ok.c"},
        {"id": 8, "problem_id": 1, "source_path": "u/ce.c"},
        {"id": 9, "problem_id": 1, "source_path": "u/missing.c"},   # ดาวน์โหลดพัง -> status error
    ])
    by_id = {path.split("eq.")[1]: body for path, body in res}
    assert by_id["7"]["status"] == "done" and by_id["7"]["score"] == 100
    assert by_id["8"]["status"] == "compile_error" and by_id["8"]["score"] == 0
    assert by_id["9"]["status"] == "error"
    hidden = [c for c in by_id["7"]["detail_json"]["cases"] if c["hidden"]]
    assert hidden and all("expected" not in c for c in hidden)
