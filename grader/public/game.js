/* game.js — ระบบเกม: XP / เลเวล / streak / badge / ภารกิจรายวัน (เก็บใน localStorage) */
(function () {
  'use strict';
  const KEY = 'game:v1';
  const esc = s => String(s).replace(/[&<>"]/g, c => ({ '&': '&amp;', '<': '&lt;', '>': '&gt;', '"': '&quot;' }[c]));
  const XP = { easy: 10, medium: 25, hard: 50, none: 15 };
  const TITLES = ['Newbie 🐣', 'Coder 💻', 'Debugger 🐞', 'Loop Master 🔁', 'Array Hero 📦', 'Pointer Ninja 🥷', 'Recursion Wizard 🧙', 'Algorithm Knight ⚔️', 'Code Samurai 🗡️', 'Grandmaster 👑'];
  const need = n => 30 * n * (n - 1);              // XP สะสมที่ต้องมีเพื่อถึงเลเวล n
  const levelOf = xp => { let n = 1; while (need(n + 1) <= xp) n++; return n; };
  const today = () => { const d = new Date(); return `${d.getFullYear()}-${String(d.getMonth() + 1).padStart(2, '0')}-${String(d.getDate()).padStart(2, '0')}`; };
  const dayDiff = (a, b) => Math.round((new Date(b) - new Date(a)) / 864e5);

  let S = load(), P = [], getProg = () => ({});
  function load() { try { return Object.assign({ xp: 0, solved: {}, attempts: {}, peeked: {}, streak: 0, best: 0, last: null, badges: {}, viz: 0, quest: { date: '', n: 0, done: false } }, JSON.parse(localStorage.getItem(KEY) || '{}')); } catch (e) { return { xp: 0, solved: {}, attempts: {}, streak: 0, best: 0, last: null, badges: {}, viz: 0, quest: { date: '', n: 0, done: false } }; } }
  const save = () => { localStorage.setItem(KEY, JSON.stringify(S)); if (window.Acct) Acct.push(); };
  const probOf = id => P.find(p => p.id === id);
  const count = f => Object.keys(S.solved).filter(id => { const p = probOf(id); return p && f(p); }).length;

  const BADGES = [
    { id: 'first', ic: '🌱', n: 'ก้าวแรก', d: 'ผ่านโจทย์ข้อแรก', ok: () => Object.keys(S.solved).length >= 1 },
    { id: 'ten', ic: '🔟', n: 'สิบข้อแรก', d: 'ผ่าน 10 ข้อ', ok: () => Object.keys(S.solved).length >= 10 },
    { id: 'fifty', ic: '🏅', n: 'ห้าสิบข้อ', d: 'ผ่าน 50 ข้อ', ok: () => Object.keys(S.solved).length >= 50 },
    { id: 'hundred', ic: '💯', n: 'ร้อยข้อ', d: 'ผ่าน 100 ข้อ', ok: () => Object.keys(S.solved).length >= 100 },
    { id: 'hard1', ic: '🔥', n: 'ท้าทายตัวเอง', d: 'ผ่านโจทย์ระดับยาก 1 ข้อ', ok: () => count(p => p.level === 'hard') >= 1 },
    { id: 'hard5', ic: '🐉', n: 'นักล่าข้อยาก', d: 'ผ่านโจทย์ระดับยาก 5 ข้อ', ok: () => count(p => p.level === 'hard') >= 5 },
    { id: 'first5', ic: '🎯', n: 'แม่นยำ', d: 'ผ่านตั้งแต่ส่งครั้งแรก 5 ข้อ', ok: () => Object.values(S.solved).filter(x => x.first).length >= 5 },
    { id: 'streak3', ic: '📅', n: 'ต่อเนื่อง 3 วัน', d: 'ฝึกติดต่อกัน 3 วัน', ok: () => S.best >= 3 },
    { id: 'streak7', ic: '🗓️', n: 'ต่อเนื่อง 7 วัน', d: 'ฝึกติดต่อกัน 7 วัน', ok: () => S.best >= 7 },
    { id: 'viz5', ic: '👁️', n: 'นักสังเกตการณ์', d: 'ใช้ Visualizer ดูโค้ดทำงาน 5 ครั้ง', ok: () => S.viz >= 5 },
    { id: 'viz25', ic: '🔭', n: 'เห็นทุกขั้นตอน', d: 'ใช้ Visualizer 25 ครั้ง', ok: () => S.viz >= 25 },
    { id: 'topic', ic: '🧩', n: 'จบหัวข้อ', d: 'ผ่านโจทย์ประยุกต์ครบทั้งหัวข้อ', ok: () => { const t = {}; P.filter(p => p.course === 'applied').forEach(p => { const k = p.id.split('-')[0]; (t[k] = t[k] || [0, 0])[1]++; if (S.solved[p.id]) t[k][0]++; }); return Object.values(t).some(([a, b]) => b && a === b); } },
    { id: 'week', ic: '🏆', n: 'จบสัปดาห์', d: 'ผ่านโจทย์ C Lab ครบทั้ง 1 สัปดาห์', ok: () => { const t = {}; P.filter(p => !p.course || p.course === 'c').forEach(p => { (t[p.week] = t[p.week] || [0, 0])[1]++; if (S.solved[p.id]) t[p.week][0]++; }); return Object.values(t).some(([a, b]) => b && a === b); } },
  ];

  // ---------------------------------------------------------------- UI
  let btn;
  function toast(html, cls) {
    let box = document.getElementById('toasts'); if (!box) { box = document.createElement('div'); box.id = 'toasts'; document.body.appendChild(box); }
    const t = document.createElement('div'); t.className = 'toast ' + (cls || ''); t.innerHTML = html; box.appendChild(t);
    setTimeout(() => t.classList.add('out'), 3800); setTimeout(() => t.remove(), 4400);
  }
  function confetti(n) {
    const c = document.createElement('canvas'); c.className = 'confetti'; document.body.appendChild(c);
    const W = c.width = innerWidth, H = c.height = innerHeight, x = c.getContext('2d');
    const cols = ['#4f46e5', '#7c3aed', '#0f8a5f', '#f59e0b', '#ef4444', '#06b6d4'];
    const ps = Array.from({ length: n || 90 }, () => ({ x: W / 2 + (Math.random() - .5) * 200, y: H * .35, vx: (Math.random() - .5) * 11, vy: -Math.random() * 11 - 3, r: Math.random() * 6 + 3, c: cols[Math.random() * cols.length | 0], a: Math.random() * 6, va: (Math.random() - .5) * .4 }));
    let f = 0;
    (function tick() { x.clearRect(0, 0, W, H); ps.forEach(p => { p.vy += .35; p.x += p.vx; p.y += p.vy; p.a += p.va; x.save(); x.translate(p.x, p.y); x.rotate(p.a); x.fillStyle = p.c; x.fillRect(-p.r, -p.r / 2, p.r * 2, p.r); x.restore(); }); if (++f < 110) requestAnimationFrame(tick); else c.remove(); })();
  }
  function renderBtn() {
    if (!btn) return;
    const lv = levelOf(S.xp), a = need(lv), b = need(lv + 1), pct = Math.round(100 * (S.xp - a) / (b - a));
    btn.innerHTML = `<span class="lvn">Lv ${lv}</span><span class="xpbar"><i style="width:${pct}%"></i></span><span class="xpn">${S.xp} XP</span>${S.streak > 0 && S.last && dayDiff(S.last, today()) <= 1 ? `<span class="stk">🔥${S.streak}</span>` : ''}`;
    btn.title = `${TITLES[Math.min(lv - 1, TITLES.length - 1)]} — คลิกเพื่อดูภารกิจและเหรียญ`;
  }
  function panel() {
    const lv = levelOf(S.xp), a = need(lv), b = need(lv + 1), pct = Math.round(100 * (S.xp - a) / (b - a));
    const q = S.quest.date === today() ? S.quest : { n: 0, done: false };
    const unlocked = BADGES.filter(x => S.badges[x.id]).length;
    const m = document.createElement('div'); m.className = 'gmodal';
    m.innerHTML = `<div class="gbox"><button class="gx" aria-label="ปิด">✕</button>
      <div class="gtop"><div class="glv">${lv}</div><div><h3>${TITLES[Math.min(lv - 1, TITLES.length - 1)]}</h3><div class="gsub">${S.xp} XP · อีก ${b - S.xp} XP ถึงเลเวล ${lv + 1}</div><div class="xpbar big"><i style="width:${pct}%"></i></div></div></div>
      <div class="gstats"><div><b>${Object.keys(S.solved).length}</b><span>ข้อที่ผ่าน</span></div><div><b>${S.streak > 0 && S.last && dayDiff(S.last, today()) <= 1 ? S.streak : 0} 🔥</b><span>วันต่อเนื่อง</span></div><div><b>${S.best}</b><span>สถิติสูงสุด</span></div><div><b>${S.viz}</b><span>ครั้งที่ดู Visualizer</span></div></div>
      <div class="gquest ${q.done ? 'done' : ''}"><b>🎯 ภารกิจวันนี้</b><span>ผ่านโจทย์ 2 ข้อ (+20 XP)</span><div class="xpbar"><i style="width:${Math.min(100, q.n * 50)}%"></i></div><small>${q.done ? 'สำเร็จแล้ว ✔' : `ผ่านแล้ว ${q.n}/2 ข้อ`}</small></div>
      <h4>เหรียญรางวัล ${unlocked}/${BADGES.length}</h4>
      <div class="badges">${BADGES.map(x => `<div class="bdg ${S.badges[x.id] ? 'on' : ''}" title="${esc(x.d)}"><span>${S.badges[x.id] ? x.ic : '🔒'}</span><b>${esc(x.n)}</b><small>${esc(x.d)}</small></div>`).join('')}</div>
      <div class="gnote">XP ต่อข้อ: ง่าย ${XP.easy} · กลาง ${XP.medium} · ยาก ${XP.hard} · อื่น ๆ ${XP.none} (+5 ถ้าผ่านตั้งแต่ครั้งแรก)</div></div>`;
    m.addEventListener('click', e => { if (e.target === m || e.target.closest('.gx')) m.remove(); });
    document.body.appendChild(m);
  }
  function checkBadges(silent) {
    const got = [];
    for (const b of BADGES) if (!S.badges[b.id] && b.ok()) { S.badges[b.id] = today(); got.push(b); }
    if (!silent) got.forEach(b => toast(`<b>${b.ic} ได้เหรียญใหม่!</b><br>${esc(b.n)} — ${esc(b.d)}`, 'badge'));
    return got;
  }
  function addXp(n, silent) {
    const before = levelOf(S.xp); S.xp += n; const after = levelOf(S.xp);
    if (!silent && after > before) { setTimeout(() => { toast(`<b>⬆ เลเวลอัป!</b><br>Lv ${after} — ${TITLES[Math.min(after - 1, TITLES.length - 1)]}`, 'lvup'); confetti(160); }, 500); }
  }
  function touchDay() {
    const t = today();
    if (S.last === t) return;
    S.streak = S.last && dayDiff(S.last, t) === 1 ? S.streak + 1 : 1; S.best = Math.max(S.best, S.streak); S.last = t;
  }

  const Game = {
    init(problems, getProgress) {
      P = problems; getProg = getProgress;
      btn = document.createElement('button'); btn.id = 'gm'; btn.className = 'gm'; btn.addEventListener('click', panel);
      const st = document.getElementById('stat'); st.parentNode.insertBefore(btn, st);
      // ให้ XP ย้อนหลังสำหรับข้อที่เคยผ่านแล้ว (ไม่แสดงเอฟเฟกต์)
      const pr = getProg(); let any = false;
      for (const id in pr) if (pr[id] && pr[id].total && pr[id].passed === pr[id].total && !S.solved[id] && !S.peeked[id]) {
        const p = probOf(id); if (!p) continue; const xp = XP[p.level] || XP.none; S.solved[id] = { xp, date: today(), first: false, retro: true }; S.xp += xp; any = true;
      }
      if (any) { checkBadges(true); save(); }
      renderBtn();
    },
    // เรียกหลังตรวจทุกครั้ง
    report(p, ok) {
      S.attempts[p.id] = (S.attempts[p.id] || 0) + 1;
      if (!ok) { save(); return; }
      if (S.solved[p.id]) { save(); return; }
      if (S.peeked[p.id]) { save(); toast('<b>✅ ผ่านแล้ว</b><br>ข้อนี้เปิดเฉลยก่อนทำผ่าน จึงไม่ได้ XP', 'ok'); return; }
      const first = S.attempts[p.id] === 1, base = XP[p.level] || XP.none, gain = base + (first ? 5 : 0);
      S.solved[p.id] = { xp: gain, date: today(), first }; touchDay();
      const t = today(); if (S.quest.date !== t) S.quest = { date: t, n: 0, done: false };
      S.quest.n++; addXp(gain);
      toast(`<b>✅ ผ่านแล้ว! +${gain} XP</b>${first ? '<br>ผ่านตั้งแต่ครั้งแรก +5 โบนัส' : ''}`, 'ok'); confetti(first ? 120 : 70);
      if (!S.quest.done && S.quest.n >= 2) { S.quest.done = true; addXp(20); setTimeout(() => toast('<b>🎯 ภารกิจวันนี้สำเร็จ! +20 XP</b>', 'badge'), 900); }
      checkBadges(); save(); renderBtn();
    },
    // เปิดเฉลยก่อนทำผ่าน: ข้อนั้นไม่ได้ XP และไม่นับในอันดับ
    canPeekFree: id => !!(S.solved[id] || S.peeked[id]),
    peek(id) { if (!S.solved[id] && !S.peeked[id]) { S.peeked[id] = true; save(); } },
    onViz() { S.viz++; if (checkBadges().length || S.viz % 5 === 0) { renderBtn(); } save(); },
    // รวมข้อมูลเกมจากเซิร์ฟเวอร์ (ซิงก์ข้ามเครื่อง): เอาค่าที่มากกว่า / union
    merge(r) {
      if (!r || typeof r !== 'object') return;
      for (const id in (r.solved || {})) if (!S.solved[id]) S.solved[id] = r.solved[id];
      for (const id in (r.peeked || {})) if (!S.solved[id]) S.peeked[id] = true;
      for (const id in (r.badges || {})) if (!S.badges[id]) S.badges[id] = r.badges[id];
      for (const id in (r.attempts || {})) S.attempts[id] = Math.max(S.attempts[id] || 0, r.attempts[id]);
      S.xp = Math.max(S.xp, r.xp || 0); S.viz = Math.max(S.viz, r.viz || 0); S.best = Math.max(S.best, r.best || 0);
      if ((r.last || '') > (S.last || '')) { S.last = r.last; S.streak = r.streak || 0; } else if (r.last === S.last) S.streak = Math.max(S.streak, r.streak || 0);
      if (r.quest && r.quest.date >= (S.quest.date || '') && (r.quest.date > S.quest.date || r.quest.n > S.quest.n)) S.quest = r.quest;
      localStorage.setItem(KEY, JSON.stringify(S)); renderBtn();
    },
    open: panel,
    state: () => S,
  };
  window.Game = Game;
})();
