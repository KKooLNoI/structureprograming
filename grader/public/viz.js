/* viz.js — หน้าจอ "ดูโค้ดทำงานทีละขั้น" (ใช้ตัวจำลอง cvm.js) */
(function () {
  'use strict';
  const $ = (r, s) => r.querySelector(s);
  const esc = s => String(s).replace(/[&<>"]/g, c => ({ '&': '&amp;', '<': '&lt;', '>': '&gt;', '"': '&quot;' }[c]));
  const KW = /\b(int|char|double|float|long|short|unsigned|void|const|struct|typedef|if|else|for|while|do|switch|case|default|break|continue|return|sizeof)\b/g;
  function hl(line) {
    // แยก comment / string / char ก่อน แล้วค่อยไฮไลต์ที่เหลือ
    const parts = []; const re = /(\/\/.*$)|("(?:\\.|[^"\\])*")|('(?:\\.|[^'\\])*')/g; let last = 0, m;
    while ((m = re.exec(line))) { parts.push([0, line.slice(last, m.index)]); parts.push([m[1] ? 'c' : 's', m[0]]); last = re.lastIndex; }
    parts.push([0, line.slice(last)]);
    return parts.map(([t, s]) => t ? `<i class="${t === 'c' ? 'hc' : 'hs'}">${esc(s)}</i>`
      : esc(s).replace(/^(\s*#.*)$/, '<i class="hp">$1</i>').replace(KW, '<i class="hk">$1</i>').replace(/\b(\d+\.?\d*)\b/g, '<i class="hn">$1</i>')).join('');
  }
  const fmtNum = v => (v === undefined ? '?' : typeof v !== 'number' ? String(v) : Number.isInteger(v) ? String(v) : String(+v.toFixed(6)));
  const chr = c => (c >= 32 && c < 127 ? "'" + String.fromCharCode(c) + "'" : c === 10 ? "'\\n'" : c === 0 ? "'\\0'" : '#' + c);

  function cellHtml(v, ek) {
    if (v === undefined) return '<span class="q">?</span>';
    if (ek === 'char' && typeof v === 'number') return esc(chr(v));
    if (typeof v === 'string') return esc(v);
    if (v && typeof v === 'object' && v.t === 'struct') return structHtml(v);
    return esc(fmtNum(v));
  }
  function structHtml(v) {
    return `<div class="st"><b>${esc(v.s || '')}</b>` + v.fields.map(f => `<div class="sf"><span class="fn">${esc(f.n)}</span>${varBody(f, null, null)}</div>`).join('') + '</div>';
  }
  function arrHtml(vals, ek, prevVals, ptrAt, depth) {
    if (vals.length && Array.isArray(vals[0])) {
      return '<div class="grid2d">' + vals.map((row, r) => `<div class="g2r"><span class="ri">${r}</span>${arrHtml(row, ek, prevVals && prevVals[r], ptrAt && ptrAt[r], depth + 1)}</div>`).join('') + '</div>';
    }
    return '<div class="cells">' + vals.map((x, i) => {
      const isStr = ek === 'char'; const pv = prevVals ? prevVals[i] : undefined;
      const changed = prevVals && JSON.stringify(pv) !== JSON.stringify(x);
      const mk = ptrAt && ptrAt[i] ? `<span class="pm">▲${esc(ptrAt[i].join(','))}</span>` : '';
      return `<div class="cell${changed ? ' chg' : ''}${isStr && x === 0 ? ' nul' : ''}"><span class="ix">${i}</span><span class="vv">${x === '…' ? '…' : cellHtml(x, ek)}</span>${mk}</div>`;
    }).join('') + '</div>';
  }
  function varBody(v, prev, ptrAt) {
    if (v.t === 'arr') return arrHtml(v.v, v.ek, prev && prev.t === 'arr' ? prev.v : null, ptrAt, 0);
    if (v.t === 'struct') return structHtml(v);
    if (v.t === 'ptr') return `<span class="pv">${esc(v.v)}</span>`;
    return `<span class="val">${v.t === 'char' && v.v !== undefined ? esc(chr(v.v)) + ' <small>' + v.v + '</small>' : cellHtml(v.v)}</span>`;
  }

  function mount(root, opt) {
    opt = opt || {};
    root.classList.add('viz');
    root.innerHTML = `
      <div class="vz-top">
        <div class="vz-ctl">
          <button data-a="first" title="กลับไปจุดเริ่มต้น (Home)">⏮</button><button data-a="prev" title="ย้อนกลับ 1 ขั้น (←)">◀</button>
          <button data-a="play" class="pl" title="เล่น/หยุด (Space)">▶ เล่น</button>
          <button data-a="next" title="ไปข้างหน้า 1 ขั้น (→)">▶|</button><button data-a="last" title="ไปจุดสุดท้าย (End)">⏭</button>
          <label class="spd">ความเร็ว <input type="range" min="1" max="8" value="4" data-a="speed"></label>
          <span class="cnt"></span>
        </div>
        <input type="range" class="scrub" min="0" max="0" value="0">
      </div>
      <div class="vz-body">
        <div class="vz-left">
          <div class="vz-codewrap"><div class="vz-code"></div><textarea class="vz-edit" spellcheck="false" hidden></textarea></div>
          <div class="vz-note"></div>
          <div class="vz-io"><div><b>Input (stdin)</b><textarea class="vz-in" spellcheck="false" rows="3" placeholder="ใส่ข้อมูลที่โปรแกรมจะ scanf ที่นี่ เช่น 5 10"></textarea></div>
            <div><b>Output</b><pre class="vz-out"></pre></div></div>
        </div>
        <div class="vz-right"><div class="vz-mem"></div></div>
      </div>
      <div class="vz-bar"><button class="ghost" data-a="edit">✏️ แก้โค้ด</button><span class="vz-warn"></span></div>`;
    const el = {
      code: $(root, '.vz-code'), edit: $(root, '.vz-edit'), note: $(root, '.vz-note'), mem: $(root, '.vz-mem'), out: $(root, '.vz-out'), inp: $(root, '.vz-in'),
      cnt: $(root, '.cnt'), scrub: $(root, '.scrub'), play: $(root, '.pl'), warn: $(root, '.vz-warn'), editBtn: $(root, '[data-a=edit]'),
    };
    let src = opt.code || '', T = null, i = 0, timer = null, editing = false;
    el.inp.value = opt.input || '';
    const speed = () => { const v = +$(root, '[data-a=speed]').value; return [0, 1400, 900, 600, 380, 220, 120, 60, 25][v]; };

    function build() {
      stop(); i = 0;
      try {
        const vm = new window.CVM.VM(src, el.inp.value.replace(/\r/g, ''));
        T = vm.trace(opt.maxSteps || 4000);
        el.warn.textContent = T.truncated ? `⚠ แสดง ${T.steps.length} ขั้นแรก (โปรแกรมยังทำงานต่อ)` : '';
      } catch (e) {
        if (!(e instanceof window.CVM.CError)) throw e;
        T = { steps: [{ line: e.line || 0, ev: 'error', note: '⚠ ' + e.message, frames: [], globals: [], out: '', changed: [] }], error: e.message };
        el.warn.textContent = '';
      }
      el.scrub.max = String(T.steps.length - 1); el.scrub.value = '0';
      if (!editing) renderCode();
      render();
      if (window.Game && !opt.noGame) window.Game.onViz();
    }
    function renderCode() {
      el.code.innerHTML = src.replace(/\r/g, '').split('\n').map((l, k) => `<div class="ln" data-l="${k + 1}"><span class="no">${k + 1}</span><span class="tx">${hl(l) || ' '}</span></div>`).join('');
    }
    function render() {
      const s = T.steps[i], p = i > 0 ? T.steps[i - 1] : null;
      el.cnt.textContent = `ขั้น ${i + 1} / ${T.steps.length}`; el.scrub.value = String(i);
      el.code.querySelectorAll('.cur,.prv,.err').forEach(x => x.classList.remove('cur', 'prv', 'err'));
      if (p && p.line && p.line !== s.line) { const x = el.code.querySelector(`.ln[data-l="${p.line}"]`); if (x) x.classList.add('prv'); }
      const L = s.line && el.code.querySelector(`.ln[data-l="${s.line}"]`);
      if (L) { L.classList.add(s.ev === 'error' ? 'err' : 'cur'); const box = el.code.parentElement; const top = L.offsetTop, h = L.offsetHeight; if (top < box.scrollTop + 20 || top + h > box.scrollTop + box.clientHeight - 20) box.scrollTop = Math.max(0, top - box.clientHeight / 2); }
      el.note.className = 'vz-note' + (s.ev === 'error' ? ' bad' : s.ev === 'cond' ? (s.res === false ? ' no' : ' yes') : '');
      el.note.textContent = s.note || (s.ev === 'line' ? 'กำลังจะรันบรรทัดที่ไฮไลต์' : '');
      const o = s.out || ''; el.out.textContent = o; el.out.parentElement.scrollTop = 1e9;
      el.out.classList.toggle('empty', !o);
      // หน่วยความจำ
      const prevFrames = p ? p.frames : [], changed = new Set(s.changed || []);
      const ptrAt = collectPtr(s);
      const frameHtml = (f, fi, isTop) => {
        const pf = prevFrames[fi] && prevFrames[fi].fn === f.fn ? prevFrames[fi] : null;
        return `<div class="frame${isTop ? ' top' : ''}"><div class="fh">${isTop ? '▶ ' : ''}${esc(f.fn)}()</div>` +
          (f.vars.length ? f.vars.map(v => {
            const pv = pf ? pf.vars.find(x => x.n === v.n) : null, isNew = !pv && p;
            const ch = changed.has(fi + ':' + v.n);
            return `<div class="var${ch ? ' chg' : ''}${isNew ? ' new' : ''}"><div class="vn">${esc(v.n)}<small>${v.t === 'arr' ? (v.ek + (v.dims ? v.dims.map(d => '[' + d + ']').join('') : '')) : v.t === 'ptr' ? 'pointer' : v.t === 'struct' ? 'struct' : v.t}</small></div><div class="vb">${varBody(v, pv, ptrAt[fi + ':' + v.n])}</div></div>`;
          }).join('') : '<div class="none">ยังไม่มีตัวแปร</div>') + '</div>';
      };
      let h = '';
      for (let k = s.frames.length - 1; k >= 0; k--) { if (s.frames[k].fn === '(global)') continue; h += frameHtml(s.frames[k], k, k === s.frames.length - 1); }
      if (s.globals && s.globals.length) h += `<div class="frame glob"><div class="fh">ตัวแปรโกลบอล</div>` + s.globals.map(v => `<div class="var${changed.has('g:' + v.n) ? ' chg' : ''}"><div class="vn">${esc(v.n)}</div><div class="vb">${varBody(v, null, null)}</div></div>`).join('') + '</div>';
      el.mem.innerHTML = h || '<div class="none">—</div>';
    }
    function collectPtr(s) {
      // หาว่าพอยน์เตอร์ตัวไหนชี้ช่องไหนของอาร์เรย์ (เพื่อวาง ▲ ใต้ช่องนั้น)
      const map = {}; const fr = s.frames;
      const look = (name) => { for (let k = fr.length - 1; k >= 0; k--) if (fr[k].vars.some(v => v.n === name && v.t === 'arr')) return k + ':' + name; return null; };
      fr.forEach(f => f.vars.forEach(v => {
        if (v.t !== 'ptr') return; const m = /^→ ([A-Za-z_]\w*)\[(-?\d+)\]$/.exec(v.v); if (!m) return;
        const key = look(m[1]); if (!key) return; (map[key] = map[key] || {}); (map[key][+m[2]] = map[key][+m[2]] || []).push(v.n);
      }));
      return map;
    }
    function go(n) { i = Math.max(0, Math.min(T.steps.length - 1, n)); render(); }
    function stop() { if (timer) { clearInterval(timer); timer = null; } el.play.textContent = '▶ เล่น'; }
    function start() {
      if (i >= T.steps.length - 1) i = 0;
      el.play.textContent = '⏸ หยุด';
      timer = setInterval(() => { if (i >= T.steps.length - 1) { stop(); return; } go(i + 1); }, speed());
    }
    root.addEventListener('click', e => {
      const b = e.target.closest('[data-a]'); if (!b || b.tagName === 'INPUT') return;
      const a = b.dataset.a;
      if (a === 'first') { stop(); go(0); } else if (a === 'prev') { stop(); go(i - 1); } else if (a === 'next') { stop(); go(i + 1); }
      else if (a === 'last') { stop(); go(T.steps.length - 1); } else if (a === 'play') { timer ? stop() : start(); }
      else if (a === 'edit') toggleEdit();
    });
    $(root, '[data-a=speed]').addEventListener('input', () => { if (timer) { stop(); start(); } });
    el.scrub.addEventListener('input', () => { stop(); go(+el.scrub.value); });
    el.inp.addEventListener('change', build);
    function toggleEdit() {
      stop();
      if (!editing) { editing = true; el.edit.value = src; el.edit.hidden = false; el.code.hidden = true; el.editBtn.textContent = '▶ รันตามโค้ดนี้'; el.edit.focus(); }
      else { editing = false; src = el.edit.value; el.edit.hidden = true; el.code.hidden = false; el.editBtn.textContent = '✏️ แก้โค้ด'; renderCode(); build(); if (opt.onCode) opt.onCode(src); }
    }
    root.tabIndex = 0;
    root.addEventListener('keydown', e => {
      if (editing || /^(TEXTAREA|INPUT)$/.test(e.target.tagName) && e.target.type !== 'range') return;
      if (e.key === 'ArrowRight') { e.preventDefault(); stop(); go(i + 1); } else if (e.key === 'ArrowLeft') { e.preventDefault(); stop(); go(i - 1); }
      else if (e.key === ' ') { e.preventDefault(); timer ? stop() : start(); } else if (e.key === 'Home') { stop(); go(0); } else if (e.key === 'End') { stop(); go(T.steps.length - 1); }
    });
    if (opt.startEditing) toggleEdit(); else build();
    return { setCode(c, inp) { src = c; if (inp !== undefined) el.inp.value = inp; if (editing) { el.edit.value = c; } else build(); }, destroy: stop, rebuild: build };
  }

  // ---------------- ตัวอย่างโค้ดสำหรับหน้า Visualizer
  const EXAMPLES = [
    { t: '🔁 ลูป for — รวมเลข 1 ถึง n', in: '5', c: `#include <stdio.h>

int main(void) {
    int n, sum = 0;
    scanf("%d", &n);
    for (int i = 1; i <= n; i++) {
        sum += i;
    }
    printf("sum = %d\\n", sum);
    return 0;
}
` },
    { t: '🔀 if / else if — ตัดเกรด', in: '72', c: `#include <stdio.h>

int main(void) {
    int score;
    scanf("%d", &score);
    char grade;
    if (score >= 80) {
        grade = 'A';
    } else if (score >= 70) {
        grade = 'B';
    } else if (score >= 60) {
        grade = 'C';
    } else {
        grade = 'F';
    }
    printf("grade = %c\\n", grade);
    return 0;
}
` },
    { t: '📦 อาร์เรย์ — หาค่ามากสุด', in: '', c: `#include <stdio.h>

int main(void) {
    int a[6] = {4, 9, 2, 7, 5, 8};
    int max = a[0];
    for (int i = 1; i < 6; i++) {
        if (a[i] > max) {
            max = a[i];
        }
    }
    printf("max = %d\\n", max);
    return 0;
}
` },
    { t: '🫧 Bubble sort — เรียงลำดับ', in: '', c: `#include <stdio.h>

int main(void) {
    int a[5] = {5, 1, 4, 2, 3};
    int n = 5;
    for (int i = 0; i < n - 1; i++) {
        for (int j = 0; j < n - 1 - i; j++) {
            if (a[j] > a[j + 1]) {
                int t = a[j];
                a[j] = a[j + 1];
                a[j + 1] = t;
            }
        }
    }
    for (int i = 0; i < n; i++) printf("%d ", a[i]);
    printf("\\n");
    return 0;
}
` },
    { t: '🧩 ฟังก์ชัน — call stack', in: '4', c: `#include <stdio.h>

int square(int x) {
    return x * x;
}

int sumSquares(int n) {
    int s = 0;
    for (int i = 1; i <= n; i++) {
        s += square(i);
    }
    return s;
}

int main(void) {
    int n;
    scanf("%d", &n);
    printf("%d\\n", sumSquares(n));
    return 0;
}
` },
    { t: '🌀 Recursion — factorial', in: '4', c: `#include <stdio.h>

int fact(int n) {
    if (n <= 1) return 1;
    return n * fact(n - 1);
}

int main(void) {
    int n;
    scanf("%d", &n);
    printf("%d! = %d\\n", n, fact(n));
    return 0;
}
` },
    { t: '👉 Pointer — สลับค่า swap', in: '', c: `#include <stdio.h>

void swap(int *a, int *b) {
    int t = *a;
    *a = *b;
    *b = t;
}

int main(void) {
    int x = 3, y = 8;
    swap(&x, &y);
    printf("%d %d\\n", x, y);
    return 0;
}
` },
    { t: '🔤 สตริง — กลับคำ', in: '', c: `#include <stdio.h>
#include <string.h>

int main(void) {
    char s[] = "HELLO";
    int n = strlen(s);
    for (int i = 0; i < n / 2; i++) {
        char t = s[i];
        s[i] = s[n - 1 - i];
        s[n - 1 - i] = t;
    }
    printf("%s\\n", s);
    return 0;
}
` },
    { t: '🔲 อาร์เรย์ 2 มิติ — ผลรวมแต่ละแถว', in: '', c: `#include <stdio.h>

int main(void) {
    int m[3][3] = {{1, 2, 3}, {4, 5, 6}, {7, 8, 9}};
    int rowSum[3];
    for (int i = 0; i < 3; i++) {
        rowSum[i] = 0;
        for (int j = 0; j < 3; j++) {
            rowSum[i] += m[i][j];
        }
    }
    printf("%d %d %d\\n", rowSum[0], rowSum[1], rowSum[2]);
    return 0;
}
` },
    { t: '🗂️ struct — ข้อมูลนักเรียน', in: '', c: `#include <stdio.h>

struct Student {
    char name[20];
    int score;
};

int main(void) {
    struct Student s = {"Ann", 70};
    s.score += 15;
    printf("%s %d\\n", s.name, s.score);
    return 0;
}
` },
    { t: '🎯 function pointer — เลือกฟังก์ชันตอนรัน', in: '', c: `#include <stdio.h>

int add(int a, int b) { return a + b; }
int mul(int a, int b) { return a * b; }

int apply(int (*f)(int, int), int x, int y) {
    return f(x, y);
}

int main(void) {
    int (*op)(int, int) = add;
    printf("%d\\n", op(3, 4));
    op = mul;
    printf("%d\\n", op(3, 4));
    printf("%d\\n", apply(add, 10, 20));
    return 0;
}
` },
  ];

  window.VIZ = { mount, EXAMPLES, hl };
})();
