'use strict';
const $ = s => document.querySelector(s);
const esc = s => String(s).replace(/[&<>"]/g, c => ({ '&': '&amp;', '<': '&lt;', '>': '&gt;', '"': '&quot;' }[c]));
const store = {
  get: (k, d) => { try { return JSON.parse(localStorage.getItem(k)) ?? d; } catch (e) { return d; } },
  set: (k, v) => localStorage.setItem(k, JSON.stringify(v)),
};
let problems = [], current = null, progress = store.get('progress', {});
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
  const p = await api('/api/problems/' + id);
  current = p;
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
    <div class="card">
      <div class="drop" id="drop">ลากไฟล์ <b>.c</b> มาวางที่นี่ หรือคลิกเพื่อเลือกไฟล์</div>
      <input type="file" id="file" accept=".c,text/plain" hidden>
      <div class="editor"><pre class="gutter" id="gutter">1</pre><textarea id="code" spellcheck="false" wrap="off" placeholder="เขียนหรือวางโค้ด C ที่นี่ แล้วกด ส่งตรวจ (Ctrl+Enter)"></textarea></div>
      <div class="row"><button class="go" id="submit">ส่งตรวจ</button><button class="ghost" id="reset">ล้างโค้ด</button><span class="fname" id="fname"></span></div>
    </div>
    <div id="result"></div>`;
  const code = $('#code');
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

(async () => {
  problems = await api('/api/problems');
  renderList();
  if (location.hash.length > 1) openProblem(location.hash.slice(1)).catch(() => {});
})();
