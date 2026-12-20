"""Python / SQL: ต้องมี docker + oj-sandbox"""
import os, sys
sys.path.insert(0, os.path.dirname(os.path.dirname(os.path.abspath(__file__))))
import judge

FX = os.path.join(os.path.dirname(os.path.abspath(__file__)), "fixtures")
DEMO = os.path.join(os.path.dirname(os.path.abspath(__file__)), "demo_problems")


def run(fixture, code, **override):
    p = judge.load_problem(code, DEMO)
    p.update(override)
    return judge.judge(open(os.path.join(FX, fixture), "rb").read(), p)


def verdicts(r):
    return [c["verdict"] for c in r["cases"]]


def test_python_full_score():
    r = run("fact.py", "W05_01")
    assert r["score"] == 100 and r["passed"] == 5


def test_python_syntax_error_is_compile_error():
    r = run("py_syntax.py", "W05_01")
    assert r["status"] == "compile_error" and "SyntaxError" in r["compile_log"] and r["score"] == 0


def test_python_tle():
    assert set(verdicts(run("py_loop.py", "W05_01", time_limit_ms=500))) == {"tle"}


def test_python_wrong_language_source_fails_to_compile():
    # ส่งโค้ด C ให้โจทย์ Python -> syntax error
    assert run("sum_ok.c", "W05_01")["status"] == "compile_error"


def test_python_network_and_fs_blocked():
    import sandbox, shutil
    for fx, want in (("py_net.py", "BLOCKED"), ("py_write.py", "READONLY")):
        wd = sandbox.new_workdir()
        try:
            ok, log = sandbox.prepare(wd, "Python", open(os.path.join(FX, fx), "rb").read())
            assert ok, log
            assert sandbox.run_binary(wd, "", 4000, 64, "Python").stdout.strip() == want
        finally:
            shutil.rmtree(wd, ignore_errors=True)


def test_sql_full_score():
    r = run("ok.sql", "S01_01")
    assert r["score"] == 100, r


def test_sql_wrong_answer_partial():
    r = run("wrong.sql", "S01_01")        # ใช้ > แทน >= : test 2 (ว่าง) ยังผ่าน
    assert 0 < r["score"] < 100 and verdicts(r)[1] == "pass" and verdicts(r)[0] == "fail"


def test_sql_order_matters_in_exact_but_not_in_unordered():
    assert run("unordered.sql", "S01_01")["score"] < 100
    assert run("unordered.sql", "S01_01", compare_mode="unordered")["score"] == 100


def test_sql_syntax_error_reported():
    r = run("bad.sql", "S01_01")
    first = r["cases"][0]
    assert first["verdict"] == "re" and "SQL error" in first["stderr"] and r["score"] == 0


def test_sql_cannot_modify_or_multi_statement():
    for fx in ("drop.sql", "multi.sql", "attach.sql"):
        r = run(fx, "S01_01")
        assert r["score"] == 0, fx
        assert all(v != "pass" for v in verdicts(r)[:1]), fx
