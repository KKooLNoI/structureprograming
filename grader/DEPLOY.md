# Deploy: ตัวตรวจบน Fly.io + หน้าเว็บบน Vercel

## 1) ตัวตรวจบน Fly.io
ทำในเทอร์มินัลบนเครื่องคุณ (ต้องสมัคร Fly.io และผูกบัตรก่อน)

```bash
curl -L https://fly.io/install.sh | sh      # ติดตั้ง flyctl (Windows: iwr https://fly.io/install.ps1 -useb | iex)
fly auth login
cd grader
fly launch --no-deploy --copy-config        # ถามชื่อแอป ใช้ fly.toml ที่มีอยู่
fly deploy
```

เสร็จแล้วจะได้ URL เช่น `https://ชื่อแอป.fly.dev` ลองเปิด `https://ชื่อแอป.fly.dev/healthz` ควรได้ `{"ok":true}`
(ตอนนี้หน้าเว็บก็เปิดที่ URL นี้ได้เลยด้วย เพราะตัวตรวจให้บริการหน้าเว็บในตัว)

## 2) หน้าเว็บบน Vercel
1. แก้ `grader/public/config.js` ให้เป็น `window.API_BASE = 'https://ชื่อแอป.fly.dev';` แล้ว commit/push
2. Vercel → Add New Project → เลือก repo นี้ → ตั้ง **Root Directory = `grader/public`** → Framework: Other → Deploy
3. นำโดเมน Vercel ที่ได้ (เช่น `https://xxx.vercel.app`) ไปใส่ `ALLOWED_ORIGIN` ใน `fly.toml` แล้ว `fly deploy` อีกครั้ง
   (ถ้าไม่ตั้ง เบราว์เซอร์จะบล็อกการเรียก API ข้ามโดเมน)

## ปรับแต่ง
- `min_machines_running = 1` ใน `fly.toml` = ไม่หลับเลย (เสียค่าเครื่องตลอดเวลา) ค่าเริ่มต้น 0 = หยุดเมื่อไม่มีคนใช้ ครั้งแรกที่เข้าจะช้าไม่กี่วินาที
- `RATE_PER_MIN` = จำนวนครั้งที่ส่งตรวจได้ต่อ IP ต่อนาที (ค่าเริ่มต้น 20)
- เพิ่ม/แก้โจทย์: แก้ `problems/src/*.txt` แล้ว `fly deploy` ใหม่

## ความปลอดภัย (อ่านก่อนเปิดให้คนอื่นใช้)
ใครมีลิงก์ก็ส่งโค้ด C มารันบนเครื่อง Fly ได้ มีการกั้นไว้: รันด้วย uid ที่ไม่มีสิทธิ์และแยกกันต่อการส่งหนึ่งครั้ง (อ่าน env/ข้อมูลผู้ใช้/เฉลย หรือแก้ไฟล์ของเซิร์ฟเวอร์ไม่ได้ ต้องให้ container รันเป็น root ตาม Dockerfile), จำกัดเวลา/หน่วยความจำ/จำนวน process/ขนาดไฟล์, ไม่ส่ง environment ของเซิร์ฟเวอร์ให้โปรแกรม, จำกัดจำนวนครั้งต่อ IP
เครือข่ายของโปรแกรมถูกตัดด้วย seccomp (`sandbox/nonet.c`) แต่ยังไม่ใช่การแยกเครื่องเต็มรูปแบบ จึงไม่ควรเก็บ secret อื่นไว้ในแอปนี้

## ทางเลือกฟรีไม่ต้องผูกบัตร: Render
1. สมัคร render.com ด้วย GitHub (ไม่ต้องใส่บัตรสำหรับ Free)
2. New → Blueprint → เลือก repo นี้ branch ที่มี `render.yaml` → Apply
3. รอ build เสร็จ ได้ URL เช่น `https://c-lab-grader.onrender.com` เปิดใช้ได้เลย (ตัวตรวจให้บริการหน้าเว็บในตัว ไม่ต้องใช้ Vercel)
แผนฟรีจะหลับเมื่อไม่มีคนใช้ ~15 นาที ครั้งแรกที่เข้าหลังจากนั้นรอประมาณ 30-60 วินาที

## โหมดของหน้าเว็บ
- **วาง output เทียบ** (ทำงานได้ทุกที่ รวมถึง Vercel ที่เป็นไฟล์ static ไม่ต้องมีเซิร์ฟเวอร์): นักเรียนรันโค้ดเองบนเครื่อง แล้ววาง output ให้เว็บเทียบ ข้อจำกัด: ไม่ตรวจชื่อฟังก์ชัน/ข้อห้ามใช้ loop และเฉลยอยู่ใน `problems-static.json` (ใครเปิด DevTools ก็เห็น)
- **ส่งโค้ดให้ตรวจ**: จะขึ้นเองเมื่อหน้าเว็บต่อกับตัวตรวจได้ (Render/Fly/รันเอง) หน้าเว็บเช็คจาก `/healthz`

### ใช้ Vercel (ฟรี ไม่ต้องมีเซิร์ฟเวอร์) — ได้โหมดวาง output
Vercel → Add New Project → เลือก repo → Root Directory = `grader/public` → Framework: Other → Deploy
อยากให้ Vercel มีโหมดส่งโค้ดด้วย: ตั้ง `window.API_BASE` ใน `grader/public/config.js` เป็น URL ของ Render แล้วใส่โดเมน Vercel ใน `ALLOWED_ORIGIN` ของ Render

หลังแก้โจทย์ ต้องรัน `npm run build` (หรือ `npm start`) แล้ว commit `public/problems-static.json` ด้วย

## บัญชีผู้ใช้และประวัติการส่ง
- สมัคร/เข้าสู่ระบบด้วยชื่อผู้ใช้+รหัสผ่าน (เก็บรหัสผ่านแบบ scrypt) ระบบจะบันทึกทุกครั้งที่ส่งโค้ดตรวจ ความคืบหน้า และ XP/เหรียญ ซิงก์ข้ามเครื่องได้ มีหน้า "ประวัติ" และ "อันดับ"
- ไม่ตั้งอะไรก็ใช้ได้ แต่เก็บเป็นไฟล์ `data/store.json` ซึ่ง **หายเมื่อ Render deploy ใหม่/หลับ**
- เก็บถาวร (ฟรี) แนะนำ **Neon** (หรือ Supabase):
  1. สมัครที่ https://neon.tech → สร้าง Project ใหม่ (เลือก Region `Singapore` จะใกล้ไทยสุด)
  2. กด **Connect** → คัดลอก **Connection string** (เลือกแบบ **Pooled connection** จะได้ลิงก์ `postgresql://...@...-pooler.../neondb?sslmode=require`)
  3. ไปที่ Render Dashboard → Service `c-lab-grader` → **Environment** → เพิ่มตัวแปร `DATABASE_URL` = Connection string ที่คัดลอกมา → กด **Save Changes** (อย่าแปะในแชทหรือ commit ลง GitHub)
  4. ถ้าฐานข้อมูลยังไม่มีตาราง เซิร์ฟเวอร์จะสร้างจาก `schema.sql` ให้อัตโนมัติทันที (สร้าง schema `cgrader` และตารางครบ)
- ถ้าใช้ Supabase: ใช้ connection string แบบ **Session pooler** (Project → Connect → Session pooler) ใส่ใน `DATABASE_URL` บน Render ได้เช่นเดียวกัน (ตารางเปิด RLS ไว้และไม่ให้ anon/authenticated เข้าถึง เซิร์ฟเวอร์เชื่อมต่อตรงด้วยเจ้าของตาราง)

## รหัสเชิญ
- ตั้ง `INVITE_CODE` ใน Render → Environment: สมัครต้องใส่รหัสนี้ และต้องเข้าสู่ระบบก่อนส่งตรวจ บัญชีเดิมใช้ได้ตามปกติ

## ตรวจอัตโนมัติก่อนขึ้นเว็บ
- `.github/workflows/ci.yml` รันชุดทดสอบทุกครั้งที่ push
- ให้ Render รอผลก่อน deploy: Service → Settings → Auto-Deploy → **After CI Checks Pass**
