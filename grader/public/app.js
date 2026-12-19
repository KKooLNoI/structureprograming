'use strict';
const $ = s => document.querySelector(s);
const esc = s => String(s).replace(/[&<>"]/g, c => ({ '&': '&amp;', '<': '&lt;', '>': '&gt;', '"': '&quot;' }[c]));
const store = {
  get: (k, d) => { try { return JSON.parse(localStorage.getItem(k)) ?? d; } catch (e) { return d; } },
  set: (k, v) => localStorage.setItem(k, JSON.stringify(v)),
};
let problems = [], current = null, judgeOn = false, progress = store.get('progress', {});
const closedWeeks = new Set(store.get('closed', []));

const TEMPLATE = '#include <stdio.h>\n\nint main(void) {\n    \n    return 0;\n}\n';

const API = (window.API_BASE || '').replace(/\/$/, '');
async function api(path, opt) {
  const r = await fetch(API + path, opt);
  const j = await r.json();
  if (!r.ok) throw new Error(j.error || r.statusText);
  return j;
}

function renderList() {
  const q = $('#q').value.trim().toLowerCase();
  const weeks = {};
  for (const p of problems) {
    const text = `week ${p.week} w${p.week} ${p.no} ${p.title}`.toLowerCase();
    if (q && !text.includes(q)) continue;
    (weeks[p.week] = weeks[p.week] || []).push(p);
  }
  $('#list').innerHTML = Object.keys(weeks).map(Number).sort((a, b) => a - b).map(w => {
    const items = weeks[w];
    const done = items.filter(p => progress[p.id] && progress[p.id].passed === progress[p.id].total).length;
    const closed = !q && closedWeeks.has(w);
    return `<div class="wk ${closed ? 'closed' : ''}" data-w="${w}"><button>Week ${w}<span class="n">${done}/${items.length}</span></button><div class="items">` +
      items.map(p => {
        const pr = progress[p.id];
        const st = pr ? (pr.passed === pr.total ? 'ac' : 'part') : '';
        return `<div class="item ${current && current.id === p.id ? 'sel' : ''}" data-id="${p.id}"><span class="dot ${st}"></span><span class="no">${esc(p.no)}</span><span class="t">${esc(p.title)}</span></div>`;
      }).join('') + '</div></div>';
  }).join('') || '<div class="empty">ไม่พบโจทย์</div>';
  const total = problems.length, ac = problems.filter(p => progress[p.id] && progress[p.id].passed === progress[p.id].total).length;
  $('#stat').textContent = `ผ่านแล้ว ${ac} / ${total} ข้อ`;
}

$('#list').addEventListener('click', e => {
  const it = e.target.closest('.item');
  if (it) return openProblem(it.dataset.id);
  const b = e.target.closest('.wk > button');
  if (b) {
    const w = Number(b.parentElement.dataset.w);
    closedWeeks.has(w) ? closedWeeks.delete(w) : closedWeeks.add(w);
    store.set('closed', [...closedWeeks]);
    renderList();
  }
});
$('#q').addEventListener('input', renderList);

async function openProblem(id) {
  const full = problems.find(x => x.id === id);
  if (!full) return;
  const p = Object.assign({}, full, { require: full.require || [], forbid: full.forbid || [], timeout: full.timeout || 2,
    samples: full.tests.filter(t => t.sample).map(t => ({ input: t.input, output: t.output })), tests: full.tests.length });
  current = p; current.all = full.tests;
  location.hash = id;
  renderList();
  const saved = localStorage.getItem('code:' + id);
  $('#main').innerHTML = `
    <div class="card">
      <h2>${esc(p.title)}</h2>
      <div class="meta">Week ${p.week} · ข้อ ${esc(p.no)} · ${p.tests} test case · time limit ${p.timeout}s
        ${p.require.map(f => `<span class="pill rule">ต้องมีฟังก์ชัน ${esc(f)}()</span>`).join('')}
        ${p.forbid.map(f => `<span class="pill rule">ห้ามใช้ ${esc(f)}</span>`).join('')}</div>
      <div class="stmt">${esc(p.statement)}</div>
      ${p.samples.map((s, i) => `<div class="samples"><div><b>ตัวอย่าง Input ${i + 1}</b><pre>${esc(s.input)}</pre></div><div><b>Output</b><pre>${esc(s.output)}</pre></div></div>`).join('')}
    </div>
    <div class="tabs">${judgeOn ? '<button id="tabCode" class="tab on">ส่งโค้ดให้ตรวจ</button>' : ''}<button id="tabOut" class="tab ${judgeOn ? '' : 'on'}">วาง output เทียบ</button></div>
    <div class="card" id="paneOut" ${judgeOn ? 'hidden' : ''}>${pasteHtml(current)}</div>
    <div class="card" id="paneCode" ${judgeOn ? '' : 'hidden'}>
      <div class="drop" id="drop">ลากไฟล์ <b>.c</b> มาวางที่นี่ หรือคลิกเพื่อเลือกไฟล์</div>
      <input type="file" id="file" accept=".c,text/plain" hidden>
      <div class="editor"><pre class="gutter" id="gutter">1</pre><textarea id="code" spellcheck="false" wrap="off" placeholder="เขียนหรือวางโค้ด C ที่นี่ แล้วกด ส่งตรวจ (Ctrl+Enter)"></textarea></div>
      <div class="row"><button class="go" id="submit">ส่งตรวจ</button><button class="ghost" id="reset">ล้างโค้ด</button><span class="fname" id="fname"></span></div>
    </div>
    <div id="result"></div>`;
  const code = $('#code');
  const setTab = out => { $('#paneOut').hidden = !out; $('#paneCode').hidden = out; $('#result').innerHTML = ''; $('#tabOut').classList.toggle('on', out); if ($('#tabCode')) $('#tabCode').classList.toggle('on', !out); };
  $('#tabOut').addEventListener('click', () => setTab(true));
  if ($('#tabCode')) $('#tabCode').addEventListener('click', () => setTab(false));
  bindPaste(current);
  code.value = saved != null ? saved : TEMPLATE;
  code.addEventListener('input', () => localStorage.setItem('code:' + id, code.value));
  const gutter = $('#gutter');
  const lines = () => { const n = code.value.split('\n').length; gutter.textContent = Array.from({ length: n }, (_, i) => i + 1).join('\n'); };
  const changed = () => { localStorage.setItem('code:' + id, code.value); lines(); };
  code.addEventListener('input', changed);
  code.addEventListener('scroll', () => { gutter.scrollTop = code.scrollTop; });
  const PAIRS = { '(': ')', '[': ']', '{': '}', '"': '"', "'": "'" };
  code.addEventListener('keydown', e => {
    const a = code.selectionStart, b = code.selectionEnd, v = code.value;
    if (e.key === 'Tab') { e.preventDefault(); code.setRangeText('    ', a, b, 'end'); changed(); }
    else if ((e.ctrlKey || e.metaKey) && e.key === 'Enter') { e.preventDefault(); submit(); }
    else if (e.key === 'Enter' && !e.ctrlKey && !e.metaKey) {
      e.preventDefault();
      const ls = v.lastIndexOf('\n', a - 1) + 1;
      const indent = /^[ \t]*/.exec(v.slice(ls, a))[0];
      const open = v[a - 1] === '{', close = v[b] === '}';
      let ins = '\n' + indent + (open ? '    ' : '');
      if (open && close) { const pos = a + ins.length; code.setRangeText(ins + '\n' + indent, a, b, 'end'); code.setSelectionRange(pos, pos); }
      else code.setRangeText(ins, a, b, 'end');
      changed();
    } else if (PAIRS[e.key] && a === b && !(e.key === '"' || e.key === "'") ) {
      e.preventDefault(); code.setRangeText(e.key + PAIRS[e.key], a, b, 'end'); code.setSelectionRange(a + 1, a + 1); changed();
    } else if ((e.key === ')' || e.key === ']' || e.key === '}') && a === b && v[a] === e.key) {
      e.preventDefault(); code.setSelectionRange(a + 1, a + 1);
    }
  });
  lines();
  const load = f => {
    if (!f) return;
    const r = new FileReader();
    r.onload = () => { code.value = r.result; changed(); $('#fname').textContent = f.name; };
    r.readAsText(f);
  };
  $('#file').addEventListener('change', e => load(e.target.files[0]));
  const drop = $('#drop');
  drop.addEventListener('click', () => $('#file').click());
  ['dragenter', 'dragover'].forEach(ev => drop.addEventListener(ev, e => { e.preventDefault(); drop.classList.add('over'); }));
  ['dragleave', 'drop'].forEach(ev => drop.addEventListener(ev, e => { e.preventDefault(); drop.classList.remove('over'); }));
  drop.addEventListener('drop', e => load(e.dataTransfer.files[0]));
  $('#reset').addEventListener('click', () => { code.value = TEMPLATE; changed(); $('#fname').textContent = ''; });
  $('#submit').addEventListener('click', submit);
  $('#main').scrollTop = 0;
}

const NAMES = { AC: 'Accepted — ผ่านทุก test case', WA: 'Wrong Answer — ผลลัพธ์ไม่ตรง', RE: 'Runtime Error', TLE: 'Time Limit Exceeded', OLE: 'Output มากเกินไป', CE: 'Compile Error', RULE: 'ผลลัพธ์ถูก แต่ผิดเงื่อนไขโจทย์' };

async function submit() {
  const btn = $('#submit');
  btn.disabled = true; btn.textContent = 'กำลังตรวจ…';
  try {
    const r = await api('/api/submit', { method: 'POST', headers: { 'Content-Type': 'application/json' }, body: JSON.stringify({ problemId: current.id, code: $('#code').value }) });
    progress[current.id] = { passed: r.passed, total: r.total, verdict: r.verdict };
    store.set('progress', progress);
    renderList();
    $('#result').innerHTML = renderResult(r);
    $('#result').scrollIntoView({ behavior: 'smooth', block: 'nearest' });
  } catch (e) {
    $('#result').innerHTML = `<div class="card"><div class="verdict bad">${esc(e.message)}</div></div>`;
  } finally { btn.disabled = false; btn.textContent = 'ส่งตรวจ'; }
}

function renderResult(r) {
  const cls = r.verdict === 'AC' ? 'AC' : r.verdict === 'RULE' ? 'RULE' : 'bad';
  let h = `<div class="card"><div class="verdict ${cls}">${esc(NAMES[r.verdict] || r.verdict)}<span class="score">${r.passed}/${r.total}</span></div>`;
  if (r.static.length) h += `<div class="warnbox">${r.static.map(esc).join('<br>')}</div>`;
  if (r.compile && r.compile.log.trim()) h += `<div style="margin-top:10px"><b style="font-size:12px;color:var(--mute)">${r.compile.ok ? 'คำเตือนจากคอมไพเลอร์' : 'ข้อผิดพลาดจากคอมไพเลอร์'}</b><pre>${esc(r.compile.log)}</pre></div>`;
  if (r.tests.length) {
    h += '<div class="cases">' + r.tests.map(t => {
      const open = t.verdict !== 'AC' && !r._opened ? (r._opened = true, 'open') : '';
      return `<details class="case" ${open}><summary><span class="tag ${t.verdict}">${t.verdict}</span><span>Test ${t.n}${t.sample ? ' (ตัวอย่าง)' : ''}</span><span style="margin-left:auto;color:var(--mute);font-size:12px">${t.ms} ms</span></summary>
        <div class="cmp"><div><b>Input</b><pre>${esc(t.input)}</pre></div><div><b>Expected</b><pre>${esc(t.expected)}</pre></div><div><b>ผลของคุณ</b><pre>${esc(t.actual)}${t.signal ? '\n[' + esc(t.signal) + ']' : ''}${t.stderr ? '\n' + esc(t.stderr) : ''}</pre></div></div></details>`;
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
  return normLines(exp) === normLines(act);
}

(async () => {
  problems = await (await fetch('problems-static.json')).json();
  try { const h = await fetch(API + '/healthz', { cache: 'no-store' }); judgeOn = h.ok && (await h.json()).ok === true; } catch (e) { judgeOn = false; }
  renderList();
  if (location.hash.length > 1) openProblem(location.hash.slice(1)).catch(() => {});
})();

function pasteHtml(p) {
  return `<div class="hint">รันโปรแกรมของคุณบนเครื่องตัวเองด้วย input ของแต่ละ test แล้ววาง output ลงช่อง จากนั้นกด "ตรวจ output"
    ${p.require.length || p.forbid.length ? '<br><b>หมายเหตุ:</b> โหมดนี้ไม่ได้ตรวจชื่อฟังก์ชัน/ข้อห้ามใช้คำสั่ง (ต้องตรวจเองหรือใช้โหมดส่งโค้ด)' : ''}</div>
    <div class="cases">${p.all.map((t, i) => `<div class="pcase" data-i="${i}">
      <div class="phead"><span class="tag">Test ${i + 1}${t.sample ? ' (ตัวอย่าง)' : ''}</span><span class="pres"></span><button class="ghost cp" type="button">คัดลอก input</button></div>
      <div class="pgrid"><div><b>Input</b><pre>${esc(t.input)}</pre></div><div><b>output ของคุณ</b><textarea class="pout" spellcheck="false" placeholder="วาง output ที่นี่"></textarea></div></div>
      <div class="pexp" hidden><b>Expected</b><pre>${esc(t.output)}</pre></div></div>`).join('')}</div>
    <div class="row"><button class="go" id="checkOut">ตรวจ output</button><span class="fname" id="outSum"></span></div>`;
}

function bindPaste(p) {
  const saveKey = 'out:' + p.id;
  const saved = store.get(saveKey, []);
  document.querySelectorAll('.pcase').forEach(el => {
    const i = Number(el.dataset.i), ta = el.querySelector('.pout');
    ta.value = saved[i] || '';
    ta.addEventListener('input', () => { const a = [...document.querySelectorAll('.pout')].map(x => x.value); store.set(saveKey, a); });
    el.querySelector('.cp').addEventListener('click', e => {
      navigator.clipboard && navigator.clipboard.writeText(p.all[i].input);
      e.target.textContent = 'คัดลอกแล้ว'; setTimeout(() => { e.target.textContent = 'คัดลอก input'; }, 1200);
    });
  });
  $('#checkOut').addEventListener('click', () => {
    let ok = 0;
    document.querySelectorAll('.pcase').forEach(el => {
      const i = Number(el.dataset.i), t = p.all[i], v = el.querySelector('.pout').value;
      const pass = v.trim() !== '' && same(t.output, v, p.compare);
      if (pass) ok++;
      el.querySelector('.pres').innerHTML = `<span class="tag ${pass ? 'AC' : 'WA'}">${pass ? 'AC' : v.trim() === '' ? 'ยังไม่วาง' : 'WA'}</span>`;
      el.querySelector('.pexp').hidden = pass || v.trim() === '';
    });
    $('#outSum').textContent = `ผ่าน ${ok} / ${p.all.length}`;
    progress[p.id] = { passed: ok, total: p.all.length, verdict: ok === p.all.length ? 'AC' : 'WA' };
    store.set('progress', progress); renderList();
  });
}
