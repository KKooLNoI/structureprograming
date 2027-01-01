/* account.js — บัญชีผู้ใช้ (สมัคร/เข้าสู่ระบบ), ซิงก์ความคืบหน้า+เกม, ประวัติการส่ง, อันดับ */
(function () {
  'use strict';
  const esc = s => String(s).replace(/[&<>"]/g, c => ({ '&': '&amp;', '<': '&lt;', '>': '&gt;', '"': '&quot;' }[c]));
  const API = (window.API_BASE || '').replace(/\/$/, '');
  const KEY = 'auth:v1';
  let auth = (() => { try { return JSON.parse(localStorage.getItem(KEY)) || null; } catch (e) { return null; } })();
  let deps = null, btn = null, timer = null, persistent = true, online = false, needInvite = false;

  async function call(path, opt = {}) {
    const h = Object.assign({}, opt.headers || {});
    if (opt.body && !h['Content-Type']) h['Content-Type'] = 'application/json';
    if (auth) h.Authorization = 'Bearer ' + auth.token;
    const r = await fetch(API + path, Object.assign({}, opt, { headers: h }));
    const j = await r.json().catch(() => ({}));
    if (r.status === 401 && auth && path !== '/api/login') { setAuth(null); }
    if (!r.ok) throw new Error(j.error || r.statusText);
    return j;
  }
  function setAuth(a) { auth = a; if (a) localStorage.setItem(KEY, JSON.stringify(a)); else localStorage.removeItem(KEY); renderBtn(); }

  // ---------------------------------------------------------------- ซิงก์
  const ratio = v => (v && v.total ? v.passed / v.total : 0);
  function mergeProgress(local, remote) {
    const out = Object.assign({}, local);
    for (const id in remote) {
      const a = out[id], b = remote[id];
      if (!a || (b.verdict === 'AC' && a.verdict !== 'AC') || (a.verdict !== 'AC' && ratio(b) > ratio(a))) out[id] = b;
    }
    return out;
  }
  async function pull() {
    const st = await call('/api/state');
    deps.setProgress(mergeProgress(deps.getProgress(), st.progress || {}));
    if (window.Game && Game.merge) Game.merge(st.game || {});
    if (deps.refresh) deps.refresh();
    await pushNow();
  }
  async function pushNow() {
    if (!auth) return;
    try { await call('/api/state', { method: 'PUT', body: JSON.stringify({ progress: deps.getProgress(), game: window.Game ? Game.state() : {} }) }); } catch (e) { /* ลองใหม่ครั้งหน้า */ }
  }
  function push() { if (!auth || !deps) return; clearTimeout(timer); timer = setTimeout(pushNow, 1500); }

  // ---------------------------------------------------------------- UI
  function renderBtn() {
    if (!btn) return;
    btn.className = 'acct' + (auth ? ' on' : '');
    btn.innerHTML = auth ? `<span class="av">${esc([...auth.user.name][0] || '?')}</span><span class="an">${esc(auth.user.name)}</span>` : '👤 <span class="an">เข้าสู่ระบบ</span>';
    btn.title = auth ? 'บัญชีของฉัน' : 'เข้าสู่ระบบเพื่อบันทึกประวัติและซิงก์ข้ามเครื่อง';
  }
  function modal(html) {
    const m = document.createElement('div'); m.className = 'gmodal';
    m.innerHTML = `<div class="gbox acbox"><button class="gx" aria-label="ปิด">✕</button>${html}</div>`;
    m.addEventListener('click', e => { if (e.target === m || e.target.closest('.gx')) m.remove(); });
    document.body.appendChild(m); return m;
  }
  function loginDialog(mode) {
    if (!online) { modal('<h3>ระบบบัญชียังใช้ไม่ได้</h3><p class="gsub">ต้องเปิดผ่านเซิร์ฟเวอร์ตรวจ (Render) ที่เชื่อมต่อได้ก่อน</p>'); return; }
    const reg = mode === 'register';
    const m = modal(`<h3>${reg ? 'สมัครสมาชิก' : 'เข้าสู่ระบบ'}</h3>
      <form class="acform"><label>ชื่อผู้ใช้ <small>(a-z 0-9 _ . - ยาว 3-20 ตัว)</small><input name="username" autocomplete="username" required maxlength="20"></label>
      ${reg ? '<label>ชื่อที่แสดง <small>(เช่น ชื่อเล่น/ชื่อจริง ใครๆ ก็เห็นในอันดับ)</small><input name="name" maxlength="30"></label>' : ''}
      <label>รหัสผ่าน <small>(อย่างน้อย 6 ตัว)</small><input name="password" type="password" autocomplete="${reg ? 'new-password' : 'current-password'}" required minlength="6" maxlength="100"></label>
      ${reg && needInvite ? '<label>รหัสเชิญ <small>(ขอจากเจ้าของเว็บ)</small><input name="invite" required maxlength="100" autocapitalize="off" autocorrect="off"></label>' : ''}
      <div class="acerr" role="alert"></div>
      <button class="go" type="submit">${reg ? 'สมัครและเข้าสู่ระบบ' : 'เข้าสู่ระบบ'}</button></form>
      <p class="gsub">${reg ? 'มีบัญชีแล้ว? <a href="#" data-sw="login">เข้าสู่ระบบ</a>' : 'ยังไม่มีบัญชี? <a href="#" data-sw="register">สมัครสมาชิก</a>'}</p>
      <p class="gnote">ประวัติการส่งโค้ด ความคืบหน้า และ XP จะถูกบันทึกกับบัญชีนี้ ผู้อื่นเห็นเฉพาะชื่อที่แสดง จำนวนข้อที่ผ่าน และ XP</p>`);
    m.querySelector('[data-sw]').addEventListener('click', e => { e.preventDefault(); m.remove(); loginDialog(e.target.dataset.sw); });
    const f = m.querySelector('form'); f.username.focus();
    f.addEventListener('submit', async e => {
      e.preventDefault(); const b = f.querySelector('button'); b.disabled = true; m.querySelector('.acerr').textContent = '';
      try {
        const r = await call(reg ? '/api/register' : '/api/login', { method: 'POST', body: JSON.stringify({ username: f.username.value, password: f.password.value, name: reg ? f.name.value : undefined, invite: reg && needInvite ? f.invite.value : undefined }) });
        setAuth({ token: r.token, user: r.user }); m.remove(); await pull();
        toast(`<b>👋 สวัสดี ${esc(r.user.name)}</b><br>ซิงก์ข้อมูลเรียบร้อย`);
      } catch (err) { m.querySelector('.acerr').textContent = err.message; b.disabled = false; }
    });
  }
  function toast(html) { const box = document.getElementById('toasts') || Object.assign(document.body.appendChild(document.createElement('div')), { id: 'toasts' }); const t = document.createElement('div'); t.className = 'toast'; t.innerHTML = html; box.appendChild(t); setTimeout(() => t.classList.add('out'), 3000); setTimeout(() => t.remove(), 3600); }
  function menu() {
    const m = modal(`<h3>👤 ${esc(auth.user.name)}</h3><p class="gsub">@${esc(auth.user.username)}${persistent ? '' : '<br>⚠️ เซิร์ฟเวอร์นี้ยังเก็บข้อมูลชั่วคราว (ยังไม่ได้ตั้งฐานข้อมูลถาวร) ประวัติอาจหายเมื่อเซิร์ฟเวอร์รีสตาร์ท'}</p>
      <div class="acmenu"><button class="ghost" data-a="history">📜 ประวัติการส่งของฉัน</button><button class="ghost" data-a="board">🏆 อันดับผู้เรียน</button><button class="ghost" data-a="pw">🔑 เปลี่ยนรหัสผ่าน</button><button class="ghost" data-a="out">ออกจากระบบ</button></div>`);
    m.addEventListener('click', async e => {
      const a = e.target.closest('[data-a]'); if (!a) return; m.remove();
      if (a.dataset.a === 'out') { await pushNow(); try { await call('/api/logout', { method: 'POST' }); } catch (x) { /* ignore */ } setAuth(null); toast('ออกจากระบบแล้ว'); }
      else if (a.dataset.a === 'pw') passwordDialog();
      else deps.go(a.dataset.a);
    });
  }

  function passwordDialog() {
    const m = modal(`<h3>🔑 เปลี่ยนรหัสผ่าน</h3>
      <form class="acform"><label>รหัสผ่านเดิม<input name="old" type="password" autocomplete="current-password" required maxlength="100"></label>
      <label>รหัสผ่านใหม่ <small>(อย่างน้อย 6 ตัว)</small><input name="password" type="password" autocomplete="new-password" required minlength="6" maxlength="100"></label>
      <div class="acerr" role="alert"></div><button class="go" type="submit">เปลี่ยนรหัสผ่าน</button></form>
      <p class="gnote">เครื่องอื่นที่เข้าสู่ระบบด้วยบัญชีนี้จะถูกออกจากระบบ</p>`);
    const f = m.querySelector('form'); f.old.focus();
    f.addEventListener('submit', async e => {
      e.preventDefault(); const b = f.querySelector('button'); b.disabled = true; m.querySelector('.acerr').textContent = '';
      try { await call('/api/password', { method: 'POST', body: JSON.stringify({ old: f.old.value, password: f.password.value }) }); m.remove(); toast('เปลี่ยนรหัสผ่านแล้ว'); }
      catch (err) { m.querySelector('.acerr').textContent = err.message; b.disabled = false; }
    });
  }

  // ---------------------------------------------------------------- หน้าประวัติ / อันดับ
  const VERDICT = { AC: ['AC', 'ผ่าน'], WA: ['WA', 'ผลลัพธ์ไม่ตรง'], RE: ['RE', 'Runtime Error'], TLE: ['TLE', 'ช้าเกินเวลา'], CE: ['CE', 'คอมไพล์ไม่ผ่าน'], OLE: ['OLE', 'output เกิน'], RULE: ['RULE', 'ผิดเงื่อนไขโจทย์'] };
  const when = s => { const d = new Date(s); return isNaN(d) ? '' : d.toLocaleString('th-TH', { dateStyle: 'medium', timeStyle: 'short' }); };
  const tag = v => `<span class="tag ${v === 'AC' ? 'AC' : v === 'RULE' ? 'RULE' : 'WA'}">${esc(v)}</span>`;
  const ptitle = id => { const p = deps.problems().find(x => x.id === id); return p ? `${id.toUpperCase()} · ${p.title}` : id; };

  async function renderHistory(root) {
    root.innerHTML = '<div class="page"><div class="hero vh"><h1>📜 ประวัติการส่งของฉัน</h1><p>ทุกครั้งที่ส่งโค้ดตรวจตอนเข้าสู่ระบบ จะถูกบันทึกไว้ (เก็บล่าสุด 2,000 ครั้ง) กดดูโค้ดและนำกลับไปแก้ต่อได้</p></div><div class="card" id="hbody">กำลังโหลด…</div></div>';
    const body = root.querySelector('#hbody');
    if (!auth) { body.innerHTML = '<div class="empty">เข้าสู่ระบบก่อนเพื่อดูประวัติ <button class="go" id="hl">เข้าสู่ระบบ</button></div>'; body.querySelector('#hl').onclick = () => loginDialog(); return; }
    try {
      const { items } = await call('/api/history?limit=300');
      if (!items.length) { body.innerHTML = '<div class="empty">ยังไม่มีประวัติ — ลองส่งโค้ดข้อแรกดู!</div>'; return; }
      const solved = new Set(items.filter(i => i.verdict === 'AC').map(i => i.problemId));
      body.innerHTML = `<div class="hsum">ส่งทั้งหมด ${items.length}${items.length >= 300 ? '+' : ''} ครั้ง · ผ่านแล้ว ${solved.size} ข้อ</div><div class="htable">${items.map(i => `<div class="hrow" data-id="${i.id}">
        <span class="hp">${esc(ptitle(i.problemId))}</span>${tag(i.verdict)}<span class="hs">${i.passed}/${i.total}</span><span class="ht">${esc(when(i.at))}</span>
        <span class="hb"><button class="ghost" data-view="${i.id}">ดูโค้ด</button><button class="ghost" data-open="${esc(i.problemId)}">เปิดโจทย์</button></span><div class="hcode" hidden></div></div>`).join('')}</div>`;
      body.addEventListener('click', async e => {
        const o = e.target.closest('[data-open]'); if (o) return deps.go(o.dataset.open);
        const v = e.target.closest('[data-view]'); if (!v) return;
        const row = v.closest('.hrow'), box = row.querySelector('.hcode');
        if (!box.hidden) { box.hidden = true; return; }
        if (!box.dataset.loaded) {
          try { const s = await call('/api/history/' + v.dataset.view); box.innerHTML = `<pre></pre><div class="row"><button class="go" data-use>นำโค้ดนี้ไปใส่ในช่องเขียนโค้ด</button><button class="ghost" data-copy>คัดลอก</button></div>`; box.querySelector('pre').textContent = s.code; box.dataset.loaded = '1'; box.dataset.pid = s.problemId; box._code = s.code; }
          catch (err) { box.textContent = err.message; }
        }
        box.hidden = false;
        box.onclick = ev => {
          if (ev.target.closest('[data-copy]')) { navigator.clipboard && navigator.clipboard.writeText(box._code); toast('คัดลอกแล้ว'); }
          if (ev.target.closest('[data-use]')) {
            if (!confirmReplace(localStorage.getItem('code:' + box.dataset.pid), box._code)) return;
            localStorage.setItem('code:' + box.dataset.pid, box._code); deps.go(box.dataset.pid);
          }
        };
      });
    } catch (e) { body.innerHTML = `<div class="empty">${esc(e.message)}</div>`; }
  }

  async function renderBoard(root) {
    root.innerHTML = '<div class="page"><div class="hero vh"><h1>🏆 อันดับผู้เรียน</h1><p>เรียงตามจำนวนข้อที่ผ่าน แล้วตามด้วย XP (นับเฉพาะข้อที่ส่งตรวจตอนเข้าสู่ระบบ)</p></div><div class="card" id="bbody">กำลังโหลด…</div></div>';
    const body = root.querySelector('#bbody');
    try {
      const { items } = await call('/api/board');
      if (!items.length) { body.innerHTML = '<div class="empty">ยังไม่มีผู้สมัคร</div>'; return; }
      body.innerHTML = `<div class="htable">${items.map((u, i) => `<div class="hrow brow${auth && auth.user.username === u.username ? ' me' : ''}"><span class="rk">${i < 3 ? ['🥇', '🥈', '🥉'][i] : i + 1}</span><span class="hp">${esc(u.name)} <small>@${esc(u.username)}</small></span><span class="hs">ผ่าน ${u.solved} ข้อ</span><span class="hs">${u.xp} XP</span><span class="ht">${u.last ? 'ส่งล่าสุด ' + esc(when(u.last)) : ''}</span></div>`).join('')}</div>`;
    } catch (e) { body.innerHTML = `<div class="empty">${esc(e.message)}</div>`; }
  }

  // ในหน้าโจทย์: ประวัติข้อนี้ของฉัน + ใครผ่านข้อนี้บ้าง
  async function problemPanel(el, pid) {
    if (!online) return;
    el.innerHTML = '<div class="card ppanel"><div class="ph">กำลังโหลดประวัติ…</div></div>';
    const [mine, sv] = await Promise.all([auth ? call('/api/history?problem=' + encodeURIComponent(pid) + '&limit=20').catch(() => ({ items: [] })) : Promise.resolve(null), call('/api/solvers/' + encodeURIComponent(pid)).catch(() => ({ items: [] }))]);
    el.innerHTML = `<div class="card ppanel"><div class="pcols">
      <div><b>📜 ประวัติของฉันในข้อนี้</b>${mine === null ? '<div class="none"><a href="#" data-login>เข้าสู่ระบบ</a> เพื่อบันทึกประวัติ</div>' : mine.items.length ? mine.items.map(i => `<div class="pl">${tag(i.verdict)} <span>${i.passed}/${i.total}</span> <small>${esc(when(i.at))}</small></div>`).join('') : '<div class="none">ยังไม่เคยส่ง</div>'}</div>
      <div><b>✅ ผู้ที่ผ่านข้อนี้ (${sv.items.length})</b>${sv.items.length ? sv.items.slice(0, 15).map(s => `<div class="pl">${esc(s.name)} <small>${esc(when(s.at))}</small></div>`).join('') + (sv.items.length > 15 ? '<div class="none">…และอีก ' + (sv.items.length - 15) + ' คน</div>' : '') : '<div class="none">ยังไม่มีใครผ่าน — เป็นคนแรกเลย!</div>'}</div></div></div>`;
    const a = el.querySelector('[data-login]'); if (a) a.onclick = e => { e.preventDefault(); loginDialog(); };
  }

  const Acct = {
    async init(d) {
      deps = d;
      btn = document.createElement('button'); btn.id = 'acct'; btn.addEventListener('click', () => auth ? menu() : loginDialog());
      const st = document.getElementById('stat'); st.parentNode.insertBefore(btn, st.previousSibling && st.previousSibling.id === 'gm' ? st.previousSibling : st);
      renderBtn();
      try { const c = await fetch(API + '/api/config', { cache: 'no-store' }).then(r => r.json()); online = !!c.accounts; persistent = !!c.persistent; needInvite = !!c.invite; } catch (e) { online = false; }
      if (!online) { btn.hidden = true; return; }
      if (auth) { try { const me = await call('/api/me'); auth.user = me.user; setAuth(auth); await pull(); } catch (e) { /* ยังออนไลน์ไม่ได้/ token หมดอายุ */ } }
    },
    push, loggedIn: () => !!auth, user: () => auth && auth.user, headers: () => (auth ? { Authorization: 'Bearer ' + auth.token } : {}),
    renderHistory, renderBoard, problemPanel, login: loginDialog,
  };
  window.Acct = Acct;
})();
