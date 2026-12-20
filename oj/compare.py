"""เปรียบเทียบ output: ตัดช่องว่างท้ายบรรทัดและบรรทัดว่างท้ายไฟล์ก่อนเทียบ"""


def normalize(text: str) -> list[str]:
    lines = [ln.rstrip(" \t\r") for ln in text.replace("\r\n", "\n").split("\n")]
    while lines and lines[-1] == "":
        lines.pop()
    return lines


def outputs_match(actual: str, expected: str, unordered: bool = False) -> bool:
    """unordered=True: เทียบแบบไม่สนลำดับบรรทัด (ใช้กับ SQL ที่ไม่มี ORDER BY)"""
    a, e = normalize(actual), normalize(expected)
    return sorted(a) == sorted(e) if unordered else a == e
