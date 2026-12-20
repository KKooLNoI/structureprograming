"""ทดสอบตรรกะ worker ด้วย DB จำลอง (ของจริงทดสอบผ่าน docker compose — ดู README)"""
import os, sys
sys.path.insert(0, os.path.dirname(os.path.dirname(os.path.abspath(__file__))))
import judge, worker

FX = os.path.join(os.path.dirname(os.path.abspath(__file__)), "fixtures")
DEMO = os.path.join(os.path.dirname(os.path.abspath(__file__)), "demo_problems")


class FakeDb:
    def __init__(self, queue):
        self.queue, self.results = queue, {}

    def claim(self):
        return self.queue.pop(0) if self.queue else None

    def problem(self, pid):
        return judge.load_problem("W04_05", DEMO)

    def finish(self, sid, status, score, detail):
        self.results[sid] = (status, score, detail)


def sub(i, fixture):
    src = open(os.path.join(FX, fixture), encoding="utf-8").read() if fixture else None
    return {"id": i, "problem_id": 1, "source_code": src}


def test_worker_grades_and_writes_back():
    db = FakeDb([sub(7, "sum_ok.c"), sub(8, "ce.c"), sub(9, None)])   # 9: source เป็น None -> error
    while worker.process_one(db):
        pass
    assert db.results[7][0] == "done" and db.results[7][1] == 100
    assert db.results[8][0] == "compile_error" and db.results[8][1] == 0
    assert db.results[9][0] == "error"
    hidden = [c for c in db.results[7][2]["cases"] if c["hidden"]]
    assert hidden and all("expected" not in c for c in hidden)
