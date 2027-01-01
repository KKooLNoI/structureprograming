'use strict';
const http = require('http');
const fs = require('fs');
const path = require('path');
const crypto = require('crypto');
const { grade } = require('./judge');
const store = require('./store').open();

const PORT = Number(process.env.PORT) || 3000;
// โค้ดของผู้ส่งถูกคอมไพล์และรันบนเครื่องนี้ จึง bind เฉพาะ localhost เป็นค่าเริ่มต้น
const HOST = process.env.HOST || '127.0.0.1';
// หน้าเว็บบนโดเมนอื่น (เช่น Vercel) ที่อนุญาตให้เรียก API: ตั้ง ALLOWED_ORIGIN=https://ชื่อ.vercel.app (หลายค่าคั่นด้วย ,) หรือ * เพื่ออนุญาตทุกที่
const ORIGINS = (process.env.ALLOWED_ORIGIN || '').split(',').map(s => s.trim()).filter(Boolean);
const RATE_PER_MIN = Number(process.env.RATE_PER_MIN) || 20;
const DATA = path.join(__dirname, 'problems', 'data.json');
const PUB = path.join(__dirname, 'public');

let problems = [];
function load() { problems = JSON.parse(fs.readFileSync(DATA, 'utf8')); }
load();
const byId = id => problems.find(p => p.id === id);

const TYPES = { '.html': 'text/html; charset=utf-8', '.js': 'text/javascript; charset=utf-8', '.css': 'text/css; charset=utf-8', '.svg': 'image/svg+xml' };
const json = (res, code, obj) => { res.writeHead(code, { 'Content-Type': 'application/json; charset=utf-8', 'Cache-Control': 'no-store' }); res.end(JSON.stringify(obj)); };

function cors(req, res) {
  const o = req.headers.origin;
  if (o && (ORIGINS.includes('*') || ORIGINS.includes(o))) {
    res.setHeader('Access-Control-Allow-Origin', ORIGINS.includes('*') ? '*' : o);
    res.setHeader('Vary', 'Origin');
    res.setHeader('Access-Control-Allow-Methods', 'GET, POST, PUT, OPTIONS');
    res.setHeader('Access-Control-Allow-Headers', 'Content-Type, Authorization');
  }
}

// จำกัดจำนวนการส่งตรวจต่อ IP ต่อนาที (ในหน่วยความจำ)
const hits = new Map();
function limited(ip) {
  const now = Date.now();
  const arr = (hits.get(ip) || []).filter(t => now - t < 60000);
  arr.push(now); hits.set(ip, arr);
  if (hits.size > 5000) for (const [k, v] of hits) if (!v.some(t => now - t < 60000)) hits.delete(k);
  return arr.length > RATE_PER_MIN;
}
// ใช้เฉพาะ header ที่ proxy ด้านหน้าเขียนทับให้ (ผู้ใช้ปลอมไม่ได้): Fly = fly-client-ip, Render/Cloudflare = cf-connecting-ip
const clientIp = req => (process.env.FLY_APP_NAME && req.headers['fly-client-ip']) || req.headers['cf-connecting-ip']
  || (req.headers['x-forwarded-for'] || '').split(',')[0].trim() || req.socket.remoteAddress;

// จำกัดจำนวนงานที่ตรวจพร้อมกัน
let running = 0; const waiting = [];
const LIMIT = 2;
function slot() { return new Promise(r => { if (running < LIMIT) { running++; r(); } else waiting.push(r); }); }
function release() { const n = waiting.shift(); if (n) n(); else running--; }

// ---------------------------------------------------------------- บัญชีผู้ใช้
const sha = s => crypto.createHash('sha256').update(s).digest('hex');
const scrypt = (pw, salt) => new Promise((ok, no) => crypto.scrypt(pw, salt, 64, (e, k) => e ? no(e) : ok(k.toString('hex'))));
const tokenOf = req => { const m = /^Bearer ([A-Za-z0-9_-]{20,80})$/.exec(req.headers.authorization || ''); return m ? m[1] : null; };
async function userOf(req) { const t = tokenOf(req); return t ? store.userBySession(sha(t)) : null; }
async function newSession(uid) { const t = crypto.randomBytes(32).toString('base64url'); await store.addSession(sha(t), uid); return t; }
// ตั้ง INVITE_CODE แล้ว: สมัครต้องใส่รหัสเชิญ และต้องเข้าสู่ระบบก่อนจึงส่งตรวจได้ (ไม่ตั้ง = เปิดให้ทุกคน)
const INVITE = (process.env.INVITE_CODE || '').trim();
const inviteOk = v => crypto.timingSafeEqual(Buffer.from(sha(String(v || '').trim())), Buffer.from(sha(INVITE)));
const authHits = new Map();
function authLimited(ip) {
  const now = Date.now(), a = (authHits.get(ip) || []).filter(t => now - t < 60000); a.push(now); authHits.set(ip, a);
  if (authHits.size > 5000) for (const [k, v] of authHits) if (!v.some(t => now - t < 60000)) authHits.delete(k);
  return a.length > 10;
}
// กันเดารหัสผ่าน: นับครั้งที่ผิดต่อชื่อผู้ใช้ (ไม่ขึ้นกับ IP) เกิน 10 ครั้งใน 10 นาทีให้รอ
const badLogins = new Map();
const recentBad = name => (badLogins.get(name) || []).filter(t => Date.now() - t < 600000);
function addBadLogin(name) {
  badLogins.set(name, [...recentBad(name), Date.now()]);
  if (badLogins.size > 5000) for (const k of badLogins.keys()) if (!recentBad(k).length) badLogins.delete(k);
}
const cleanName = s => String(s || '').replace(/[\u0000-\u001f<>]/g, '').trim().slice(0, 30);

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
    const url = new URL(req.url, 'http://x'); let m;
    cors(req, res);
    if (req.method === 'OPTIONS') { res.writeHead(204); return res.end(); }
    if (url.pathname === '/healthz') return json(res, 200, { ok: true });
    if (req.method === 'GET' && url.pathname === '/api/config') {
      // persistent = ต่อฐานข้อมูลถาวรได้จริง (ไม่ใช่แค่ตั้ง DATABASE_URL), dbError = รหัสข้อผิดพลาดเท่านั้น ไม่มีรายละเอียดการเชื่อมต่อ
      let persistent = store.kind === 'postgres', dbError;
      if (persistent) try { await store.init(); } catch (e) { persistent = false; dbError = e.code || 'ERROR'; }
      return json(res, 200, { accounts: true, invite: !!INVITE, persistent, dbError, dbHint: dbError ? store.hint : undefined });
    }
    if (req.method === 'POST' && (url.pathname === '/api/register' || url.pathname === '/api/login')) {
      if (authLimited(clientIp(req))) return json(res, 429, { error: 'ลองถี่เกินไป รอสักครู่แล้วลองใหม่' });
      let d; try { d = JSON.parse(await body(req, 5000)); } catch (e) { return json(res, 400, { error: 'ข้อมูลไม่ถูกต้อง' }); }
      const username = String(d.username || '').trim().toLowerCase(), pw = String(d.password || '');
      if (!/^[a-z0-9_.-]{3,20}$/.test(username)) return json(res, 400, { error: 'ชื่อผู้ใช้ต้องเป็น a-z 0-9 _ . - ยาว 3-20 ตัว' });
      if (url.pathname === '/api/register') {
        if (INVITE && !inviteOk(d.invite)) return json(res, 403, { error: 'รหัสเชิญไม่ถูกต้อง' });
        const display = cleanName(d.name) || username;
        if (pw.length < 6 || pw.length > 100) return json(res, 400, { error: 'รหัสผ่านต้องยาว 6-100 ตัวอักษร' });
        const salt = crypto.randomBytes(16).toString('hex');
        const u = await store.createUser(username, display, salt, await scrypt(pw, salt));
        if (!u) return json(res, 409, { error: 'ชื่อผู้ใช้นี้มีคนใช้แล้ว' });
        return json(res, 200, { token: await newSession(u.id), user: { username: u.username, name: u.display_name } });
      }
      if (recentBad(username).length >= 10) return json(res, 429, { error: 'ใส่รหัสผ่านผิดหลายครั้งเกินไป รอ 10 นาทีแล้วลองใหม่' });
      const u = await store.userByName(username);
      const salt = u ? u.pw_salt : 'x'.repeat(32), h = await scrypt(pw, salt);
      if (!u || !crypto.timingSafeEqual(Buffer.from(h, 'hex'), Buffer.from(u.pw_hash, 'hex'))) { addBadLogin(username); return json(res, 401, { error: 'ชื่อผู้ใช้หรือรหัสผ่านไม่ถูกต้อง' }); }
      badLogins.delete(username);
      return json(res, 200, { token: await newSession(u.id), user: { username: u.username, name: u.display_name } });
    }
    if (url.pathname === '/api/me' || url.pathname === '/api/logout' || url.pathname === '/api/password' || url.pathname === '/api/state' || url.pathname === '/api/history' || /^\/api\/history\/\d+$/.test(url.pathname)) {
      const u = await userOf(req);
      if (!u) return json(res, 401, { error: 'กรุณาเข้าสู่ระบบ' });
      if (url.pathname === '/api/me') return json(res, 200, { user: { username: u.username, name: u.display_name } });
      if (url.pathname === '/api/logout' && req.method === 'POST') { await store.delSession(sha(tokenOf(req))); return json(res, 200, { ok: true }); }
      if (url.pathname === '/api/password' && req.method === 'POST') {
        let d; try { d = JSON.parse(await body(req, 5000)); } catch (e) { return json(res, 400, { error: 'ข้อมูลไม่ถูกต้อง' }); }
        const old = String(d.old || ''), pw = String(d.password || '');
        if (recentBad(u.username).length >= 10) return json(res, 429, { error: 'ใส่รหัสผ่านผิดหลายครั้งเกินไป รอ 10 นาทีแล้วลองใหม่' });
        if (pw.length < 6 || pw.length > 100) return json(res, 400, { error: 'รหัสผ่านใหม่ต้องยาว 6-100 ตัวอักษร' });
        const full = await store.userByName(u.username);
        if (!crypto.timingSafeEqual(Buffer.from(await scrypt(old, full.pw_salt), 'hex'), Buffer.from(full.pw_hash, 'hex'))) { addBadLogin(u.username); return json(res, 403, { error: 'รหัสผ่านเดิมไม่ถูกต้อง' }); }
        const salt = crypto.randomBytes(16).toString('hex');
        await store.setPassword(u.id, salt, await scrypt(pw, salt), sha(tokenOf(req))); // ออกจากระบบเครื่องอื่นทั้งหมด
        return json(res, 200, { ok: true });
      }
      if (url.pathname === '/api/state') {
        if (req.method === 'GET') return json(res, 200, await store.getState(u.id));
        if (req.method === 'PUT') {
          let d; try { d = JSON.parse(await body(req, 200000)); } catch (e) { return json(res, 400, { error: 'ข้อมูลไม่ถูกต้อง' }); }
          const ok = x => x && typeof x === 'object' && !Array.isArray(x);
          if (!ok(d.progress) || !ok(d.game)) return json(res, 400, { error: 'ข้อมูลไม่ถูกต้อง' });
          await store.setState(u.id, { progress: d.progress, game: d.game }); return json(res, 200, { ok: true });
        }
      }
      if (url.pathname === '/api/history' && req.method === 'GET') {
        const pid = url.searchParams.get('problem'); const lim = Math.min(500, Math.max(1, Number(url.searchParams.get('limit')) || 100));
        return json(res, 200, { items: await store.history(u.id, pid && /^[\w-]+$/.test(pid) ? pid : null, lim) });
      }
      if (req.method === 'GET' && (m = /^\/api\/history\/(\d{1,15})$/.exec(url.pathname))) {
        const s = await store.submission(u.id, Number(m[1])); return s ? json(res, 200, s) : json(res, 404, { error: 'ไม่พบรายการ' });
      }
      return json(res, 405, { error: 'method not allowed' });
    }
    if (req.method === 'GET' && url.pathname === '/api/board') return json(res, 200, { items: await store.board() });
    if (req.method === 'GET' && (m = /^\/api\/solvers\/([\w-]+)$/.exec(url.pathname))) return json(res, 200, { items: await store.solvers(m[1]) });
    if (req.method === 'GET' && url.pathname === '/api/problems') {
      return json(res, 200, problems.map(p => ({ id: p.id, week: p.week, no: p.no, title: p.title, tests: p.tests.length })));
    }
    if (req.method === 'GET' && (m = /^\/api\/problems\/([\w-]+)$/.exec(url.pathname))) {
      const p = byId(m[1]);
      if (!p) return json(res, 404, { error: 'ไม่พบโจทย์' });
      return json(res, 200, {
        id: p.id, week: p.week, no: p.no, title: p.title, statement: p.statement,
        hint: p.hint || '', solution: p.solution || '',
        require: p.require || [], forbid: p.forbid || [], timeout: p.timeout || 2,
        samples: p.tests.filter(t => t.sample).map(t => ({ input: t.input, output: t.output, files: t.files })),
        outfiles: p.outfiles,
        tests: p.tests.length,
      });
    }
    if (req.method === 'POST' && url.pathname === '/api/submit') {
      if (limited(clientIp(req))) return json(res, 429, { error: `ส่งถี่เกินไป (สูงสุด ${RATE_PER_MIN} ครั้งต่อนาที) รอสักครู่แล้วลองใหม่` });
      if (INVITE && !(await userOf(req))) return json(res, 401, { error: 'กรุณาเข้าสู่ระบบก่อนส่งตรวจ' });
      let data;
      try { data = JSON.parse(await body(req)); } catch (e) { return json(res, 400, { error: 'ข้อมูลไม่ถูกต้อง' }); }
      const p = byId(data.problemId);
      if (!p) return json(res, 404, { error: 'ไม่พบโจทย์' });
      await slot();
      const user = await userOf(req).catch(() => null);
      let result;
      try { result = await grade(p, String(data.code || '')); } finally { release(); }
      if (user) store.addSubmission(user.id, { problemId: p.id, verdict: result.verdict, passed: result.passed, total: result.total, code: String(data.code || '') }).catch(e => console.error('บันทึกประวัติไม่สำเร็จ', e.message));
      return json(res, 200, result);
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
}).listen(PORT, HOST, () => console.log(`Grader พร้อมที่ http://${HOST}:${PORT}  (${problems.length} ข้อ) ที่เก็บผู้ใช้: ${store.kind}${store.kind === 'file' ? ' (ตั้ง DATABASE_URL เพื่อเก็บถาวร)' : ''}`));
store.init().catch(e => console.error('เชื่อมต่อฐานข้อมูลไม่ได้:', e.message));
