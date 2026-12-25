FROM node:22-bookworm-slim
RUN apt-get update && apt-get install -y --no-install-recommends gcc libc6-dev \
    && rm -rf /var/lib/apt/lists/*
WORKDIR /app
COPY package*.json ./
RUN npm install --omit=dev --no-audit --no-fund
COPY . .
# สร้างเฉลย/ชุดทดสอบ (ตรวจว่าเฉลยตรงกับตัวอย่างใน PDF ถ้าไม่ตรง build จะล้ม)
RUN node tools/build.js --strict
# รันโค้ดของผู้ส่งด้วยผู้ใช้ที่ไม่มีสิทธิ์พิเศษ
RUN useradd -m grader && chown -R grader /app
USER grader
ENV HOST=0.0.0.0 PORT=8080 NODE_ENV=production
EXPOSE 8080
CMD ["node", "server.js"]
