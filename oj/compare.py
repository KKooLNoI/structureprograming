"""เปรียบเทียบ output  (โหมดเดียวกับระบบเก่า + unordered สำหรับ SQL)

exact      ตัดช่องว่างท้ายบรรทัดและบรรทัดว่างท้ายไฟล์ แล้วเทียบทีละบรรทัด
unordered  เหมือน exact แต่ไม่สนลำดับบรรทัด
tokens     เทียบทีละคำ (ไม่สนช่องว่าง/ขึ้นบรรทัดใหม่)
float      เทียบทีละคำ ตัวเลขคลาดเคลื่อนได้ 1e-5 (เช่น float กับ double)
"""
import math
import re

MODES = ("exact", "unordered", "tokens", "float")
_NUM = re.compile(r"^[+-]?(\d+\.?\d*|\.\d+)([eE][+-]?\d+)?$")


def normalize(text: str) -> list[str]:
    lines = [ln.rstrip(" \t\r") for ln in text.replace("\r\n", "\n").split("\n")]
    while lines and lines[-1] == "":
        lines.pop()
    return lines


def _float_eq(a: str, b: str) -> bool:
    if a == b:
        return True
    if not (_NUM.match(a) and _NUM.match(b)):
        return False
    x, y = float(a), float(b)
    return math.isfinite(x) and math.isfinite(y) and abs(x - y) <= 1e-5 * max(1.0, abs(x))


def outputs_match(actual: str, expected: str, mode="exact") -> bool:
    if mode is True:          # เข้ากับโค้ดเก่าที่ส่ง unordered=True
        mode = "unordered"
    elif mode is False or mode is None:
        mode = "exact"
    if mode == "tokens":
        return actual.split() == expected.split()
    if mode == "float":
        a, e = expected.split(), actual.split()
        return len(a) == len(e) and all(_float_eq(x, y) for x, y in zip(a, e))
    a, e = normalize(actual), normalize(expected)
    return sorted(a) == sorted(e) if mode == "unordered" else a == e
