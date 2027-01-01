// ทดสอบ API ทั้งชุดกับเซิร์ฟเวอร์จริงในเครื่อง (ต้อง build ก่อน) : node tools/api_test.js
// ตั้ง TEST_DATABASE_URL เพื่อทดสอบกับ Postgres (ใช้ฐานข้อมูลทดสอบเท่านั้น) ไม่ตั้ง = ใช้ไฟล์ชั่วคราว
const { spawn } = require('child_process');
const assert = require('assert');
const fs = require('fs');
const os = require('os');
const path = require('path');

const PORT = 3900 + Math.floor(Math.random() * 90), BASE = `http://127.0.0.1:${PORT}`;
const tmp = fs.mkdtempSync(path.join(os.tmpdir(), 'apitest-'));
const server = spawn('node', [path.join(__dirname, '..', 'server.js')], {
  stdio: 'inherit',
  env: { ...process.env, PORT, HOST: '127.0.0.1', INVITE_CODE: 'test-invite', DATABASE_URL: process.env.TEST_DATABASE_URL || '', STORE_FILE: path.join(tmp, 's.json') },
});
let ip = 0;
async function call(method, url, body, token) {
  const headers = { 'Content-Type': 'application/json', 'cf-connecting-ip': `10.0.0.${++ip % 250}` };
  if (token) headers.Authorization = 'Bearer ' + token;
  const r = await fetch(BASE + url, { method, headers, body: body && JSON.stringify(body) });
  return { status: r.status, ...(await r.json()) };
}

async function main() {
  for (let i = 0; ; i++) { try { await fetch(BASE + '/healthz'); break; } catch (e) { if (i > 50) throw e; await new Promise(r => setTimeout(r, 100)); } }
  const data = require('../problems/data.json');
  const p = data.find(x => x.id === 'w02-7'), name = 'ci_' + Date.now().toString(36);

  assert.strictEqual((await call('GET', '/api/config')).invite, true);
  assert.strictEqual((await call('POST', '/api/register', { username: name, password: 'secret1' })).status, 403, 'ไม่มีรหัสเชิญ');
  assert.strictEqual((await call('POST', '/api/submit', { problemId: p.id, code: p.solution })).status, 401, 'ไม่ล็อกอินส่งตรวจไม่ได้');
  const reg = await call('POST', '/api/register', { username: name, password: 'secret1', invite: 'test-invite' });
  assert.strictEqual(reg.status, 200);
  const t = reg.token;
  assert.strictEqual((await call('POST', '/api/submit', { problemId: p.id, code: p.solution }, t)).verdict, 'AC');
  assert.strictEqual((await call('POST', '/api/submit', { problemId: p.id, code: 'int main(){return 0;}\u0000' }, t)).status, 200);
  await new Promise(r => setTimeout(r, 300));
  assert.strictEqual((await call('GET', '/api/history', null, t)).items.length, 2);

  const mine = async () => (await call('GET', '/api/board')).items.find(u => u.username === name).solved;
  const solvers = async () => (await call('GET', '/api/solvers/' + p.id)).items.filter(u => u.username === name).length;
  assert.strictEqual(await mine(), 1);
  assert.strictEqual(await solvers(), 1);
  assert.strictEqual((await call('PUT', '/api/state', { progress: {}, game: { xp: 5, peeked: { [p.id]: true } } }, t)).status, 200);
  assert.strictEqual(await mine(), 0, 'ข้อที่ดูเฉลยก่อนไม่นับในอันดับ');
  assert.strictEqual(await solvers(), 0);

  assert.strictEqual((await call('POST', '/api/password', { old: 'secret1', password: 'secret2' }, t)).status, 200);
  assert.strictEqual((await call('POST', '/api/login', { username: name, password: 'secret1' })).status, 401);
  assert.strictEqual((await call('POST', '/api/login', { username: name, password: 'secret2' })).status, 200);
  assert.strictEqual((await call('POST', '/api/logout', null, t)).status, 200);
  assert.strictEqual((await call('GET', '/api/me', null, t)).status, 401);
  console.log('api_test ผ่าน', process.env.TEST_DATABASE_URL ? '(postgres)' : '(ไฟล์)');
}
main().catch(e => { console.error(e); process.exitCode = 1; }).finally(() => { server.kill(); fs.rmSync(tmp, { recursive: true, force: true }); });
