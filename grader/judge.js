'use strict';
// ตัวตรวจ: คอมไพล์ด้วย gcc แล้วรันกับ test case ทีละข้อ
const { spawn } = require('child_process');
const fs = require('fs');
const os = require('os');
const path = require('path');

const MAX_OUT = 1 << 20; // 1 MiB

// ถ้าเซิร์ฟเวอร์รันเป็น root (ใน Docker) โค้ดของผู้ส่งจะถูกคอมไพล์และรันด้วย uid ที่ไม่มีสิทธิ์ แยกกันต่อการส่งหนึ่งครั้ง
// จึงอ่าน env/ข้อมูลผู้ใช้/เฉลยของเซิร์ฟเวอร์ หรือแก้ไฟล์หน้าเว็บไม่ได้
const SANDBOX = !!process.getuid && process.getuid() === 0;
const UID_BASE = 20000;
const busyUids = new Set();
function takeUid() {
  let u = UID_BASE;
  while (busyUids.has(u)) u++;
  busyUids.add(u);
  return u;
}

function normLines(s) {
  return s.replace(/\r\n?/g, '\n').split('\n').map(l => l.replace(/[ \t]+$/g, ''))
    .join('\n').replace(/\n+$/g, '');
}
function tokens(s) { return s.split(/\s+/).filter(Boolean); }

function same(expected, actual, mode) {
  if (mode === 'float') {
    // เทียบทีละ token ตัวเลขยอมให้คลาดเคลื่อนเล็กน้อย (เช่น float กับ double)
    const a = tokens(expected), b = tokens(actual);
    return a.length === b.length && a.every((t, i) => {
      if (t === b[i]) return true;
      const x = Number(t), y = Number(b[i]);
      return Number.isFinite(x) && Number.isFinite(y) && Math.abs(x - y) <= 1e-5 * Math.max(1, Math.abs(x));
    });
  }
  if (mode === 'tokens') {
    const a = tokens(expected), b = tokens(actual);
    return a.length === b.length && a.every((t, i) => t === b[i]);
  }
  // exact = แบบห้องสอบ: ช่องว่างท้ายบรรทัดและการขึ้นบรรทัดท้ายต้องตรง
  if (mode === 'exact') return expected.replace(/\r\n?/g, '\n') === actual.replace(/\r\n?/g, '\n');
  return normLines(expected) === normLines(actual);
}

// ตัดคอมเมนต์และ string literal ออกก่อนตรวจโครงสร้างโค้ด
function stripCode(src) {
  return src
    .replace(/\/\*[\s\S]*?\*\//g, ' ')
    .replace(/\/\/[^\n]*/g, ' ')
    .replace(/"(?:\\.|[^"\\\n])*"/g, '""')
    .replace(/'(?:\\.|[^'\\\n])*'/g, "''");
}

function staticChecks(code, problem) {
  const issues = [];
  const src = stripCode(code);
  for (const fn of problem.require || []) {
    const re = new RegExp('\\b' + fn + '\\s*\\([^;{}]*\\)\\s*\\{');
    if (!re.test(src)) issues.push(`ต้องมีฟังก์ชันชื่อ ${fn}()`);
  }
  for (const kw of problem.forbid || []) {
    if (new RegExp('\\b' + kw + '\\b').test(src)) issues.push(`ห้ามใช้ ${kw} ในข้อนี้`);
  }
  return issues;
}

// ตัดเครือข่ายของโปรแกรมผู้ส่งด้วย sandbox/nonet.c (คอมไพล์ไว้ใน Dockerfile) ถ้าเครื่องใช้ไม่ได้จะรันตามปกติและเตือนใน log
const NONET = process.env.NONET || '/usr/local/bin/nonet';
const useNonet = fs.existsSync(NONET) && require('child_process').spawnSync(NONET, ['/bin/true']).status === 0;
if (SANDBOX && !useNonet) console.warn('คำเตือน: ใช้ nonet ไม่ได้ โปรแกรมที่ส่งตรวจยังใช้เครือข่ายได้');

function exec(cmd, args, { input = '', timeout = 2000, cwd, uid } = {}) {
  return new Promise(resolve => {
    const t0 = Date.now();
    // ไม่ส่ง environment ของเซิร์ฟเวอร์ (เช่น secret) ให้โปรแกรมของผู้ส่ง
    const child = spawn(cmd, args, { cwd, uid, gid: uid, detached: true, stdio: ['pipe', 'pipe', 'pipe'], env: { PATH: process.env.PATH, LANG: 'C.UTF-8', HOME: cwd || '/tmp' } });
    let out = '', err = '', killed = null, done = false;
    const kill = why => {
      if (killed) return;
      killed = why;
      try { process.kill(-child.pid, 'SIGKILL'); } catch (e) { try { child.kill('SIGKILL'); } catch (_) {} }
    };
    const timer = setTimeout(() => kill('TLE'), timeout);
    child.stdout.on('data', d => { if (out.length < MAX_OUT) out += d; else kill('OLE'); });
    child.stderr.on('data', d => { if (err.length < MAX_OUT) err += d; });
    child.stdin.on('error', () => {});
    child.stdin.end(input);
    const finish = (code, signal) => {
      if (done) return; done = true;
      clearTimeout(timer);
      resolve({ out, err, code, signal, killed, ms: Date.now() - t0 });
    };
    child.on('error', e => { err += String(e); finish(-1, null); });
    child.on('close', finish);
    // ถ้าโปรแกรมแตกโปรเซสลูกที่ยังถือ pipe ไว้ 'close' จะไม่มา จึงตัดหลังโปรเซสหลักจบ
    child.on('exit', (code, signal) => setTimeout(() => { child.stdout.destroy(); child.stderr.destroy(); finish(code, signal); }, 500).unref());
  });
}

async function compile(code, dir, uid) {
  fs.writeFileSync(path.join(dir, 'main.c'), code);
  const r = await exec('gcc', ['-O1', '-std=gnu11', '-Wall', '-Wno-unused-result', '-o', 'main', 'main.c', '-lm'],
    { cwd: dir, timeout: 20000, uid });
  const log = (r.err + r.out).split(dir + '/').join('').slice(0, 6000);
  return { ok: r.code === 0 && !r.killed, log };
}

// โจทย์อ่าน/เขียนไฟล์: แต่ละ test case รันในโฟลเดอร์ใหม่ที่มีไฟล์ตั้งต้นให้
// โฟลเดอร์แม่เป็นของเซิร์ฟเวอร์ โค้ดผู้ส่งจึงสลับโฟลเดอร์เป็นลิงก์ไม่ได้ และเขียนไฟล์ตั้งต้นให้ครบก่อนยกสิทธิ์
function prepareFiles(files, uid) {
  const root = fs.mkdtempSync(path.join(os.tmpdir(), 'io-'));
  const cwd = path.join(root, 'w');
  fs.chmodSync(root, 0o755);
  fs.mkdirSync(cwd);
  for (const [name, text] of Object.entries(files || {})) {
    const fd = fs.openSync(path.join(cwd, name), 'wx', 0o644);
    fs.writeSync(fd, text);
    if (uid) fs.fchownSync(fd, uid, uid);
    fs.closeSync(fd);
  }
  if (uid) fs.chownSync(cwd, uid, uid);
  return { root, cwd };
}

// อ่านไฟล์ที่โค้ดผู้ส่งเขียน: เซิร์ฟเวอร์อาจเป็น root จึงห้ามตามลิงก์ และรับเฉพาะไฟล์ธรรมดาที่ผู้ส่งเป็นเจ้าของ
function readOutFile(file, uid) {
  let fd;
  try {
    fd = fs.openSync(file, fs.constants.O_RDONLY | fs.constants.O_NOFOLLOW | fs.constants.O_NONBLOCK);
    const st = fs.fstatSync(fd);
    if (!st.isFile() || st.nlink !== 1 || (uid && st.uid !== uid)) return null;
    const buf = Buffer.alloc(65536);
    return buf.toString('utf8', 0, fs.readSync(fd, buf, 0, buf.length, 0));
  } catch (e) {
    return null;
  } finally {
    if (fd !== undefined) fs.closeSync(fd);
  }
}

async function runCase(dir, tc, timeout, uid) {
  const io = tc.files || tc.outfiles ? prepareFiles(tc.files, uid) : null;
  const bin = io ? "'" + path.join(dir, 'main') + "'" : './main';
  const sh = 'ulimit -v 524288; ulimit -f 2048; ulimit -u 256; ulimit -c 0; exec ' + (useNonet ? NONET + ' ' : '') + bin;
  const r = await exec('bash', ['-c', sh], { cwd: io ? io.cwd : dir, input: tc.input, timeout, uid });
  if (io) {
    // ต่อเนื้อหาไฟล์ผลลัพธ์ท้าย stdout แล้วเทียบกับเฉลยพร้อมกัน
    for (const name of tc.outfiles || []) {
      const text = readOutFile(path.join(io.cwd, name), uid);
      r.out += (r.out && !r.out.endsWith('\n') ? '\n' : '') + `--- ไฟล์ ${name} ---\n` + (text === null ? '(ไม่มีไฟล์)' : text) + '\n';
    }
    fs.rmSync(io.root, { recursive: true, force: true });
  }
  let verdict = 'AC';
  if (r.killed === 'TLE') verdict = 'TLE';
  else if (r.killed === 'OLE') verdict = 'OLE';
  else if (r.signal || r.code !== 0) verdict = 'RE';
  return { verdict, actual: r.out, ms: r.ms, code: r.code, signal: r.signal, stderr: r.err.slice(0, 500) };
}

async function grade(problem, code) {
  const res = { problemId: problem.id, compile: null, static: [], tests: [], passed: 0, total: problem.tests.length };
  if (!code || !code.trim()) { res.verdict = 'CE'; res.compile = { ok: false, log: 'ไม่มีโค้ด' }; return res; }
  if (code.length > 200000) { res.verdict = 'CE'; res.compile = { ok: false, log: 'ไฟล์ใหญ่เกินไป' }; return res; }
  const dir = fs.mkdtempSync(path.join(os.tmpdir(), 'grader-'));
  const uid = SANDBOX ? takeUid() : undefined;
  try {
    if (uid) fs.chownSync(dir, uid, uid);
    res.static = staticChecks(code, problem);
    res.compile = await compile(code, dir, uid);
    if (!res.compile.ok) { res.verdict = 'CE'; return res; }
    const timeout = (problem.timeout || 2) * 1000;
    for (let i = 0; i < problem.tests.length; i++) {
      const tc = problem.tests[i];
      const r = await runCase(dir, problem.outfiles ? Object.assign({ outfiles: problem.outfiles }, tc) : tc, timeout, uid);
      let verdict = r.verdict;
      if (verdict === 'AC' && !same(tc.output, r.actual, problem.compare)) verdict = 'WA';
      res.tests.push({
        n: i + 1, sample: !!tc.sample, verdict, ms: r.ms,
        input: tc.input.slice(0, 2000), files: tc.files, expected: tc.output.slice(0, 4000),
        actual: r.actual.slice(0, 4000), stderr: r.stderr, signal: r.signal,
      });
      if (verdict === 'AC') res.passed++;
    }
    const allAC = res.passed === res.total;
    res.verdict = allAC && res.static.length === 0 ? 'AC' : allAC ? 'RULE' : (res.tests.find(t => t.verdict !== 'AC') || {}).verdict;
    return res;
  } finally {
    if (uid) {
      // เก็บกวาดโปรเซสที่โค้ดผู้ส่งแตกทิ้งไว้ (kill -1 ด้วย uid นั้นฆ่าได้เฉพาะของตัวเอง)
      await exec('/bin/sh', ['-c', 'kill -9 -1'], { uid, cwd: '/' });
      busyUids.delete(uid);
    }
    fs.rmSync(dir, { recursive: true, force: true });
  }
}

module.exports = { grade, compile, runCase, same, normLines, staticChecks, exec };
