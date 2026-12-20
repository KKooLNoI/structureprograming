import os, sys
sys.path.insert(0, os.path.dirname(os.path.dirname(os.path.abspath(__file__))))
from compare import outputs_match, normalize


def test_trailing_spaces_and_blank_lines_ignored():
    assert outputs_match("3  \n\n\n", "3\n")
    assert outputs_match("a b\r\nc \n", "a b\nc")


def test_leading_and_inner_differences_matter():
    assert not outputs_match(" 3\n", "3\n")
    assert not outputs_match("a\n\nb\n", "a\nb\n")
    assert not outputs_match("3\n4\n", "3\n")


def test_empty():
    assert outputs_match("", "\n\n")
    assert normalize("") == []
