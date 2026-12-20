"""รันโค้ดผู้ใช้ใน Docker เท่านั้น (ไม่มีเครือข่าย, read-only, ไม่ใช่ root, drop caps)"""
import os
import shutil
import subprocess
import tempfile
import time
import uuid
from dataclasses import dataclass

IMAGE = os.environ.get("OJ_IMAGE", "oj-sandbox")
MAX_OUTPUT = 64 * 1024  # จำกัด stdout ที่เก็บ (ไบต์)
MAX_SOURCE = 100 * 1024

SECURITY = [
    "--network", "none",
    "--cpus", "1",
    "--pids-limit", "64",
    "--read-only",
    "--cap-drop", "ALL",
    "--security-opt", "no-new-privileges",
    "--user", "10001:10001",
    "--ulimit", "fsize=1048576",   # ไฟล์ที่เขียนได้ไม่เกิน 1MB
    "--ulimit", "nofile=64",
]


@dataclass
class RunResult:
    status: str          # ok | tle | re | ole | mle
    stdout: str = ""
    stderr: str = ""
    exit_code: int | None = None
    ms: int = 0


def _docker_base(name: str, mem_mb: int) -> list[str]:
    return ["docker", "run", "--rm", "--name", name, "--memory", f"{mem_mb}m",
            "--memory-swap", f"{mem_mb}m", *SECURITY]


# โหมด compose: worker อยู่ใน container เอง จึงแชร์โฟลเดอร์งานกับ sandbox ผ่าน named volume
#   OJ_WORK_ROOT   = path ที่ volume ถูก mount ใน worker  OJ_WORK_VOLUME = ชื่อ volume
# โหมดรันบนเครื่องตรง ๆ (ไม่ตั้งสอง env) ใช้ bind mount จาก temp dir
WORK_ROOT = os.environ.get("OJ_WORK_ROOT")
WORK_VOLUME = os.environ.get("OJ_WORK_VOLUME")


def _mount(workdir: str, mode: str) -> list[str]:
    if WORK_VOLUME:
        sub = os.path.basename(workdir)
        ro = ",readonly" if mode == "ro" else ""
        return ["--mount", f"type=volume,src={WORK_VOLUME},dst=/work,volume-subpath={sub}{ro}"]
    return ["-v", f"{workdir}:/work:{mode}"]


def new_workdir() -> str:
    d = tempfile.mkdtemp(prefix="oj_", dir=WORK_ROOT)
    os.chmod(d, 0o777)  # ให้ user 10001 ใน container เขียนได้ตอนคอมไพล์
    return d


SRC_NAME = {"C": "main.c", "Python": "main.py", "SQL": "main.sql"}
RUNNER_DIR = os.path.dirname(os.path.abspath(__file__))


def prepare(workdir: str, language: str, source_bytes: bytes, timeout_s: int = 20):
    """เตรียมโค้ดให้รันได้ -> (ok, log)  C: คอมไพล์ · Python: ตรวจ syntax · SQL: แค่เขียนไฟล์
    ชื่อไฟล์ตั้งเองฝั่งเซิร์ฟเวอร์ ไม่ใช้ชื่อจากผู้ใช้"""
    if language not in SRC_NAME:
        return False, f"ไม่รองรับภาษา {language}"
    if len(source_bytes) > MAX_SOURCE:
        return False, "ไฟล์ใหญ่เกิน 100KB"
    with open(os.path.join(workdir, SRC_NAME[language]), "wb") as f:
        f.write(source_bytes)
    if language == "SQL":
        shutil.copyfile(os.path.join(RUNNER_DIR, "sql_runner.py"), os.path.join(workdir, "sql_runner.py"))
        return True, ""
    name = f"oj-cc-{uuid.uuid4().hex[:12]}"
    if language == "C":
        tool = ["gcc", "-O2", "-std=c11", "-o", "/work/main", "/work/main.c", "-lm"]
    else:  # Python: แค่ parse เพื่อจับ SyntaxError (ไม่รันโค้ด)
        tool = ["python3", "-B", "-c",
                "import ast,sys; ast.parse(open('/work/main.py',encoding='utf-8').read(), 'main.py')"]
    cmd = _docker_base(name, 512) + [
        "--tmpfs", "/tmp:rw,size=32m", *_mount(workdir, "rw"), IMAGE] + tool
    try:
        p = subprocess.run(cmd, capture_output=True, timeout=timeout_s)
    except subprocess.TimeoutExpired:
        subprocess.run(["docker", "kill", name], capture_output=True)
        return False, "คอมไพล์นานเกินไป"
    log = (p.stderr + p.stdout).decode("utf-8", "replace")[:4000]
    return p.returncode == 0, log


def compile_c(workdir: str, source_bytes: bytes, timeout_s: int = 20):
    return prepare(workdir, "C", source_bytes, timeout_s)


def run_binary(workdir: str, stdin_text: str, time_limit_ms: int, mem_mb: int,
               language: str = "C") -> RunResult:
    name = f"oj-run-{uuid.uuid4().hex[:12]}"
    prog = {"C": ["/work/main"],
            "Python": ["python3", "-B", "/work/main.py"],
            "SQL": ["python3", "-B", "/work/sql_runner.py", "/work/main.sql"]}[language]
    mounts = _mount(workdir, "ro")
    cmd = _docker_base(name, mem_mb) + [
        "-i", "--tmpfs", "/tmp:rw,size=16m", *mounts, "-e", "PYTHONDONTWRITEBYTECODE=1", IMAGE,
        "timeout", "-k", "1", f"{time_limit_ms / 1000:.3f}", *prog]
    # เวลารวม overhead ของ docker start ให้เผื่อเพิ่ม แต่วัด TLE จากตัว wall-clock ของ container
    deadline = time_limit_ms / 1000 + 3.0
    t0 = time.monotonic()
    p = subprocess.Popen(cmd, stdin=subprocess.PIPE, stdout=subprocess.PIPE, stderr=subprocess.PIPE)
    try:
        out, err = p.communicate(stdin_text.encode(), timeout=deadline)
    except subprocess.TimeoutExpired:
        subprocess.run(["docker", "kill", name], capture_output=True)
        p.kill()
        p.communicate()
        return RunResult("tle", ms=int((time.monotonic() - t0) * 1000))
    ms = int((time.monotonic() - t0) * 1000)
    if len(out) > MAX_OUTPUT:
        return RunResult("ole", stdout=out[:MAX_OUTPUT].decode("utf-8", "replace"), ms=ms)
    res = RunResult("ok", out.decode("utf-8", "replace"),
                    err[:2000].decode("utf-8", "replace"), p.returncode, ms)
    if p.returncode == 124:      # timeout ใน container ฆ่าโปรแกรมแล้ว
        res.status = "tle"
    elif p.returncode == 137:    # SIGKILL: ส่วนใหญ่ OOM
        res.status = "mle"
    elif p.returncode != 0:
        res.status = "re"
    return res
