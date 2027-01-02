'use strict';
const $ = s => document.querySelector(s);
const $$ = s => [...document.querySelectorAll(s)];
const esc = s => String(s).replace(/[&<>"]/g, c => ({ '&': '&amp;', '<': '&lt;', '>': '&gt;', '"': '&quot;' }[c]));
const store = {
  get: (k, d) => { try { return JSON.parse(localStorage.getItem(k)) ?? d; } catch (e) { return d; } },
  set: (k, v) => localStorage.setItem(k, JSON.stringify(v)),
};
let problems = [], applied = [], algo = { modules: [], tracks: [], bridges: [] }, current = null, judgeOn = false;
let progress = store.get('progress', {});
let course = store.get('course', 'c');
const closed = new Set(store.get('closed2', []));
const TEMPLATE = '#include <stdio.h>\n\nint main(void) {\n    \n    return 0;\n}\n';
// คำใบ้อยู่ที่ปุ่ม "ขอคำใบ้" ด้านบนเท่านั้น ช่องเขียนโค้ดมีแค่โครง main
// ลบคอมเมนต์แนะนำที่เคยเติมให้อัตโนมัติออกจากโค้ดที่บันทึกไว้ (ลบเฉพาะข้อความที่ตรงกับที่ระบบเคยสร้าง)
function dropOldHint(code, p) {
  const ls = String(p.hint || '').split('\n').map(x => x.trim()).filter(Boolean);
  for (const f of p.require || []) code = code.replace(`// ต้องมีฟังก์ชัน ${f} ในโค้ดนี้\n`, '');
  if (!ls.length) return code;
  const block = '    // 💡 แนวคิด: ' + ls[0] + '\n' + ls.slice(1).map(l => '    //    ' + l + '\n').join('');
  return code.replace(block + '\n    // เขียนโค้ดของคุณต่อจากบรรทัดนี้\n', '').replace(block, '').replace('    // เขียนโค้ดของคุณต่อจากบรรทัดนี้\n', '');
}
const API = (window.API_BASE || '').replace(/\/$/, '');
async function api(path, opt) {
  opt = Object.assign({}, opt); opt.headers = Object.assign({}, window.Acct ? Acct.headers() : {}, opt.headers);
  const r = await fetch(API + path, opt);
  const j = await r.json();
  if (!r.ok) throw new Error(j.error || r.statusText);
  return j;
}
const isC = p => (p.course || 'c') === 'c';
const isP = p => p.course === 'applied';
const isA = p => p.course === 'algo';
const isX = p => p.course === 'exam';
const courseOf = p => isP(p) ? 'applied' : isA(p) ? 'algo' : isX(p) ? 'exam' : 'c';
const COURSES = { c: 'C Lab', applied: 'ประยุกต์ C', algo: 'Algorithm', exam: 'สอบ lab' };
const LV = { easy: 'ง่าย', medium: 'กลาง', hard: 'ยาก' };
const lvBadge = p => p.level ? `<span class="lv ${p.level}">${LV[p.level] || p.level}</span>` : '';
let level = store.get('level', 'all');
const topicOf = id => applied.find(t => t.id === id);
const done = p => progress[p.id] && progress[p.id].passed === progress[p.id].total;
const state = p => { const pr = progress[p.id]; return pr ? (pr.passed === pr.total ? 'ac' : 'part') : ''; };
const modOf = id => algo.modules.find(m => m.id === id);
const modProblems = m => problems.filter(p => isA(p) && p.id.startsWith(m.id + '-'));
const pct = list => list.length ? Math.round(100 * list.filter(done).length / list.length) : 0;

// ---------------------------------------------------------------- แถบด้านข้าง
const mobile = () => matchMedia('(max-width:860px)').matches;
function setSide(open) { document.body.classList.toggle('side-closed', !open); store.set('sideOpen', open); }
$('#burger').addEventListener('click', () => setSide(document.body.classList.contains('side-closed')));
document.addEventListener('keydown', e => { if ((e.ctrlKey || e.metaKey) && e.key.toLowerCase() === 'b') { e.preventDefault(); $('#burger').click(); } });
setSide(mobile() ? false : store.get('sideOpen', true));

$$('.seg button').forEach(b => b.addEventListener('click', () => { course = b.dataset.course; store.set('course', course); renderList(); }));
$('#q').addEventListener('input', renderList);
$$('.lvf button').forEach(b => b.addEventListener('click', () => { level = b.dataset.lv; store.set('level', level); renderList(); }));
const lvOK = p => level === 'all' || !p.level || p.level === level;

function weekGroups(q) {
  const weeks = {};
  for (const p of problems.filter(isC)) {
    const text = `week ${p.week} w${p.week} ${p.no} ${p.title}`.toLowerCase();
    if (q && !text.includes(q)) continue;
    (weeks[p.week] = weeks[p.week] || []).push(p);
  }
  return Object.keys(weeks).map(Number).sort((a, b) => a - b).map(w => ({
    key: 'w' + w, title: `Week ${w}`, icon: '', color: null, items: weeks[w], lesson: null }));
}
function appliedGroups(q) {
  return applied.map(t => {
    const items = problems.filter(p => isP(p) && p.id.startsWith(t.id + '-') && lvOK(p) && (!q || `${t.title} ${p.title} ${p.no} ${p.id} ${LV[p.level] || ''}`.toLowerCase().includes(q)));
    return { key: t.id, title: t.title, icon: t.icon, color: t.color, items, lesson: null };
  }).filter(g => g.items.length);
}
function examGroups(q) {
  return [[1, 'ข้อ 1–9 (เคยทำแล้ว)'], [2, 'ข้อ 10–29 (โจทย์ใหม่)']].map(([w, title]) => ({
    key: 'x' + w, title, icon: '', color: null, lesson: null,
    items: problems.filter(p => isX(p) && p.week === w && (!q || `สอบ lab ${p.no} ${p.title} ${p.id}`.toLowerCase().includes(q))) })).filter(g => g.items.length);
}
function algoGroups(q) {
  return algo.modules.map(m => {
    const items = modProblems(m).filter(p => !q || `${m.title} ${p.title} ${p.no} ${p.id}`.toLowerCase().includes(q));
    return { key: m.id, title: m.title, icon: m.icon, color: m.color, items, lesson: m.id };
  }).filter(g => g.items.length || !q);
}
function renderList() {
  $$('.seg button').forEach(b => b.classList.toggle('on', b.dataset.course === course));
  const q = $('#q').value.trim().toLowerCase();
  $('.lvf').hidden = course !== 'applied';
  $$('.lvf button').forEach(b => b.classList.toggle('on', b.dataset.lv === level));
  const groups = course === 'c' ? weekGroups(q) : course === 'applied' ? appliedGroups(q) : course === 'exam' ? examGroups(q) : algoGroups(q);
  $('#list').innerHTML = groups.map(g => {
    const n = g.items.filter(done).length, isClosed = !q && closed.has(g.key);
    const ic = g.icon ? `<span class="ic" style="background:color-mix(in srgb,${g.color} 16%,transparent)">${g.icon}</span>` : '';
    return `<div class="grp ${isClosed ? 'closed' : ''}" data-k="${g.key}"><button class="gh">${ic}<span>${esc(g.title)}</span><span class="n">${n}/${g.items.length}</span><span class="car">▼</span></button><div class="items">` +
      (g.lesson ? `<div class="item lesson ${location.hash.startsWith('#lesson/' + g.lesson) ? 'sel' : ''}" data-lesson="${g.lesson}"><span>📖</span><span class="t">บทเรียน</span></div>` : '') +
      g.items.map(p => `<div class="item ${current && current.id === p.id ? 'sel' : ''}" data-id="${p.id}"><span class="dot ${state(p)}"></span><span class="no">${esc(p.no)}</span><span class="t">${esc(p.title)}</span>${lvBadge(p)}</div>`).join('') +
      '</div></div>';
  }).join('') || '<div class="empty">ไม่พบโจทย์</div>';
  const mine = problems.filter(p => courseOf(p) === course);
  $('#stat').textContent = `${COURSES[course]}: ผ่านแล้ว ${mine.filter(done).length} / ${mine.length} ข้อ`;
  $$('.nav button').forEach(b => b.classList.toggle('on', (b.dataset.nav === 'map' && location.hash === '#map') || (b.dataset.nav === 'viz' && location.hash === '#viz') || (b.dataset.nav === 'board' && location.hash === '#board') || (b.dataset.nav === 'history' && location.hash === '#history') || (b.dataset.nav === 'home' && (!location.hash || location.hash === '#'))));
}
$('#list').addEventListener('click', e => {
  const l = e.target.closest('.item.lesson');
  if (l) { go('lesson/' + l.dataset.lesson); if (mobile()) setSide(false); return; }
  const it = e.target.closest('.item');
  if (it) { go(it.dataset.id); if (mobile()) setSide(false); return; }
  const b = e.target.closest('.gh');
  if (b) {
    const k = b.parentElement.dataset.k;
    closed.has(k) ? closed.delete(k) : closed.add(k);
    store.set('closed2', [...closed]); renderList();
  }
});
$$('.nav button').forEach(b => b.addEventListener('click', () => go(b.dataset.nav === 'map' ? 'map' : b.dataset.nav === 'viz' ? 'viz' : b.dataset.nav === 'board' ? 'board' : b.dataset.nav === 'history' ? 'history' : '')));
$('#brand').addEventListener('click', () => go(''));

// ---------------------------------------------------------------- เราเตอร์ (hash)
function go(h) { if (('#' + h) === location.hash || (!h && !location.hash)) route(); else location.hash = h; }
window.addEventListener('hashchange', route);
function route() {
  const h = decodeURIComponent(location.hash.replace(/^#/, ''));
  current = null;
  $('#main').scrollTop = 0;
  if (!h) { renderList(); return renderHome(); }
  if (h === 'map') { renderList(); return renderMap(); }
  if (h === 'viz') { renderList(); return renderViz(); }
  if (h === 'history') { renderList(); return Acct.renderHistory($('#main')); }
  if (h === 'board') { renderList(); return Acct.renderBoard($('#main')); }
  let m;
  if ((m = /^lesson\/(\w+)(?:\/(\d+))?$/.exec(h))) {
    const mod = modOf(m[1]);
    if (mod) { course = 'algo'; store.set('course', course); renderList(); return renderLesson(mod, m[2] != null ? Number(m[2]) : null); }
  }
  const p = problems.find(x => x.id === h);
  if (p) { course = courseOf(p); store.set('course', course); return openProblem(p.id); }
  renderList(); renderHome();
}

// ---------------------------------------------------------------- หน้าแรก / แผนที่การเรียน
function nextTodo() {
  return problems.filter(isA).find(p => !done(p)) || null;
}
function mcard(m) {
  const ps = modProblems(m), c = pct(ps), ls = store.get('lesson:' + m.id, -1) + 1;
  return `<div class="mcard" style="--c:${m.color}" data-lesson="${m.id}"><div class="h"><span>${m.icon}</span><span>${esc(m.title)}</span></div>
    <div class="s">${esc(m.summary)}</div><div class="bar"><i style="width:${c}%"></i></div>
    <div class="pc"><span>บทเรียน ${ls}/${m.steps.length} ขั้น</span><span>โจทย์ ${ps.filter(done).length}/${ps.length}</span></div></div>`;
}
function renderHome() {
  const nt = nextTodo(), cDone = problems.filter(p => isC(p) && done(p)).length, cAll = problems.filter(isC).length;
  const aDone = problems.filter(p => isA(p) && done(p)).length, aAll = problems.filter(isA).length;
  const xDone = problems.filter(p => isX(p) && done(p)).length, xAll = problems.filter(isX).length;
  const pDone = problems.filter(p => isP(p) && done(p)).length, pAll = problems.filter(isP).length;
  $('#main').innerHTML = `<div class="page">
    <div class="hero"><h1>Grader — C Lab & Algorithm</h1>
      <p>ส่งโค้ดภาษา C ให้ระบบตรวจกับ test case ทันที · เรียนต่อยอดจากพื้นฐาน C ไปสู่ Algorithm ทีละขั้น</p>
      <div class="cta"><button data-go="map">🗺️ ดูแผนที่การเรียน</button>${nt ? `<button class="alt" data-go="${nt.id}">▶ ทำข้อถัดไป: ${esc(nt.title)}</button>` : ''}
      <button class="alt" data-go="lesson/a01">📖 เริ่มบทเรียน Algorithm</button></div></div>
    <div class="track"><h4>ความคืบหน้า</h4><div class="d">เก็บในเบราว์เซอร์นี้</div>
      <div class="flow"><div class="mcard" style="--c:var(--brand)" data-course="c"><div class="h">💻 C Lab</div><div class="s">โจทย์ Structured Programming Week 1–15</div><div class="bar"><i style="width:${cAll ? Math.round(100 * cDone / cAll) : 0}%"></i></div><div class="pc"><span></span><span>${cDone}/${cAll} ข้อ</span></div></div>
      <div class="mcard" style="--c:#0d9488" data-course="applied"><div class="h">🧩 ประยุกต์ C</div><div class="s">โจทย์ประยุกต์ ${applied.length} หัวข้อ · แบ่งระดับ ง่าย / กลาง / ยาก</div><div class="bar"><i style="width:${pAll ? Math.round(100 * pDone / pAll) : 0}%"></i></div><div class="pc"><span></span><span>${pDone}/${pAll} ข้อ</span></div></div>
      <div class="mcard" style="--c:#dc2626" data-course="exam"><div class="h">📝 สอบ lab</div><div class="s">ชุดฝึกก่อนสอบปฏิบัติ 29 ข้อ · ตรวจแบบห้องสอบ</div><div class="bar"><i style="width:${xAll ? Math.round(100 * xDone / xAll) : 0}%"></i></div><div class="pc"><span></span><span>${xDone}/${xAll} ข้อ</span></div></div>
      <div class="mcard" style="--c:var(--brand2)" data-course="algo"><div class="h">🧠 Algorithm</div><div class="s">โจทย์ประยุกต์ ${algo.modules.length} โมดูล · ${algo.tracks.length} สายการเรียน</div><div class="bar"><i style="width:${aAll ? Math.round(100 * aDone / aAll) : 0}%"></i></div><div class="pc"><span></span><span>${aDone}/${aAll} ข้อ</span></div></div></div></div>
    <div class="sec">โมดูล Algorithm ทั้งหมด</div><div class="flow">${algo.modules.map(mcard).join('')}</div></div>`;
  bindMain();
}
function renderMap() {
  const cw = ws => { const ps = problems.filter(p => isC(p) && ws.includes(p.week)); return { done: ps.filter(done).length, all: ps.length }; };
  $('#main').innerHTML = `<div class="page">
    <div class="hero"><h1>🗺️ แผนที่การเรียน</h1><p>เรียนเรื่องไหนใน C แล้ว ต่อยอดไป Algorithm ไหนได้ — เลือกสายที่ตรงกับเรื่องที่เพิ่งเรียน</p></div>
    <div class="sec">สายการเรียนแนะนำ<small>เรียนจากซ้ายไปขวา</small></div>
    ${algo.tracks.map(t => `<div class="track"><h4 style="color:${t.color}">${esc(t.title)}</h4><div class="d">${esc(t.desc)}</div>
      <div class="flow">${t.modules.map((id, i) => (i ? '<span class="arrow">➜</span>' : '') + mcard(modOf(id))).join('')}</div></div>`).join('')}
    <div class="sec">เรียนใน C แล้ว ต่อยอดอะไรได้<small>เนื้อหา C ที่เรียนมา → Algorithm ที่ใช้ความรู้นั้น</small></div>
    ${algo.bridges.map(b => { const w = cw(b.weeks); return `<div class="bridge"><div class="ctopic"><b>💻 ${esc(b.topic)}</b><small>Week ${b.weeks.join(', ')} · ทำแล้ว ${w.done}/${w.all} ข้อ</small></div><span class="arrow" style="align-self:center">➜</span>
      <div class="balgos">${b.algos.map(a => { const m = modOf(a.module); return `<div class="balgo" style="--c:${m.color}" data-lesson="${m.id}"><span class="ic" style="background:color-mix(in srgb,${m.color} 16%,transparent)">${m.icon}</span><div><b>${esc(m.title)}</b><div class="why">${esc(a.why)}</div></div></div>`; }).join('')}</div></div>`; }).join('')}</div>`;
  bindMain();
}
function bindMain() {
  $$('#main [data-lesson]').forEach(el => el.addEventListener('click', () => go('lesson/' + el.dataset.lesson)));
  $$('#main [data-go]').forEach(el => el.addEventListener('click', () => go(el.dataset.go)));
  $$('#main [data-course]').forEach(el => el.addEventListener('click', () => { course = el.dataset.course; store.set('course', course); setSide(true); renderList(); }));
}

// ---------------------------------------------------------------- Visualizer (ดูโค้ดทำงานทีละขั้น)
let vzPage = null;
function renderViz() {
  const ex = VIZ.EXAMPLES, sel = store.get('vizEx', 0);
  $('#main').innerHTML = `<div class="page"><div class="hero vh"><h1>👁 ดูโค้ดทำงานทีละขั้น</h1>
    <p>เลือกตัวอย่างหรือแก้โค้ดเอง แล้วกด ▶ เล่น — เห็นบรรทัดที่กำลังรัน ตัวแปร อาร์เรย์ call stack และ output เปลี่ยนไปทีละขั้น ย้อนกลับได้</p>
    <div class="exrow">${ex.map((e, i) => `<button class="exb ${i === sel ? 'on' : ''}" data-i="${i}">${esc(e.t)}</button>`).join('')}</div></div>
    <div class="card"><div id="vzhost"></div></div></div>`;
  const host = $('#vzhost');
  const own = store.get('vizCode', null);
  const startCode = own && own.ex === sel ? own.code : ex[sel].c;
  if (vzPage) vzPage.destroy();
  vzPage = VIZ.mount(host, { code: startCode, input: ex[sel].in, onCode: c => store.set('vizCode', { ex: sel, code: c }) });
  $$('.exb').forEach(b => b.addEventListener('click', () => { store.set('vizEx', +b.dataset.i); store.set('vizCode', null); renderViz(); }));
}
function openVizModal(title, code, input) {
  const m = document.createElement('div'); m.className = 'vzmodal';
  m.innerHTML = `<div class="vzbox"><div class="vzh"><b>👁 ดูการทำงานทีละขั้น — ${esc(title)}</b><button class="gx" aria-label="ปิด">✕</button></div><div class="vzin"></div></div>`;
  document.body.appendChild(m);
  const inst = VIZ.mount(m.querySelector('.vzin'), { code, input });
  const close = () => { inst.destroy(); m.remove(); document.removeEventListener('keydown', esc2); };
  const esc2 = e => { if (e.key === 'Escape') close(); };
  document.addEventListener('keydown', esc2);
  m.addEventListener('click', e => { if (e.target === m || e.target.closest('.gx')) close(); });
}

// ---------------------------------------------------------------- บทเรียน
function renderLesson(m, step) {
  const seen = store.get('lesson:' + m.id, -1);
  if (step == null) step = Math.min(seen + 1, m.steps.length - 1);
  step = Math.max(0, Math.min(step, m.steps.length - 1));
  store.set('lesson:' + m.id, Math.max(seen, step));
  const s = m.steps[step], ps = modProblems(m), last = step === m.steps.length - 1;
  const next = algo.modules[algo.modules.findIndex(x => x.id === m.id) + 1];
  $('#main').innerHTML = `<div class="page" style="--c:${m.color}">
    <div class="crumb"><a data-go="map">แผนที่การเรียน</a> › ${esc(m.title)}</div>
    <div class="lhead"><span class="ic" style="background:color-mix(in srgb,${m.color} 16%,transparent)">${m.icon}</span><div><h2>${esc(m.title)}</h2>
      <div class="meta"><span class="pill">ต้องรู้ก่อน: ${esc(m.needs)}</span><span class="pill">ความเร็วที่ได้: ${esc(m.big)}</span></div></div></div>
    <div class="steps">${m.steps.map((x, i) => `<button class="${i === step ? 'on' : i <= seen ? 'done' : ''}" data-step="${i}">${i + 1}. ${esc(x.title)}</button>`).join('')}</div>
    <div class="card"><h3>${step + 1}. ${esc(s.title)}</h3><div class="lbody">${esc(s.body)}</div>
      ${s.code ? `<div class="lcode"><button>คัดลอก</button><pre>${esc(s.code)}</pre></div>` : ''}
      <div class="row"><button class="ghost" id="prev" ${step ? '' : 'disabled'}>← ก่อนหน้า</button>
        ${last ? '' : '<button class="go" id="nxt">ถัดไป →</button>'}<span class="fname">ขั้น ${step + 1} / ${m.steps.length}</span></div></div>
    ${last ? `<div class="card"><h3>🎯 ลองทำโจทย์ (${ps.filter(done).length}/${ps.length} ข้อ)</h3><div class="tbl">${ps.map(p => `<div class="prow" data-go="${p.id}"><span class="dot ${state(p)}"></span><span class="no">${esc(p.no)}</span><span class="t">${esc(p.title)}</span><span class="fname">${(p.tests || []).length} test</span></div>`).join('')}</div>
      ${next ? `<div class="row"><button class="ghost" data-lesson="${next.id}">บทต่อไป: ${next.icon} ${esc(next.title)} →</button></div>` : ''}</div>` : ''}</div>`;
  $$('.steps button').forEach(b => b.addEventListener('click', () => go(`lesson/${m.id}/${b.dataset.step}`)));
  const p = $('#prev'); if (p) p.addEventListener('click', () => go(`lesson/${m.id}/${step - 1}`));
  const n = $('#nxt'); if (n) n.addEventListener('click', () => go(`lesson/${m.id}/${step + 1}`));
  const cp = $('.lcode button'); if (cp) cp.addEventListener('click', e => { navigator.clipboard && navigator.clipboard.writeText(s.code); e.target.textContent = 'คัดลอกแล้ว'; setTimeout(() => { e.target.textContent = 'คัดลอก'; }, 1200); });
  $$('#main [data-go]').forEach(el => el.addEventListener('click', () => go(el.dataset.go)));
  $$('#main [data-lesson]').forEach(el => el.addEventListener('click', () => go('lesson/' + el.dataset.lesson)));
}

// ---------------------------------------------------------------- หน้าโจทย์
// ถามก่อนเขียนทับโค้ดที่ผู้ใช้เขียนเอง (โค้ดว่าง โค้ดตั้งต้น หรือเหมือนของใหม่ ไม่ต้องถาม)
function confirmReplace(cur, next, ...untouched) {
  const v = String(cur || '').trim();
  if (!v || [TEMPLATE, next, ...untouched].some(x => String(x || '').trim() === v)) return true;
  return confirm('โค้ดที่เขียนอยู่ในช่องเขียนโค้ดจะถูกแทนที่ ต้องการเขียนทับไหม');
}

async function openProblem(id) {
  const full = problems.find(x => x.id === id);
  if (!full) return;
  const p = Object.assign({}, full, { require: full.require || [], forbid: full.forbid || [], timeout: full.timeout || 2,
    samples: full.tests.filter(t => t.sample).map(t => ({ input: t.input, output: t.output, files: t.files })), tests: full.tests.length });
  // โจทย์อ่าน/เขียนไฟล์ ตรวจได้เฉพาะแบบส่งโค้ด (โหมดวาง output และตัวจำลองยังไม่รองรับไฟล์)
  const useFiles = !!(p.outfiles || full.tests.some(t => t.files));
  current = p; current.all = full.tests;
  renderList();
  const m = isA(p) ? modOf(p.id.split('-')[0]) : null, tp = isP(p) ? topicOf(p.id.split('-')[0]) : null;
  const siblings = m ? modProblems(m) : tp ? problems.filter(x => x.id.startsWith(tp.id + '-') && lvOK(x)) : problems.filter(x => isC(x) && x.week === p.week);
  const nx = siblings[siblings.findIndex(x => x.id === id) + 1];
  const saved = localStorage.getItem('code:' + id);
  $('#main').innerHTML = `<div class="page">
    <div class="card">
      <h2>${esc(p.title)}</h2>
      <div class="meta">${m ? `<span class="pill mod" data-lesson="${m.id}">${m.icon} ${esc(m.title)} · อ่านบทเรียน</span>` : tp ? `<span class="pill">${tp.icon} ${esc(tp.title)}</span>` : `<span class="pill">Week ${p.week}</span>`}
        ${p.level ? `<span class="pill lvp ${p.level}">ระดับ ${LV[p.level]}</span>` : ''}
        <span class="pill">ข้อ ${esc(p.no)}</span><span class="pill">${p.tests} test case</span><span class="pill">time limit ${p.timeout}s</span>
        ${p.require.map(f => `<span class="pill rule">ต้องมีฟังก์ชัน ${esc(f)}()</span>`).join('')}
        ${p.forbid.map(f => `<span class="pill rule">ห้ามใช้ ${esc(f)}</span>`).join('')}</div>
      <div class="stmt">${esc(p.statement)}</div>
      ${p.samples.map((s, i) => `<div class="samples"><div><b>ตัวอย่าง Input ${i + 1}</b>${useFiles && !s.input.trim() ? '' : `<pre>${esc(s.input)}</pre>`}${Object.entries(s.files || {}).map(([n, c]) => `<b>ไฟล์ ${esc(n)}</b><pre>${esc(c)}</pre>`).join('')}</div><div><b>Output</b><pre>${esc(s.output)}</pre></div></div>`).join('')}
      ${p.hint ? `<details class="tip"><summary>💡 ขอคำใบ้</summary><div>${esc(p.hint)}</div></details>` : ''}
      ${p.solution ? `<details class="sol"><summary>🔑 ดูเฉลยโค้ด<small>เปิดก่อนทำผ่าน จะไม่ได้ XP ข้อนี้</small></summary><div class="solbody"><div class="solbar"><button class="ghost" type="button" id="solCopy">📋 คัดลอกเฉลย</button>${judgeOn ? '<button class="ghost" type="button" id="solLoad">⬇ ใส่ลงช่องเขียนโค้ด</button>' : ''}${useFiles ? '' : '<button class="ghost" type="button" id="solViz">👁 ดูเฉลยทำงานทีละขั้น</button>'}</div><pre>${p.solution.split('\n').map(l => window.VIZ && VIZ.hl ? VIZ.hl(l) : esc(l)).join('\n')}</pre></div></details>` : ''}
    </div>
    <div class="tabs">${judgeOn ? '<button id="tabCode" class="tab on">ส่งโค้ดให้ตรวจ</button>' : ''}<button id="tabOut" class="tab ${judgeOn ? '' : 'on'}" ${useFiles && judgeOn ? 'hidden' : ''}>วาง output เทียบ</button>${useFiles ? '' : '<button id="vizBtn" class="tab vzt" title="จำลองการทำงานของโค้ดในช่องเขียนโค้ด ทีละขั้น">👁 ดูโค้ดทำงานทีละขั้น</button>'}</div>
    <div class="card" id="paneOut" ${judgeOn ? 'hidden' : ''}>${useFiles ? '<div class="hint">ข้อนี้อ่าน/เขียนไฟล์ ต้องใช้โหมดส่งโค้ดให้ตรวจ (ต้องเชื่อมต่อเซิร์ฟเวอร์ตรวจได้)</div>' : pasteHtml(current)}</div>
    <div class="card" id="paneCode" ${judgeOn ? '' : 'hidden'}>
      <div class="drop" id="drop">ลากไฟล์ <b>.c</b> มาวางที่นี่ หรือคลิกเพื่อเลือกไฟล์</div>
      <input type="file" id="file" accept=".c,text/plain" hidden>
      <div class="editor"><pre class="gutter" id="gutter">1</pre><textarea id="code" spellcheck="false" autocapitalize="off" autocorrect="off" autocomplete="off" wrap="off" placeholder="เขียนหรือวางโค้ด C ที่นี่ แล้วกด ส่งตรวจ (Ctrl+Enter)"></textarea></div>
      ${keybarHtml()}
      <div class="row"><button class="go" id="submit">ส่งตรวจ</button><button class="ghost" id="reset">ล้างโค้ด</button><span class="fname" id="fname"></span></div>
    </div>
    <div id="result"></div>
    <div id="ppanel"></div>
    ${nx ? `<div class="row"><button class="ghost" data-go="${nx.id}">ข้อถัดไป: ${esc(nx.title)} →</button></div>` : ''}</div>`;
  bindMain();
  const code = $('#code');
  const setTab = out => { $('#paneOut').hidden = !out; $('#paneCode').hidden = out; $('#result').innerHTML = ''; $('#tabOut').classList.toggle('on', out); if ($('#tabCode')) $('#tabCode').classList.toggle('on', !out); };
  $('#tabOut').addEventListener('click', () => setTab(true));
  if ($('#vizBtn')) $('#vizBtn').addEventListener('click', () => { const c = $('#code').value; openVizModal(p.title, c, (p.samples[0] || { input: '' }).input); });
  if ($('#tabCode')) $('#tabCode').addEventListener('click', () => setTab(false));
  const sol = $('details.sol summary');
  if (sol) sol.addEventListener('click', e => {
    if (sol.parentElement.open || !window.Game || Game.canPeekFree(id) || (progress[id] && progress[id].verdict === 'AC')) return;
    if (confirm('ถ้าเปิดเฉลยตอนนี้ ข้อนี้จะไม่ได้ XP และไม่นับในอันดับ ต้องการเปิดไหม')) Game.peek(id);
    else e.preventDefault();
  });
  if ($('#solCopy')) $('#solCopy').addEventListener('click', e => {
    if (navigator.clipboard) navigator.clipboard.writeText(p.solution);
    e.target.textContent = '✓ คัดลอกแล้ว';
    setTimeout(() => { e.target.textContent = '📋 คัดลอกเฉลย'; }, 1200);
  });
  if ($('#solViz')) $('#solViz').addEventListener('click', () => openVizModal(p.title + ' (เฉลย)', p.solution, (p.samples[0] || { input: '' }).input));
  if (!useFiles) bindPaste(current);
  if (window.Acct && judgeOn) Acct.problemPanel($('#ppanel'), p.id);
  code.value = saved != null ? dropOldHint(saved, p) : TEMPLATE;
  const gutter = $('#gutter');
  const lines = () => { const n = code.value.split('\n').length; gutter.textContent = Array.from({ length: n }, (_, i) => i + 1).join('\n'); };
  const changed = () => { localStorage.setItem('code:' + id, code.value); lines(); };
  code.addEventListener('input', changed);
  code.addEventListener('scroll', () => { gutter.scrollTop = code.scrollTop; });
  const PAIRS = { '(': ')', '[': ']', '{': '}' };
  // คุมดำแล้วพิมพ์ / (หรือ //) หรือกด Ctrl+/ : ใส่ // หน้าทุกบรรทัดที่เลือก ทำซ้ำอีกครั้งเพื่อเอาออก
  let slashAt = 0, slashSel = '';
  const toggleComment = () => {
    const a = code.selectionStart, b = code.selectionEnd, v = code.value;
    const ls = v.lastIndexOf('\n', a - 1) + 1;
    let le = v.indexOf('\n', b > a && v[b - 1] === '\n' ? b - 1 : b);
    if (le < 0) le = v.length;
    const rows = v.slice(ls, le).split('\n'), used = rows.filter(r => r.trim());
    if (!used.length) return;
    const off = used.every(r => /^\s*\/\//.test(r));
    const pad = Math.min(...used.map(r => /^[ \t]*/.exec(r)[0].length));
    const out = rows.map(r => !r.trim() ? r : off ? r.replace(/^(\s*)\/\/ ?/, '$1') : r.slice(0, pad) + '// ' + r.slice(pad)).join('\n');
    code.setRangeText(out, ls, le);
    code.setSelectionRange(ls, ls + out.length);
    slashSel = ls + ':' + (ls + out.length);
    changed();
  };
  code.addEventListener('keydown', e => {
    const a = code.selectionStart, b = code.selectionEnd, v = code.value;
    if ((e.ctrlKey || e.metaKey) && e.key === '/') { e.preventDefault(); toggleComment(); return; }
    if (e.key === 'Tab') { e.preventDefault(); code.setRangeText('    ', a, b, 'end'); changed(); }
    else if ((e.ctrlKey || e.metaKey) && e.key === 'Enter') { e.preventDefault(); submit(); }
    else if (e.key === 'Enter' && !e.ctrlKey && !e.metaKey) {
      e.preventDefault();
      const ls = v.lastIndexOf('\n', a - 1) + 1;
      const indent = /^[ \t]*/.exec(v.slice(ls, a))[0];
      const open = v[a - 1] === '{', close = v[b] === '}';
      const ins = '\n' + indent + (open ? '    ' : '');
      if (open && close) { const pos = a + ins.length; code.setRangeText(ins + '\n' + indent, a, b, 'end'); code.setSelectionRange(pos, pos); }
      else code.setRangeText(ins, a, b, 'end');
      changed();
    } else if (PAIRS[e.key] && a === b) {
      e.preventDefault(); code.setRangeText(e.key + PAIRS[e.key], a, b, 'end'); code.setSelectionRange(a + 1, a + 1); changed();
    } else if ((e.key === ')' || e.key === ']' || e.key === '}') && a === b && v[a] === e.key) {
      e.preventDefault(); code.setSelectionRange(a + 1, a + 1);
    }
  });
  // พิมพ์ " หรือ ' แล้วได้คู่พร้อมเคอร์เซอร์ตรงกลาง (ใช้ beforeinput จึงทำงานกับแป้นพิมพ์มือถือด้วย และแปลง “ ” ‘ ’ เป็นแบบตรง)
  code.addEventListener('beforeinput', e => {
    const a = code.selectionStart, b = code.selectionEnd, v = code.value;
    if (e.inputType === 'deleteContentBackward' && a === b && /["']/.test(v[a - 1] || '') && v[a] === v[a - 1] && v[a - 2] !== '\\') {
      e.preventDefault(); code.setRangeText('', a - 1, a + 1, 'end'); changed(); return;
    }
    if (e.inputType === 'insertText' && (e.data === '/' || e.data === '//') && a !== b) {
      // เลือกตัวอักษรเดียวไว้แล้วพิมพ์ / = แทนที่ตามปกติ (เช่น เปลี่ยน * เป็น /)
      if (b - a < 2) return;
      e.preventDefault();
      // / ตัวที่สองของ "//" ที่พิมพ์ติดกันไม่ทำซ้ำ
      const again = slashSel === a + ':' + b && Date.now() - slashAt < 1500;
      slashAt = again ? 0 : Date.now();
      if (!again) toggleComment();
      return;
    }
    if (e.inputType !== 'insertText' || !/^["'“”‘’]$/.test(e.data || '')) return;
    e.preventDefault();
    const q = /["“”]/.test(e.data) ? '"' : "'";
    const escaped = /(^|[^\\])(\\\\)*\\$/.test(v.slice(0, a)); // พิมพ์ \" หรือ \' ในข้อความ ไม่ต้องเติมคู่
    const apostrophe = q === "'" && /\w/.test(v[a - 1] || ''); // เช่น don't ในคอมเมนต์
    if (a !== b) { code.setRangeText(q + v.slice(a, b) + q, a, b); code.setSelectionRange(a + 1, b + 1); }
    else if (!escaped && v[a] === q) code.setSelectionRange(a + 1, a + 1); // พิมพ์ปิดทับตัวที่เติมให้
    else if (escaped || apostrophe || /\w/.test(v[a] || '')) code.setRangeText(q, a, b, 'end');
    else { code.setRangeText(q + q, a, b); code.setSelectionRange(a + 1, a + 1); }
    changed();
  });
  // ปุ่มสัญลักษณ์สำหรับ iPhone / iPad (กดแล้วแป้นพิมพ์ไม่หุบ)
  const typeKey = k => {
    const a = code.selectionStart, b = code.selectionEnd, v = code.value;
    const put = (text, caret) => { code.setRangeText(text, a, b, 'end'); if (caret != null) code.setSelectionRange(caret, caret); };
    if (k === 'left' || k === 'right') { const p = k === 'left' ? (a === b ? Math.max(0, a - 1) : a) : (a === b ? Math.min(v.length, b + 1) : b); code.setSelectionRange(p, p); return; }
    if (k === '//') { if (a !== b) { toggleComment(); return; } put('// '); }
    else if (k === 'tab') put('    ');
    else if (PAIRS[k] && a === b) put(k + PAIRS[k], a + 1);
    else if (/^[)\]}"']$/.test(k) && a === b && v[a] === k && v[a - 1] !== '\\') { code.setSelectionRange(a + 1, a + 1); return; }
    else if (k === '"' || k === "'") {
      if (a !== b) { put(k + v.slice(a, b) + k); code.setSelectionRange(a + 1, b + 1); }
      else if (v[a - 1] === '\\') put(k); else put(k + k, a + 1);
    } else put(k);
    changed();
  };
  const bar = $('#keybar');
  bar.addEventListener('mousedown', e => e.preventDefault()); // ไม่ให้ textarea เสียโฟกัส
  bar.addEventListener('click', e => {
    const btn = e.target.closest('button'); if (!btn) return;
    const k = btn.dataset.k;
    if (k === 'done') { code.blur(); return; }
    if (k === 'run') { code.blur(); submit(); return; }
    code.focus({ preventScroll: true }); typeKey(k);
  });
  code.addEventListener('focus', () => setTimeout(() => fitKeyboard(true), 350));
  code.addEventListener('blur', () => setTimeout(fitKeyboard, 150));
  lines();
  const load = f => {
    if (!f) return;
    const r = new FileReader();
    r.onload = () => {
      $('#file').value = ''; // ให้เลือกไฟล์เดิมซ้ำได้ถ้ากดยกเลิก
      if (!confirmReplace(code.value, r.result, TEMPLATE, p.solution)) return;
      code.value = r.result; changed(); $('#fname').textContent = f.name;
    };
    r.readAsText(f);
  };
  $('#file').addEventListener('change', e => load(e.target.files[0]));
  const drop = $('#drop');
  drop.addEventListener('click', () => $('#file').click());
  ['dragenter', 'dragover'].forEach(ev => drop.addEventListener(ev, e => { e.preventDefault(); drop.classList.add('over'); }));
  ['dragleave', 'drop'].forEach(ev => drop.addEventListener(ev, e => { e.preventDefault(); drop.classList.remove('over'); }));
  drop.addEventListener('drop', e => load(e.dataTransfer.files[0]));
  $('#reset').addEventListener('click', () => {
    if (!confirmReplace(code.value, TEMPLATE, p.solution)) return;
    code.value = TEMPLATE; localStorage.removeItem('code:' + id); lines(); $('#fname').textContent = '';
  });
  if ($('#solLoad')) $('#solLoad').addEventListener('click', () => {
    setTab(false);
    if (!confirmReplace(code.value, p.solution, TEMPLATE)) return;
    code.value = p.solution + '\n';
    changed();
    $('#fname').textContent = '';
    code.scrollIntoView({ behavior: 'smooth', block: 'center' });
  });
  $('#submit').addEventListener('click', submit);
  $('#main').scrollTop = 0;
}

const NAMES = { AC: 'Accepted — ผ่านทุก test case', WA: 'Wrong Answer — ผลลัพธ์ไม่ตรง', RE: 'Runtime Error', TLE: 'Time Limit Exceeded', OLE: 'Output มากเกินไป', CE: 'Compile Error', RULE: 'ผลลัพธ์ถูก แต่ผิดเงื่อนไขโจทย์' };

async function submit() {
  const btn = $('#submit');
  btn.disabled = true; btn.textContent = 'กำลังตรวจ…';
  try {
    const src = $('#code').value;
    const r = await api('/api/submit', { method: 'POST', headers: { 'Content-Type': 'application/json' }, body: JSON.stringify({ problemId: current.id, code: src }) });
    progress[current.id] = { passed: r.passed, total: r.total, verdict: r.verdict };
    store.set('progress', progress); if (window.Acct) Acct.push();
    if (window.Game) Game.report(current, r.passed === r.total && r.total > 0);
    renderList();
    $('#result').innerHTML = renderResult(r, src);
    if (window.Acct && judgeOn) setTimeout(() => Acct.problemPanel($('#ppanel'), current.id), 600);
    $('#result').scrollIntoView({ behavior: 'smooth', block: 'nearest' });
  } catch (e) {
    $('#result').innerHTML = `<div class="card"><div class="verdict bad">${esc(e.message)}</div></div>`;
  } finally { btn.disabled = false; btn.textContent = 'ส่งตรวจ'; }
}

// เวลารันรวมจากทุก test case และ Big O ที่ประมาณจากโครงสร้างโค้ด
function perfHtml(r, src) {
  if (!r.tests.length) return '';
  const ms = r.tests.map(t => t.ms);
  let h = `<div class="perf"><div>⏱ เวลารัน: นานสุด <b>${Math.max(...ms)} ms</b> · รวม ${ms.reduce((a, b) => a + b, 0)} ms (${ms.length} test)</div>`;
  try {
    const o = BIGO.analyze(src);
    h += `<div>📈 Big O ของโค้ดคุณ (ประมาณ): <b>${esc(o.big)}</b></div><ul>${o.why.map(w => `<li>${esc(w)}</li>`).join('')}</ul><small>ประมาณจากลูปและ recursion ในโค้ด ไม่ได้วัดจากเวลารัน จึงอาจคลาดเคลื่อนได้ (n = ขนาดข้อมูลนำเข้า)</small>`;
  } catch (e) { h += '<div>📈 Big O: วิเคราะห์โค้ดรูปแบบนี้อัตโนมัติไม่ได้</div>'; }
  return h + '</div>';
}

const KEYS = [['tab', '⇥'], ['{'], ['}'], ['('], [')'], [';'], ['"'], ['='], ['<'], ['>'], ['+'], ['-'], ['*'], ['/'], ['%'], ['&'], ['|'], ['!'], ['['], [']'], ["'"], ['#'], [','], ['\\n'], ['//'], ['left', '◀'], ['right', '▶']];
function keybarHtml() {
  return `<div class="keybar" id="keybar"><div class="keys">${KEYS.map(([k, t]) => `<button type="button" data-k="${esc(k)}" aria-label="${esc(t || k)}">${esc(t || k)}</button>`).join('')}</div><div class="kact"><button type="button" data-k="run" class="krun">ส่งตรวจ</button><button type="button" data-k="done" aria-label="ปิดแป้นพิมพ์">✓</button></div></div>`;
}
// แป้นพิมพ์บนจอเปิดอยู่: ให้แถบปุ่มลอยเหนือแป้น และย่อช่องโค้ดให้พอดีจอ
function fitKeyboard(scroll) {
  const bar = $('#keybar'), code = $('#code'), vv = window.visualViewport;
  if (!bar || !code || !vv) return;
  const open = document.activeElement === code && matchMedia('(pointer:coarse)').matches && window.innerHeight - vv.height > 120;
  bar.classList.toggle('float', open);
  document.body.classList.toggle('kb', open); // เผื่อที่ด้านล่างให้เลื่อนช่องโค้ดขึ้นไปบนสุดได้
  const box = code.parentElement, head = document.querySelector('header').offsetHeight;
  box.style.setProperty('--eh', open ? Math.max(100, vv.height - bar.offsetHeight - head - 10) + 'px' : '');
  if (open) { bar.style.top = (vv.offsetTop + vv.height - bar.offsetHeight) + 'px'; if (scroll === true) box.scrollIntoView({ block: 'start' }); }
  else bar.style.top = '';
}
if (window.visualViewport) { visualViewport.addEventListener('resize', () => fitKeyboard(true)); visualViewport.addEventListener('scroll', () => fitKeyboard()); }

function renderResult(r, src) {
  const cls = r.verdict === 'AC' ? 'AC' : r.verdict === 'RULE' ? 'RULE' : 'bad';
  let h = `<div class="card"><div class="verdict ${cls}">${esc(NAMES[r.verdict] || r.verdict)}<span class="score">${r.passed}/${r.total}</span></div>`;
  h += perfHtml(r, src);
  if (r.static.length) h += `<div class="warnbox">${r.static.map(esc).join('<br>')}</div>`;
  if (r.compile && r.compile.log.trim()) h += `<div style="margin-top:10px"><b style="font-size:12px;color:var(--mute)">${r.compile.ok ? 'คำเตือนจากคอมไพเลอร์' : 'ข้อผิดพลาดจากคอมไพเลอร์'}</b><pre>${esc(r.compile.log)}</pre></div>`;
  if (r.tests.length) {
    h += '<div class="cases">' + r.tests.map(t => {
      const open = t.verdict !== 'AC' && !r._opened ? (r._opened = true, 'open') : '';
      return `<details class="case" ${open}><summary><span class="tag ${t.verdict}">${t.verdict}</span><span>Test ${t.n}${t.sample ? ' (ตัวอย่าง)' : ''}</span><span style="margin-left:auto;color:var(--mute);font-size:12px">${t.ms} ms</span></summary>
        <div class="cmp"><div><b>Input</b><pre>${esc(t.input)}${Object.entries(t.files || {}).map(([n, c]) => `\n--- ไฟล์ ${esc(n)} ---\n${esc(c)}`).join('')}</pre></div><div><b>Expected</b><pre>${esc(t.expected)}</pre></div><div><b>ผลของคุณ</b>${t.verdict === 'WA' && same(t.expected, t.actual) ? '<div class="warnbox">ข้อความถูกแล้ว ต่างแค่ช่องว่างท้ายบรรทัด หรือการขึ้นบรรทัดท้าย</div>' : ''}<pre>${esc(t.actual)}${t.signal ? '\n[' + esc(t.signal) + ']' : ''}${t.stderr ? '\n' + esc(t.stderr) : ''}</pre></div></div></details>`;
    }).join('') + '</div>';
  }
  return h + '</div>';
}

// เทียบ output ในเบราว์เซอร์ (เหมือน judge.js)
const normLines = t => t.replace(/\r\n?/g, '\n').split('\n').map(l => l.replace(/[ \t]+$/g, '')).join('\n').replace(/\n+$/g, '');
const toks = t => t.split(/\s+/).filter(Boolean);
function same(exp, act, mode) {
  if (mode === 'float') {
    const a = toks(exp), b = toks(act);
    return a.length === b.length && a.every((t, i) => {
      if (t === b[i]) return true;
      const x = Number(t), y = Number(b[i]);
      return Number.isFinite(x) && Number.isFinite(y) && Math.abs(x - y) <= 1e-5 * Math.max(1, Math.abs(x));
    });
  }
  if (mode === 'tokens') { const a = toks(exp), b = toks(act); return a.length === b.length && a.every((t, i) => t === b[i]); }
  // exact = แบบห้องสอบ: ช่องว่างท้ายบรรทัดและการขึ้นบรรทัดท้ายต้องตรง
  if (mode === 'exact') return exp.replace(/\r\n?/g, '\n') === act.replace(/\r\n?/g, '\n');
  return normLines(exp) === normLines(act);
}

(async () => {
  try {
    const [pj, aj, ap] = await Promise.all([fetch('problems-static.json').then(r => r.json()), fetch('algo.json').then(r => r.json()).catch(() => null), fetch('applied.json').then(r => r.json()).catch(() => [])]);
    problems = pj; if (aj) algo = aj; applied = ap;
  } catch (e) { $('#main').innerHTML = '<div class="empty">โหลดโจทย์ไม่สำเร็จ</div>'; return; }
  try { const h = await fetch(API + '/healthz', { cache: 'no-store' }); judgeOn = h.ok && (await h.json()).ok === true; } catch (e) { judgeOn = false; }
  if (window.Game) Game.init(problems, () => progress);
  route();
  if (window.Acct) Acct.init({ problems: () => problems, getProgress: () => progress, setProgress: p => { progress = p; store.set('progress', progress); }, refresh: () => { renderList(); route(); }, go });
})();

function pasteHtml(p) {
  return `<div class="hint">รันโปรแกรมของคุณบนเครื่องตัวเองด้วย input ของแต่ละ test แล้ววาง output ลงช่อง จากนั้นกด "ตรวจ output"
    ${p.require.length || p.forbid.length ? '<br><b>หมายเหตุ:</b> โหมดนี้ไม่ได้ตรวจชื่อฟังก์ชัน/ข้อห้ามใช้คำสั่ง (ต้องตรวจเองหรือใช้โหมดส่งโค้ด)' : ''}</div>
    <div class="cases">${p.all.map((t, i) => `<div class="pcase" data-i="${i}">
      <div class="phead"><span class="tag">Test ${i + 1}${t.sample ? ' (ตัวอย่าง)' : ''}</span><span class="pres"></span><button class="ghost cp" type="button">คัดลอก input</button></div>
      <div class="pgrid"><div><b>Input</b><pre>${esc(t.input.length > 4000 ? t.input.slice(0, 4000) + '\n… (ตัดแสดง — กดคัดลอกเพื่อได้ครบ)' : t.input)}</pre></div><div><b>output ของคุณ</b><textarea class="pout" spellcheck="false" placeholder="วาง output ที่นี่"></textarea></div></div>
      <div class="pexp" hidden><b>Expected</b><pre>${esc(t.output.length > 4000 ? t.output.slice(0, 4000) + '\n…' : t.output)}</pre></div></div>`).join('')}</div>
    <div class="row"><button class="go" id="checkOut">ตรวจ output</button><span class="fname" id="outSum"></span></div>`;
}

function bindPaste(p) {
  const saveKey = 'out:' + p.id;
  const saved = store.get(saveKey, []);
  $$('.pcase').forEach(el => {
    const i = Number(el.dataset.i), ta = el.querySelector('.pout');
    ta.value = saved[i] || '';
    ta.addEventListener('input', () => { const a = $$('.pout').map(x => x.value); store.set(saveKey, a); });
    el.querySelector('.cp').addEventListener('click', e => {
      navigator.clipboard && navigator.clipboard.writeText(p.all[i].input);
      e.target.textContent = 'คัดลอกแล้ว'; setTimeout(() => { e.target.textContent = 'คัดลอก input'; }, 1200);
    });
  });
  $('#checkOut').addEventListener('click', () => {
    let ok = 0;
    $$('.pcase').forEach(el => {
      const i = Number(el.dataset.i), t = p.all[i], v = el.querySelector('.pout').value;
      const pass = v.trim() !== '' && same(t.output, v, p.compare);
      if (pass) ok++;
      el.querySelector('.pres').innerHTML = `<span class="tag ${pass ? 'AC' : 'WA'}">${pass ? 'AC' : v.trim() === '' ? 'ยังไม่วาง' : 'WA'}</span>`;
      el.querySelector('.pexp').hidden = pass || v.trim() === '';
    });
    $('#outSum').textContent = `ผ่าน ${ok} / ${p.all.length}`;
    progress[p.id] = { passed: ok, total: p.all.length, verdict: ok === p.all.length ? 'AC' : 'WA' };
    store.set('progress', progress); if (window.Acct) Acct.push(); renderList();
    if (window.Game) Game.report(p, ok === p.all.length && ok > 0);
  });
}
