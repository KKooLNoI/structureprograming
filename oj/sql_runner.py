"""รันใน sandbox: สร้าง SQLite ในหน่วยความจำจาก setup SQL (stdin) แล้วรันคำสั่ง SELECT ของนักศึกษา
ใช้ authorizer อนุญาตเฉพาะอ่านข้อมูล (ห้าม INSERT/DROP/ATTACH/PRAGMA ฯลฯ) และอนุญาตคำสั่งเดียว
ผลลัพธ์: หนึ่งแถวต่อบรรทัด คั่นคอลัมน์ด้วย |  (NULL แสดงเป็น NULL)"""
import sqlite3
import sys

ALLOWED = {sqlite3.SQLITE_SELECT, sqlite3.SQLITE_READ, sqlite3.SQLITE_FUNCTION}
if hasattr(sqlite3, "SQLITE_RECURSIVE"):
    ALLOWED.add(sqlite3.SQLITE_RECURSIVE)


def fmt(v):
    return "NULL" if v is None else str(v)


def main() -> int:
    setup = sys.stdin.read()
    with open(sys.argv[1], encoding="utf-8", errors="replace") as f:
        query = f.read().strip().rstrip(";").strip()
    db = sqlite3.connect(":memory:")
    db.executescript(setup)
    db.set_authorizer(lambda action, *_: sqlite3.SQLITE_OK if action in ALLOWED else sqlite3.SQLITE_DENY)
    try:
        rows = db.execute(query).fetchall()
    except sqlite3.Error as e:
        print(f"SQL error: {e}", file=sys.stderr)
        return 1
    for r in rows:
        print("|".join(fmt(v) for v in r))
    return 0


if __name__ == "__main__":
    sys.exit(main())
