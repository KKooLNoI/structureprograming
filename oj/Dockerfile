# Sandbox image: คอมไพเลอร์ C + ผู้ใช้ไม่ใช่ root
FROM gcc:13
RUN useradd -u 10001 -M -s /usr/sbin/nologin sandbox
USER 10001:10001
WORKDIR /work
