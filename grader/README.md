# C Lab Grader

เว็บตรวจโค้ดภาษา C สำหรับโจทย์ lab ของวิชา Structured Programming (040613203) — เขียนโค้ดบนเว็บหรืออัพโหลดไฟล์ `.c` แล้วตรวจกับ test case ได้ทันที

## วิธีรัน

ต้องมี Node.js 18+ และ gcc

```bash
cd grader
npm start
```

เปิด http://127.0.0.1:3000 (เปลี่ยนพอร์ตด้วย `PORT=4000 npm start`)

> โค้ดที่ส่งจะถูกคอมไพล์และรันบนเครื่องที่รันเซิร์ฟเวอร์ จึงผูกกับ 127.0.0.1 เป็นค่าเริ่มต้น อย่าเปิดให้คนที่ไม่ไว้ใจใช้งานผ่านอินเทอร์เน็ตโดยไม่มี sandbox เพิ่ม

## ผลการตรวจ
AC (ผ่าน) · WA (ผลไม่ตรง) · RE (โปรแกรมพัง) · TLE (เกินเวลา) · CE (คอมไพล์ไม่ผ่าน) · บางข้อมีเงื่อนไขเพิ่ม เช่น ต้องมีฟังก์ชันชื่อที่กำหนด หรือห้ามใช้ loop

## เพิ่ม/แก้โจทย์
โจทย์อยู่ใน `problems/src/wNN.txt` (1 ไฟล์ต่อ week) ข้อละบล็อก:

```
##### 5            <- เลขข้อ
=== title
ชื่อโจทย์
=== statement
คำอธิบายโจทย์
=== options       (ไม่บังคับ) timeout=2, compare=lines|tokens|float, require=fn1,fn2, forbid=for,while
=== ref
...โค้ด C เฉลย...
=== sample        input; ใส่ --- แล้วตามด้วย output จาก PDF เพื่อให้ build ตรวจว่าเฉลยตรง
=== test         input ที่ซ่อนเพิ่ม (output สร้างจากเฉลย)
```

รัน `npm run check` เพื่อ build ใหม่ และตรวจว่าเฉลยตรงกับตัวอย่างใน PDF ทุกข้อ

## วิชา Algorithm (โจทย์ประยุกต์ + บทเรียน + แผนที่การเรียน)
- โจทย์: `problems/src/aNN.txt` (a01 ค้นหา/เรียง, a02 เรียกซ้ำ/Backtracking, a03 Greedy, a04 DP, a05 กราฟ, a06 โครงสร้างข้อมูล) — สร้างจาก `python3 tools/algo_src.py` (มีเฉลย C + oracle ภาษา Python สำหรับตรวจ) แล้ว `npm run check`; ตรวจกับ oracle: `python3 tools/algo_src.py --verify`
- บทเรียนและสายการเรียน: แก้ที่ `tools/algo_course.py` -> `problems/src/algo-course.json` -> build เป็น `public/algo.json`
- หน้าเว็บ: แถบซ้ายสลับ C Lab / Algorithm, ปุ่ม ☰ (หรือ Ctrl+B) ซ่อน/แสดงแถบ, หน้า "แผนที่การเรียน" แสดงว่าเรียนเรื่องไหนใน C แล้วต่อยอด Algorithm ไหนได้

## โจทย์ประยุกต์ Structured Programming (ระดับ ง่าย / กลาง / ยาก)

- ไฟล์ต้นทาง `problems/src/p01.txt … p09.txt` สร้างจาก `tools/applied_src.py` (71 ข้อ 9 หัวข้อ: เงื่อนไข, ลูป/ลวดลาย, อาร์เรย์, สตริง, ฟังก์ชัน, recursion, struct, pointer, อาร์เรย์ 2 มิติ)
- ระดับกำหนดใน `=== options` ด้วย `level=easy|medium|hard` → หน้าเว็บแสดงป้ายสี + ตัวกรองระดับในแท็บ "ประยุกต์ C"
- สร้างใหม่/ตรวจ: `python3 tools/applied_src.py && node tools/build.js --strict && python3 tools/applied_src.py --verify` (เทียบ output ของ ref กับ oracle Python ทุก test case)

## ดูโค้ดทำงานทีละขั้น (Visualizer) และระบบเกม

- `public/cvm.js` = ตัวจำลองภาษา C (เซตย่อย: int/char/double, อาร์เรย์ 1–2 มิติ, สตริง, pointer, struct, ฟังก์ชัน/recursion, printf/scanf ฯลฯ) ทำงานในเบราว์เซอร์ ไม่ใช่ตัวตรวจจริง (ตัวตรวจคือ gcc บนเซิร์ฟเวอร์)
- `public/viz.js` = หน้าจอ: ไฮไลต์บรรทัดที่รัน, ตัวแปร/อาร์เรย์/call stack/output เปลี่ยนไปทีละขั้น, ย้อนกลับ/เล่นอัตโนมัติ/เลื่อนแถบ, แก้โค้ดแล้วรันใหม่
  - เปิดได้จากเมนู "👁 ดูโค้ดทำงาน" (มีตัวอย่าง 10 แบบ) หรือปุ่ม "ดูโค้ดทำงานทีละขั้น" ในหน้าโจทย์ (ใช้โค้ดในช่องเขียนโค้ด + input ตัวอย่างข้อ 1)
  - ยังไม่รองรับ: function pointer, malloc/free, enum, macro ที่มีพารามิเตอร์ — จะแจ้งข้อความและยังส่งตรวจกับ gcc ได้ตามปกติ
  - ทดสอบ: `node tools/cvm_test.js` (โค้ดเฉลยทุกข้อต้องได้ output ตรงกับ data.json; ปัจจุบัน 217/218)
- `public/game.js` = XP/เลเวล/streak/ภารกิจรายวัน/เหรียญ เก็บใน localStorage ของเบราว์เซอร์ (กดที่แถบ Lv มุมขวาบนเพื่อดู)
