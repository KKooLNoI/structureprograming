FROM node:22-bookworm-slim
RUN apt-get update && apt-get install -y --no-install-recommends gcc libc6-dev \
    && rm -rf /var/lib/apt/lists/*
WORKDIR /app
COPY package*.json ./
RUN npm install --omit=dev --no-audit --no-fund
COPY . .
# สร้างเฉลย/ชุดทดสอบ (ตรวจว่าเฉลยตรงกับตัวอย่างใน PDF ถ้าไม่ตรง build จะล้ม)
RUN node tools/build.js --strict
# ตัวตัดเครือข่ายของโปรแกรมที่ส่งตรวจ
RUN gcc -O2 -o /usr/local/bin/nonet sandbox/nonet.c
# เซิร์ฟเวอร์รันเป็น root เพื่อสลับไปรันโค้ดผู้ส่งด้วย uid ที่ไม่มีสิทธิ์ (ดู judge.js)
# โฟลเดอร์ที่มีเฉลยและข้อมูลผู้ใช้ปิดไม่ให้ผู้ใช้อื่นอ่าน
RUN mkdir -p data && chmod 700 data problems tools
ENV HOST=0.0.0.0 PORT=8080 NODE_ENV=production
EXPOSE 8080
CMD ["node", "server.js"]
