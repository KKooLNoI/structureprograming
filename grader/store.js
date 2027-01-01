'use strict';
// ที่เก็บข้อมูลผู้ใช้/ประวัติการส่ง: ใช้ Postgres (เช่น Neon / Supabase) ถ้าตั้ง DATABASE_URL ไม่งั้นใช้ไฟล์ JSON (data/store.json)
// ไฟล์บน Render ฟรีจะหายเมื่อ deploy ใหม่/หลับ จึงควรตั้ง DATABASE_URL เพื่อให้ประวัติอยู่ถาวร
const fs = require('fs');
const path = require('path');

const MAX_CODE = 60000;
const SCHEMA = 'cgrader';
// Postgres เก็บอักขระ NUL ไม่ได้ ทั้งใน text และ jsonb (ในข้อความ JSON จะอยู่ในรูป \u0000)
const noNul = s => s.replace(/\u0000/g, '');
const cleanJson = v => JSON.stringify(v, (k, x) => typeof x === 'string' ? noNul(x) : x);

// ค่าที่คัดลอกมาอาจติดคำสั่ง psql, เครื่องหมายคำพูด, ชื่อตัวแปร หรือถูกตัดบรรทัด จึงดึงเฉพาะส่วนที่เป็นลิงก์
function cleanUrl(v) {
  const s = String(v || '').replace(/[\u200b-\u200d\ufeff]/g, '').trim();
  const m = /postgres(?:ql)?:\/\/[^'"`<>]+/i.exec(s);
  if (m) return m[0].replace(/\s+/g, '');
  const bare = /[\w.-]+:[^\s'"@]+@[\w.-]+(?::\d+)?\/[^\s'"]+/.exec(s); // ลืมส่วน postgresql://
  return bare ? 'postgresql://' + bare[0] : s;
}

// บอกว่าค่าผิดแบบไหนเมื่อต่อไม่ได้ (คืนแค่ประเภท ไม่มีส่วนใดของลิงก์)
function urlHint(url) {
  if (!url) return undefined;
  if (!/^postgres(ql)?:\/\//i.test(url)) return 'NOT_A_LINK';
  if (/\*{3}|xxxx|YOUR[-_]|ชื่อ|รหัส/i.test(url)) return 'PLACEHOLDER';
  let host;
  try { host = new URL(url).hostname; } catch (e) { return 'BAD_LINK'; }
  if (/^db\..+\.supabase\.co$/.test(host)) return 'SUPABASE_DIRECT';
  if (/\.neon\.tech$/.test(host)) return 'NEON_HOST';
  if (/\.supabase\.com$/.test(host)) return 'SUPABASE_POOLER';
  return host.includes('.') ? 'OTHER_HOST' : 'HOST_INCOMPLETE';
}

// ---------------------------------------------------------------- Postgres
function pgStore(url) {
  const { Pool } = require('pg');
  const pool = new Pool({
    connectionString: url,
    max: 4,
    idleTimeoutMillis: 30000,
    connectionTimeoutMillis: 10000,
    ssl: /localhost|127\.0\.0\.1/.test(url) ? false : { rejectUnauthorized: false },
  });
  // การเชื่อมต่อที่ว่างอยู่อาจถูกฝั่งฐานข้อมูลตัด (เช่น Neon scale-to-zero) ถ้าไม่ดัก event นี้เซิร์ฟเวอร์จะล่มทั้งตัว
  pool.on('error', e => console.error('การเชื่อมต่อฐานข้อมูลหลุด', e.message));
  const q = (sql, args) => pool.query(sql, args).then(r => r.rows);
  const one = async (sql, args) => (await q(sql, args))[0] || null;
  const num = r => r && { ...r, id: Number(r.id) };
  return {
    kind: 'postgres',
    async init() {
      const r = await one(`select to_regclass('${SCHEMA}.user_state') as t`);
      if (!r.t) await pool.query(fs.readFileSync(path.join(__dirname, 'schema.sql'), 'utf8'));
    },
    async createUser(username, display, salt, hash) {
      try { return num(await one(`insert into ${SCHEMA}.users(username,display_name,pw_salt,pw_hash) values($1,$2,$3,$4) returning id,username,display_name`, [username, display, salt, hash])); }
      catch (e) { if (e.code === '23505') return null; throw e; }
    },
    async userByName(username) { return num(await one(`select id,username,display_name,pw_salt,pw_hash from ${SCHEMA}.users where username=$1`, [username])); },
    async setPassword(uid, salt, hash, keepTh) {
      await q(`update ${SCHEMA}.users set pw_salt=$2,pw_hash=$3 where id=$1`, [uid, salt, hash]);
      await q(`delete from ${SCHEMA}.sessions where user_id=$1 and token_hash<>$2`, [uid, keepTh]);
    },
    async addSession(th, uid) {
      await q(`insert into ${SCHEMA}.sessions(token_hash,user_id) values($1,$2)`, [th, uid]);
      await q(`delete from ${SCHEMA}.sessions where created_at < now() - interval '60 days'`);
    },
    async userBySession(th) { return num(await one(`select u.id,u.username,u.display_name from ${SCHEMA}.sessions s join ${SCHEMA}.users u on u.id=s.user_id where s.token_hash=$1`, [th])); },
    async delSession(th) { await q(`delete from ${SCHEMA}.sessions where token_hash=$1`, [th]); },
    async addSubmission(uid, s) {
      await q(`insert into ${SCHEMA}.submissions(user_id,problem_id,verdict,passed,total,code) values($1,$2,$3,$4,$5,$6)`, [uid, s.problemId, s.verdict, s.passed, s.total, noNul(s.code.slice(0, MAX_CODE))]);
      await q(`delete from ${SCHEMA}.submissions where user_id=$1 and id not in (select id from ${SCHEMA}.submissions where user_id=$1 order by id desc limit 2000)`, [uid]);
    },
    async history(uid, problemId, limit) {
      const rows = await q(`select id,problem_id,verdict,passed,total,created_at from ${SCHEMA}.submissions where user_id=$1 ${problemId ? 'and problem_id=$3' : ''} order by id desc limit $2`, problemId ? [uid, limit, problemId] : [uid, limit]);
      return rows.map(r => ({ id: Number(r.id), problemId: r.problem_id, verdict: r.verdict, passed: r.passed, total: r.total, at: r.created_at }));
    },
    async submission(uid, id) {
      const r = await one(`select id,problem_id,verdict,passed,total,code,created_at from ${SCHEMA}.submissions where user_id=$1 and id=$2`, [uid, id]);
      return r && { id: Number(r.id), problemId: r.problem_id, verdict: r.verdict, passed: r.passed, total: r.total, code: r.code, at: r.created_at };
    },
    async getState(uid) { const r = await one(`select progress,game,updated_at from ${SCHEMA}.user_state where user_id=$1`, [uid]); return r ? { progress: r.progress, game: r.game } : { progress: {}, game: {} }; },
    async setState(uid, st) {
      await q(`insert into ${SCHEMA}.user_state(user_id,progress,game,updated_at) values($1,$2,$3,now()) on conflict (user_id) do update set progress=$2,game=$3,updated_at=now()`, [uid, cleanJson(st.progress), cleanJson(st.game)]);
    },
    // ตารางอันดับ: จำนวนข้อที่ผ่าน (AC อย่างน้อย 1 ครั้ง) + XP จาก state
    async board() {
      const rows = await q(`select u.id,u.display_name,u.username,
          (select count(distinct problem_id) from ${SCHEMA}.submissions s where s.user_id=u.id and s.verdict='AC' and not coalesce(st.game->'peeked','{}'::jsonb) ? s.problem_id) as solved,
          coalesce((st.game->>'xp')::int,0) as xp, (select max(created_at) from ${SCHEMA}.submissions s where s.user_id=u.id) as last
        from ${SCHEMA}.users u left join ${SCHEMA}.user_state st on st.user_id=u.id order by solved desc, xp desc, u.id limit 200`);
      return rows.map(r => ({ id: Number(r.id), name: r.display_name, username: r.username, solved: Number(r.solved), xp: r.xp, last: r.last }));
    },
    async solvers(problemId) {
      const rows = await q(`select u.display_name,u.username,min(s.created_at) as at,count(*) as tries from ${SCHEMA}.submissions s join ${SCHEMA}.users u on u.id=s.user_id left join ${SCHEMA}.user_state st on st.user_id=u.id where s.problem_id=$1 and s.verdict='AC' and not coalesce(st.game->'peeked','{}'::jsonb) ? s.problem_id group by u.id order by at limit 100`, [problemId]);
      return rows.map(r => ({ name: r.display_name, username: r.username, at: r.at }));
    },
  };
}

// ---------------------------------------------------------------- ไฟล์ JSON
function fileStore(file) {
  let db = { seq: 0, users: [], sessions: {}, subs: [], state: {} };
  try { db = Object.assign(db, JSON.parse(fs.readFileSync(file, 'utf8'))); } catch (e) { /* ใหม่ */ }
  let t = null;
  const flush = () => { clearTimeout(t); t = setTimeout(() => { try { fs.mkdirSync(path.dirname(file), { recursive: true }); fs.writeFileSync(file + '.tmp', JSON.stringify(db)); fs.renameSync(file + '.tmp', file); } catch (e) { console.error('บันทึกไฟล์ไม่ได้', e.message); } }, 300); };
  const pub = u => u && { id: u.id, username: u.username, display_name: u.display_name };
  return {
    kind: 'file',
    async init() {},
    async createUser(username, display, salt, hash) {
      if (db.users.some(u => u.username === username)) return null;
      const u = { id: ++db.seq, username, display_name: display, pw_salt: salt, pw_hash: hash, created: new Date().toISOString() };
      db.users.push(u); flush(); return pub(u);
    },
    async userByName(username) { return db.users.find(u => u.username === username) || null; },
    async setPassword(uid, salt, hash, keepTh) {
      Object.assign(db.users.find(u => u.id === uid), { pw_salt: salt, pw_hash: hash });
      for (const [th, s] of Object.entries(db.sessions)) if (s.uid === uid && th !== keepTh) delete db.sessions[th];
      flush();
    },
    async addSession(th, uid) { db.sessions[th] = { uid, at: Date.now() }; flush(); },
    async userBySession(th) { const s = db.sessions[th]; return s ? pub(db.users.find(u => u.id === s.uid)) : null; },
    async delSession(th) { delete db.sessions[th]; flush(); },
    async addSubmission(uid, s) {
      db.subs.push({ id: ++db.seq, uid, problemId: s.problemId, verdict: s.verdict, passed: s.passed, total: s.total, code: s.code.slice(0, MAX_CODE), at: new Date().toISOString() });
      const mine = db.subs.filter(x => x.uid === uid); if (mine.length > 2000) { const cut = new Set(mine.slice(0, mine.length - 2000).map(x => x.id)); db.subs = db.subs.filter(x => !cut.has(x.id)); }
      flush();
    },
    async history(uid, problemId, limit) {
      return db.subs.filter(s => s.uid === uid && (!problemId || s.problemId === problemId)).slice(-limit).reverse()
        .map(s => ({ id: s.id, problemId: s.problemId, verdict: s.verdict, passed: s.passed, total: s.total, at: s.at }));
    },
    async submission(uid, id) { const s = db.subs.find(x => x.uid === uid && x.id === id); return s ? { id: s.id, problemId: s.problemId, verdict: s.verdict, passed: s.passed, total: s.total, code: s.code, at: s.at } : null; },
    async getState(uid) { return db.state[uid] || { progress: {}, game: {} }; },
    async setState(uid, st) { db.state[uid] = { progress: st.progress, game: st.game }; flush(); },
    async board() {
      return db.users.map(u => {
        const mine = db.subs.filter(s => s.uid === u.id);
        const peeked = (db.state[u.id] && db.state[u.id].game && db.state[u.id].game.peeked) || {};
        return { id: u.id, name: u.display_name, username: u.username, solved: new Set(mine.filter(s => s.verdict === 'AC' && !peeked[s.problemId]).map(s => s.problemId)).size, xp: (db.state[u.id] && db.state[u.id].game && db.state[u.id].game.xp) || 0, last: mine.length ? mine[mine.length - 1].at : null };
      }).sort((a, b) => b.solved - a.solved || b.xp - a.xp || a.id - b.id).slice(0, 200);
    },
    async solvers(problemId) {
      const first = new Map();
      const peeked = uid => { const g = db.state[uid] && db.state[uid].game; return g && g.peeked && g.peeked[problemId]; };
      for (const s of db.subs) if (s.problemId === problemId && s.verdict === 'AC' && !first.has(s.uid) && !peeked(s.uid)) first.set(s.uid, s.at);
      return [...first].map(([uid, at]) => { const u = db.users.find(x => x.id === uid); return { name: u.display_name, username: u.username, at }; }).slice(0, 100);
    },
  };
}

function open() {
  const url = cleanUrl(process.env.DATABASE_URL);
  if (url) return Object.assign(pgStore(url), { hint: urlHint(url) });
  return fileStore(process.env.STORE_FILE || path.join(__dirname, 'data', 'store.json'));
}
module.exports = { open, MAX_CODE };
