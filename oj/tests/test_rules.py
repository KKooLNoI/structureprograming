"""กฎโครงสร้างโค้ด (require/forbid) และโหมดเทียบ output ที่ย้ายมาจากระบบเก่า"""
import os, sys
sys.path.insert(0, os.path.dirname(os.path.dirname(os.path.abspath(__file__))))
import judge
from compare import outputs_match

FX = os.path.join(os.path.dirname(os.path.abspath(__file__)), "fixtures")
DEMO = os.path.join(os.path.dirname(os.path.abspath(__file__)), "demo_problems")


def run(fixture):
    return judge.judge(open(os.path.join(FX, fixture), "rb").read(), judge.load_problem("R01_01", DEMO))


def test_rules_ok_full_score():
    r = run("rule_ok.c")
    assert r["score"] == 100 and r["static"] == []


def test_forbidden_loop_zero_score_even_if_all_tests_pass():
    r = run("rule_loop.c")
    assert r["passed"] == r["total"] and r["score"] == 0 and r["static"] == ["ห้ามใช้ for ในข้อนี้"]


def test_missing_required_function():
    r = run("rule_nofunc.c")
    assert r["passed"] == r["total"] and r["score"] == 0 and r["static"] == ["ต้องมีฟังก์ชันชื่อ total()"]


def test_comments_and_strings_ignored():
    # คำว่า for/while อยู่ในคอมเมนต์และ string เท่านั้น -> ไม่ผิดกฎ
    r = run("rule_tricky.c")
    assert r["static"] == []


def test_compare_float_tolerance():
    assert outputs_match("3.141592\n", "3.14159265\n", "float")
    assert not outputs_match("3.15\n", "3.14159\n", "float")
    assert outputs_match("1e3 2", "1000 2.000001", "float")
    assert not outputs_match("abc", "abd", "float")
    assert not outputs_match("1 2", "1 2 3", "float")


def test_compare_tokens_ignores_whitespace_layout():
    assert outputs_match("1  2\n3", "1 2 3\n", "tokens")
    assert not outputs_match("1 2 3", "1 2 4", "tokens")


def test_compare_nan_inf_not_treated_as_numbers():
    assert not outputs_match("nan", "1", "float")
    assert outputs_match("nan", "nan", "float")
