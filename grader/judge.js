'use strict';
// ตัวตรวจ: คอมไพล์ด้วย gcc แล้วรันกับ test case ทีละข้อ
const { spawn } = require('child_process');
const fs = require('fs');
const os = require('os');
const path = require('path');

const MAX_OUT = 1 << 20; // 1 MiB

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

function exec(cmd, args, { input = '', timeout = 2000, cwd, shell = false } = {}) {
  return new Promise(resolve => {
    const t0 = Date.now();
    // ไม่ส่ง environment ของเซิร์ฟเวอร์ (เช่น secret) ให้โปรแกรมของผู้ส่ง
    const child = spawn(cmd, args, { cwd, detached: true, stdio: ['pipe', 'pipe', 'pipe'], env: { PATH: process.env.PATH, LANG: 'C.UTF-8', HOME: cwd || '/tmp' } });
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
  });
}

async function compile(code, dir) {
  fs.writeFileSync(path.join(dir, 'main.c'), code);
  const r = await exec('gcc', ['-O1', '-std=gnu11', '-Wall', '-Wno-unused-result', '-o', 'main', 'main.c', '-lm'],
    { cwd: dir, timeout: 20000 });
  const log = (r.err + r.out).split(dir + '/').join('').slice(0, 6000);
  return { ok: r.code === 0 && !r.killed, log };
}

async function runCase(dir, tc, timeout) {
  const sh = 'ulimit -v 524288; ulimit -f 2048; ulimit -u 256; ulimit -c 0; exec ./main';
  const r = await exec('bash', ['-c', sh], { cwd: dir, input: tc.input, timeout });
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
  try {
    res.static = staticChecks(code, problem);
    res.compile = await compile(code, dir);
    if (!res.compile.ok) { res.verdict = 'CE'; return res; }
    const timeout = (problem.timeout || 2) * 1000;
    for (let i = 0; i < problem.tests.length; i++) {
      const tc = problem.tests[i];
      const r = await runCase(dir, tc, timeout);
      let verdict = r.verdict;
      if (verdict === 'AC' && !same(tc.output, r.actual, problem.compare)) verdict = 'WA';
      res.tests.push({
        n: i + 1, sample: !!tc.sample, verdict, ms: r.ms,
        input: tc.input.slice(0, 2000), expected: tc.output.slice(0, 4000),
        actual: r.actual.slice(0, 4000), stderr: r.stderr, signal: r.signal,
      });
      if (verdict === 'AC') res.passed++;
    }
    const allAC = res.passed === res.total;
    res.verdict = allAC && res.static.length === 0 ? 'AC' : allAC ? 'RULE' : (res.tests.find(t => t.verdict !== 'AC') || {}).verdict;
    return res;
  } finally {
    fs.rmSync(dir, { recursive: true, force: true });
  }
}

module.exports = { grade, compile, runCase, same, normLines, staticChecks, exec };
