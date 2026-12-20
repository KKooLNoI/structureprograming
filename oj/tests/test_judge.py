"""ต้องมี docker + image oj-sandbox (docker build -t oj-sandbox .)"""
import os, sys
import pytest
sys.path.insert(0, os.path.dirname(os.path.dirname(os.path.abspath(__file__))))
import judge

FX = os.path.join(os.path.dirname(os.path.abspath(__file__)), "fixtures")
DEMO = os.path.join(os.path.dirname(os.path.abspath(__file__)), "demo_problems")


def run(fixture, code="W04_05", **override):
    p = judge.load_problem(code, DEMO)
    p.update(override)
    with open(os.path.join(FX, fixture), "rb") as f:
        return judge.judge(f.read(), p)


def verdicts(res):
    return [c["verdict"] for c in res["cases"]]


def test_full_score():
    r = run("sum_ok.c")
    assert r["score"] == 100 and r["passed"] == 5


def test_partial_score():          # int ล้นใน test 4 (hidden) -> ได้ 4/5
    r = run("sum_int.c")
    assert r["status"] == "done" and r["passed"] == 4 and r["score"] == 80.0
    assert verdicts(r)[3] == "fail"


def test_compile_error():
    r = run("ce.c")
    assert r["status"] == "compile_error" and r["score"] == 0 and "error" in r["compile_log"]


def test_tle_infinite_loop():
    r = run("loop.c", time_limit_ms=500)
    assert set(verdicts(r)) == {"tle"} and r["score"] == 0


def test_runtime_error():
    assert set(verdicts(run("crash.c"))) == {"re"}


def test_output_flood_limited():
    assert set(verdicts(run("flood.c", time_limit_ms=2000))) <= {"ole", "tle"}


def test_network_blocked():
    # ต้องไม่มีทางเชื่อมต่อออกได้ -> โปรแกรมพิมพ์ BLOCKED
    p = judge.load_problem("W04_05", DEMO)
    import sandbox
    wd = sandbox.new_workdir()
    try:
        ok, log = sandbox.compile_c(wd, open(os.path.join(FX, "net.c"), "rb").read())
        assert ok, log
        r = sandbox.run_binary(wd, "", 2000, 64)
        assert r.stdout.strip() == "BLOCKED"
    finally:
        import shutil; shutil.rmtree(wd, ignore_errors=True)


def test_filesystem_readonly():
    import sandbox, shutil
    wd = sandbox.new_workdir()
    try:
        ok, log = sandbox.compile_c(wd, open(os.path.join(FX, "writefs.c"), "rb").read())
        assert ok, log
        assert sandbox.run_binary(wd, "", 2000, 64).stdout.strip() == "READONLY"
    finally:
        shutil.rmtree(wd, ignore_errors=True)


def test_fork_bomb_contained():
    r = run("fork.c", time_limit_ms=1000)
    assert "pass" not in verdicts(r)


def test_hidden_cases_do_not_leak():
    r = run("sum_int.c")
    hidden = [c for c in r["cases"] if c["hidden"]]
    assert hidden and all("expected" not in c and "input" not in c and "actual" not in c for c in hidden)


def test_bad_problem_code_rejected():
    with pytest.raises(ValueError):
        judge.load_problem("../etc")
