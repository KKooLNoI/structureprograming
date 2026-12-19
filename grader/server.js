'use strict';
const http = require('http');
const fs = require('fs');
const path = require('path');
const { grade } = require('./judge');

const PORT = Number(process.env.PORT) || 3000;
// โค้ดของผู้ส่งถูกคอมไพล์และรันบนเครื่องนี้ จึง bind เฉพาะ localhost เป็นค่าเริ่มต้น
const HOST = process.env.HOST || '127.0.0.1';
const DATA = path.join(__dirname, 'problems', 'data.json');
const PUB = path.join(__dirname, 'public');

let problems = [];
function load() { problems = JSON.parse(fs.readFileSync(DATA, 'utf8')); }
load();
const byId = id => problems.find(p => p.id === id);

const TYPES = { '.html': 'text/html; charset=utf-8', '.js': 'text/javascript; charset=utf-8', '.css': 'text/css; charset=utf-8', '.svg': 'image/svg+xml' };
const json = (res, code, obj) => { res.writeHead(code, { 'Content-Type': 'application/json; charset=utf-8', 'Cache-Control': 'no-store' }); res.end(JSON.stringify(obj)); };

// จำกัดจำนวนงานที่ตรวจพร้อมกัน
let running = 0; const waiting = [];
const LIMIT = 2;
function slot() { return new Promise(r => { if (running < LIMIT) { running++; r(); } else waiting.push(r); }); }
function release() { const n = waiting.shift(); if (n) n(); else running--; }

function body(req, max = 400000) {
  return new Promise((resolve, reject) => {
    let s = '';
    req.on('data', d => { s += d; if (s.length > max) { reject(new Error('too large')); req.destroy(); } });
    req.on('end', () => resolve(s));
    req.on('error', reject);
  });
}

http.createServer(async (req, res) => {
  try {
    const url = new URL(req.url, 'http://x');
    if (req.method === 'GET' && url.pathname === '/api/problems') {
      return json(res, 200, problems.map(p => ({ id: p.id, week: p.week, no: p.no, title: p.title, tests: p.tests.length })));
    }
    let m;
    if (req.method === 'GET' && (m = /^\/api\/problems\/([\w-]+)$/.exec(url.pathname))) {
      const p = byId(m[1]);
      if (!p) return json(res, 404, { error: 'ไม่พบโจทย์' });
      return json(res, 200, {
        id: p.id, week: p.week, no: p.no, title: p.title, statement: p.statement,
        require: p.require || [], forbid: p.forbid || [], timeout: p.timeout || 2,
        samples: p.tests.filter(t => t.sample).map(t => ({ input: t.input, output: t.output })),
        tests: p.tests.length,
      });
    }
    if (req.method === 'POST' && url.pathname === '/api/submit') {
      let data;
      try { data = JSON.parse(await body(req)); } catch (e) { return json(res, 400, { error: 'ข้อมูลไม่ถูกต้อง' }); }
      const p = byId(data.problemId);
      if (!p) return json(res, 404, { error: 'ไม่พบโจทย์' });
      await slot();
      try { return json(res, 200, await grade(p, String(data.code || ''))); } finally { release(); }
    }
    if (req.method === 'GET') {
      const f = url.pathname === '/' ? '/index.html' : url.pathname;
      const file = path.join(PUB, path.normalize(f).replace(/^(\.\.[\/\\])+/, ''));
      if (file.startsWith(PUB) && fs.existsSync(file) && fs.statSync(file).isFile()) {
        res.writeHead(200, { 'Content-Type': TYPES[path.extname(file)] || 'application/octet-stream' });
        return fs.createReadStream(file).pipe(res);
      }
    }
    json(res, 404, { error: 'not found' });
  } catch (e) {
    console.error(e);
    json(res, 500, { error: 'เซิร์ฟเวอร์ผิดพลาด' });
  }
}).listen(PORT, HOST, () => console.log(`Grader พร้อมที่ http://${HOST}:${PORT}  (${problems.length} ข้อ)`));
