'use strict';
// อ่านโจทย์จาก problems/src/wNN/MM.txt -> คอมไพล์ ref.c -> สร้างเฉลย -> เขียน problems/data.json
// ถ้า sample ที่ลอกมาจาก PDF ไม่ตรงกับ ref จะ build ไม่ผ่าน (--strict = exit 1)
const fs = require('fs');
const os = require('os');
const path = require('path');
const { compile, runCase, same } = require('../judge');

const SRC = path.join(__dirname, '..', 'problems', 'src');
const OUT = path.join(__dirname, '..', 'problems', 'data.json');
const strict = process.argv.includes('--strict');

function parse(lines) {
  const secs = [];
  let cur = null;
  for (const line of lines) {
    const m = /^=== (\w+)\s*$/.exec(line);
    if (m) { cur = { name: m[1], body: [] }; secs.push(cur); } else if (cur) cur.body.push(line);
  }
  secs.forEach(s => { s.text = s.body.join('\n').replace(/^\n+|\s+$/g, ''); });
  return secs;
}

// แยกไฟล์ตั้งต้นของ test case: บรรทัด "@@file ชื่อไฟล์" แล้วตามด้วยเนื้อหา (stdin อยู่ก่อนบรรทัด @@file แรก)
function withFiles(text) {
  const parts = text.split(/^@@file +([\w.-]+) *$\n?/m);
  const files = {};
  for (let i = 1; i < parts.length; i += 2) files[parts[i]] = parts[i + 1].replace(/\n+$/, '') + '\n';
  return parts.length > 1 ? { stdin: parts[0].replace(/\n+$/, ''), files } : { stdin: text };
}

// ใส่ \n ท้าย input เสมอ
const nl = s => (s.endsWith('\n') ? s : s + '\n');

async function main() {
  // ไฟล์ละ 1 week: problems/src/w04.txt แบ่งข้อด้วยบรรทัด "##### <เลขข้อ>"
  const files = [];
  for (const f of fs.readdirSync(SRC).sort()) {
    if (!/^[wapx]\d+\.txt$/.test(f)) continue;
    const wd = f.slice(0, -4);
    let cur = null;
    for (const line of fs.readFileSync(path.join(SRC, f), 'utf8').replace(/\r\n/g, '\n').split('\n')) {
      const m = /^##### (\S+)\s*$/.exec(line);
      if (m) { cur = { wd, no: m[1], lines: [] }; files.push(cur); } else if (cur) cur.lines.push(line);
    }
  }
  const problems = [];
  const errors = [];
  const tmp = fs.mkdtempSync(path.join(os.tmpdir(), 'build-'));
  for (const { wd, no, lines } of files) {
    const week = parseInt(wd.slice(1), 10);
    const course = wd[0] === 'a' ? 'algo' : wd[0] === 'p' ? 'applied' : wd[0] === 'x' ? 'exam' : 'c'; // xNN = ชุดฝึกสอบ // aNN = โมดูลวิชา Algorithm, wNN = week ของวิชา C
    const id = `${wd}-${no}`;
    const secs = parse(lines);
    const get = n => (secs.find(s => s.name === n) || {}).text;
    const all = n => secs.filter(s => s.name === n).map(s => s.text);
    const p = { id, course, week, no, title: get('title') || id, statement: get('statement') || '', tests: [] };
    if (get('hint')) p.hint = get('hint');
    for (const line of (get('options') || '').split('\n')) {
      const m = /^(\w+)\s*=\s*(.*)$/.exec(line.trim());
      if (!m) continue;
      if (m[1] === 'timeout') p.timeout = Number(m[2]);
      else if (m[1] === 'level') p.level = m[2].trim();
      else if (m[1] === 'compare') p.compare = m[2];
      else if (m[1] === 'outfiles') p.outfiles = m[2].split(',').map(s => s.trim()).filter(Boolean);
      else if (m[1] === 'require') p.require = m[2].split(',').map(s => s.trim()).filter(Boolean);
      else if (m[1] === 'forbid') p.forbid = m[2].split(',').map(s => s.trim()).filter(Boolean);
    }
    const ref = get('ref');
    const dir = path.join(tmp, id);
    fs.mkdirSync(dir);
    const c = await compile(ref || '', dir);
    if (!ref || !c.ok) { errors.push(`${id}: ref.c คอมไพล์ไม่ผ่าน\n${c.log}`); continue; }
    p.solution = ref;
    const cases = [];
    for (const s of all('sample')) {
      const i = s.search(/^---\s*$/m);
      const add = (body, extra) => { const w = withFiles(body); cases.push(Object.assign({ sample: true, input: nl(w.stdin) }, w.files && { files: w.files }, extra)); };
      if (i >= 0) add(s.slice(0, i).replace(/\s+$/, ''), { pdf: s.slice(i).replace(/^---[ \t]*\n?/, '').replace(/\s+$/, '') + '\n' });
      else add(s);
    }
    for (const t of all('test')) { const w = withFiles(t); cases.push(Object.assign({ sample: false, input: nl(w.stdin) }, w.files && { files: w.files })); }
    if (!cases.length) errors.push(`${id}: ไม่มี sample/test`);
    for (const tc of cases) {
      const r = await runCase(dir, p.outfiles ? Object.assign({ outfiles: p.outfiles }, tc) : tc, 5000);
      if (r.verdict !== 'AC') { errors.push(`${id}: ref รันไม่ผ่าน (${r.verdict}) ด้วย input ${JSON.stringify(tc.input.slice(0, 60))}`); continue; }
      if (tc.pdf !== undefined && !same(tc.pdf, r.actual, p.compare)) {
        errors.push(`${id}: ref ไม่ตรงกับ sample ใน PDF\n  input:    ${JSON.stringify(tc.input)}\n  PDF:      ${JSON.stringify(tc.pdf)}\n  ref ได้:  ${JSON.stringify(r.actual)}`);
      }
      p.tests.push({ sample: tc.sample, input: tc.input, ...(tc.files && { files: tc.files }), output: tc.pdf !== undefined ? tc.pdf : r.actual });
    }
    problems.push(p);
  }
  fs.rmSync(tmp, { recursive: true, force: true });
  const ORD = { c: 0, applied: 1, algo: 2, exam: 3 };
  problems.sort((a, b) => ORD[a.course] - ORD[b.course] || a.week - b.week || String(a.no).localeCompare(String(b.no), undefined, { numeric: true }));
  fs.writeFileSync(OUT, JSON.stringify(problems));
  // ไฟล์สำหรับหน้าเว็บ (โหมดวาง output ตรวจในเบราว์เซอร์ ไม่ต้องมีเซิร์ฟเวอร์) — มีเฉลย output ของทุก test case
  fs.writeFileSync(path.join(__dirname, '..', 'public', 'problems-static.json'), JSON.stringify(problems));
  // เนื้อหาบทเรียน/แผนที่การเรียน Algorithm -> public/algo.json (แนบจำนวนโจทย์ของแต่ละโมดูล)
  try {
    const course = JSON.parse(fs.readFileSync(path.join(SRC, 'algo-course.json'), 'utf8'));
    course.modules.forEach(m => { m.problems = problems.filter(p => p.course === 'algo' && p.id.startsWith(m.id + '-')).map(p => p.id); });
    fs.writeFileSync(path.join(__dirname, '..', 'public', 'algo.json'), JSON.stringify(course));
  } catch (e) { console.error('algo-course.json:', e.message); }
  try { fs.copyFileSync(path.join(SRC, 'applied-topics.json'), path.join(__dirname, '..', 'public', 'applied.json')); } catch (e) { console.error('applied-topics.json:', e.message); }
  const weeks = {};
  problems.forEach(p => { const k = (p.course === 'algo' ? 'A' : p.course === 'applied' ? 'P' : p.course === 'exam' ? 'X' : 'W') + p.week; weeks[k] = (weeks[k] || 0) + 1; });
  console.log(`built ${problems.length} problems:`, Object.entries(weeks).map(([w, n]) => `${w}=${n}`).join(' '));
  if (errors.length) {
    console.error(`\n${errors.length} ปัญหา:\n` + errors.join('\n\n'));
    if (strict) process.exit(1);
  }
}
main().catch(e => { console.error(e); process.exit(1); });
