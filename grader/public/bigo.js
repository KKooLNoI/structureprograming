/* bigo.js — ประมาณ Big O ด้านเวลาจากโครงสร้างโค้ด (ลูป, recursion, ฟังก์ชันไลบรารี)
 * เป็นการประมาณ ไม่ใช่การพิสูจน์: n หมายถึงขนาดข้อมูลนำเข้า และลูปที่วนจำนวนครั้งคงที่นับเป็น O(1) */
(function (root) {
  'use strict';
  const CVM = typeof module !== 'undefined' && module.exports ? require('./cvm.js') : root.CVM;

  const ONE = { e: 0, p: 0, l: 0, why: [] };
  const cmp = (a, b) => a.e - b.e || a.p - b.p || a.l - b.l;
  const max = (...xs) => xs.reduce((a, b) => (cmp(b, a) > 0 ? b : a), ONE);
  const mul = (a, b) => ({ e: a.e || b.e, p: a.p + b.p, l: a.l + b.l, why: a.why.concat(b.why) });

  const isNode = x => x && typeof x === 'object';
  function walk(n, fn) {
    if (Array.isArray(n)) { n.forEach(x => walk(x, fn)); return; }
    if (!isNode(n)) return;
    fn(n);
    for (const k in n) if (k !== 'rty' && k !== 'ty') walk(n[k], fn);
  }
  const some = (n, test) => { let hit = false; walk(n, x => { if (test(x)) hit = true; }); return hit; };
  const ids = n => { const s = new Set(); walk(n, x => { if (x.k === 'id') s.add(x.n); }); return s; };
  const isConst = n => !!n && !some(n, x => x.k === 'id' || x.k === 'call' || x.k === 'idx' || x.k === 'mem');

  // ชนิดการวนของลูปหนึ่งชั้น
  function iterations(s) {
    const line = s.line, cond = s.cond, parts = [s.upd, s.body, cond];
    const vars = ids(cond);
    // วนจำนวนคงที่: for (i = ค่าคงที่; i เทียบค่าคงที่; i++ หรือ i += ค่าคงที่)
    if (s.k === 'for' && cond && cond.k === 'bin' && ['<', '<=', '>', '>=', '!='].includes(cond.op) && cond.l.k === 'id' && isConst(cond.r)) {
      const v = cond.l.n, i = s.init;
      const start = i && (i.k === 'decl' ? (i.items.find(x => x.n === v) || {}).init : i.e && i.e.k === 'asg' && i.e.l.n === v ? i.e.r : null);
      const step = s.upd && ((s.upd.k === 'post' || s.upd.k === 'pre') || (s.upd.k === 'asg' && (s.upd.op === '+=' || s.upd.op === '-=') && isConst(s.upd.r)));
      if (isConst(start) && step) return ONE;
    }
    const shrinks = some(parts, x => x.k === 'asg' && vars.has(x.l.n) && (
      ['*=', '/=', '>>=', '<<='].includes(x.op) ||
      (x.op === '=' && x.r.k === 'bin' && ['*', '/', '>>', '<<'].includes(x.r.op) && ids(x.r).has(x.l.n) && (isConst(x.r.l) || isConst(x.r.r)))));
    const euclid = some(s.body, x => (x.k === 'bin' && x.op === '%' && x.l.k === 'id' && x.r.k === 'id' && vars.has(x.r.n)) || (x.k === 'asg' && x.op === '%=' && vars.has(x.l.n)))
      && !some(parts, x => (x.k === 'post' || x.k === 'pre') && x.e.k === 'id' && vars.has(x.e.n));
    const binary = some(s.body, x => (x.k === 'asg' || x.k === 'decl') && some(x, y => y.k === 'bin' && (y.op === '/' || y.op === '>>') && y.l.k === 'bin' && (y.l.op === '+' || y.l.op === '-') && isConst(y.r)))
      && some(s.body, x => x.k === 'asg' && x.op === '=' && vars.has(x.l.n)) && !some(parts, x => (x.k === 'post' || x.k === 'pre') && x.e.k === 'id' && vars.has(x.e.n));
    if (shrinks || euclid || binary) return { e: 0, p: 0, l: 1, why: [`บรรทัด ${line}: ลูปที่ลดขนาดลงทีละเท่าตัว → log n`] };
    const root2 = some(cond, x => x.k === 'bin' && x.op === '*' && x.l.k === 'id' && x.r.k === 'id' && x.l.n === x.r.n) || some(cond, x => x.k === 'call' && x.n === 'sqrt');
    if (root2) return { e: 0, p: 0.5, l: 0, why: [`บรรทัด ${line}: ลูปถึงรากที่สองของ n → √n`] };
    return { e: 0, p: 1, l: 0, why: [`บรรทัด ${line}: ลูปตามขนาดข้อมูล → n`] };
  }

  const LIB = { strlen: 1, strcpy: 1, strcmp: 1, strcat: 1, strncpy: 1, strstr: 1, strchr: 1, memset: 1, memcpy: 1 };

  function analyze(src) {
    const funcs = new Map();
    for (const d of CVM.parse(src)) if (d.k === 'func') funcs.set(d.name, d);
    if (!funcs.has('main')) throw new Error('ไม่พบ main');
    const memo = new Map(), busy = new Set();
    let recursion = false;

    function fnCost(name) {
      if (memo.has(name)) return memo.get(name);
      if (busy.has(name)) return ONE; // การเรียกตัวเอง คิดแยกด้านล่าง
      busy.add(name);
      const f = funcs.get(name);
      let c = cost(f.body, name);
      // จำนวนจุดที่เรียกตัวเองในหนึ่งเส้นทางการทำงาน
      const calls = [];
      const count = n => {
        if (Array.isArray(n)) return n.reduce((a, x) => a + count(x), 0);
        if (!isNode(n)) return 0;
        if (n.k === 'if') return count(n.cond) + Math.max(count(n.a), count(n.b));
        if (n.k === 'tern') return count(n.c) + Math.max(count(n.a), count(n.b));
        let own = 0;
        if (n.k === 'call' && n.n === name) { calls.push(n); own = 1; }
        let sum = 0;
        for (const k in n) if (k !== 'rty' && k !== 'ty') sum += count(n[k]);
        if ((n.k === 'for' || n.k === 'while' || n.k === 'do') && sum) sum += 1; // เรียกซ้ำในลูป = หลายสาย
        return own + sum;
      };
      const branches = count(f.body);
      if (branches) {
        recursion = true;
        const halves = calls.some(x => some(x.args, y => (y.k === 'bin' && (y.op === '/' || y.op === '>>' || y.op === '%')) || (y.k === 'id' && /mid/i.test(y.n))))
          || some(f.body, x => x.k === 'id' && /^(mid|half|m)$/.test(x.n));
        const at = `บรรทัด ${f.line}: ${name}() เรียกตัวเอง`;
        if (halves) {
          if (branches === 1) c = mul({ e: 0, p: 0, l: 1, why: [at + ' โดยแบ่งครึ่ง → log n'] }, c);
          else c = c.p >= 1 ? mul({ e: 0, p: 0, l: 1, why: [at + ' สองทางแบบแบ่งครึ่ง → ×log n'] }, c) : { e: 0, p: 1, l: 0, why: [at + ' สองทางแบบแบ่งครึ่ง → n'] };
        } else if (branches === 1) c = mul({ e: 0, p: 1, l: 0, why: [at + ' ครั้งละขั้น → n'] }, c);
        else c = { e: 1, p: 0, l: 0, why: [at + ` ${branches} ทางต่อครั้งโดยลดทีละน้อย → 2ⁿ`] };
      }
      busy.delete(name);
      memo.set(name, c);
      return c;
    }

    let inCond = false; // strlen() ฯลฯ นับเฉพาะเมื่อเรียกในเงื่อนไขลูป (ถูกเรียกซ้ำทุกรอบ) สตริงสั้นๆ นอกนั้นไม่นับ
    function cost(n, self) {
      if (Array.isArray(n)) return max(...n.map(x => cost(x, self)));
      if (!isNode(n)) return ONE;
      if (n.k === 'for' || n.k === 'while' || n.k === 'do') {
        const was = inCond; inCond = true;
        const head = cost(n.cond, self);
        inCond = was;
        const inside = max(head, cost(n.upd, self), cost(n.body, self));
        return max(cost(n.init, self), mul(iterations(n), inside));
      }
      let here = ONE;
      if (n.k === 'call' && n.n && n.n !== self) {
        if (funcs.has(n.n)) here = fnCost(n.n);
        else if (n.n === 'qsort') here = { e: 0, p: 1, l: 1, why: [`บรรทัด ${n.line}: qsort → n log n`] };
        else if (LIB[n.n] && inCond) here = { e: 0, p: 1, l: 0, why: [`บรรทัด ${n.line}: ${n.n}() ต้องไล่ทั้งข้อมูล → n`] };
      }
      const kids = [];
      for (const k in n) if (k !== 'rty' && k !== 'ty' && isNode(n[k])) kids.push(cost(n[k], self));
      return max(here, ...kids);
    }

    const c = fnCost('main');
    const SUP = { 2: '²', 3: '³', 4: '⁴', 5: '⁵', 6: '⁶' };
    let t;
    if (c.e) t = '2ⁿ';
    else {
      const parts = [];
      if (c.p === 0.5) parts.push('√n');
      else if (c.p === 1.5) parts.push('n√n');
      else if (c.p) parts.push(c.p === 1 ? 'n' : Number.isInteger(c.p) ? 'n' + (SUP[c.p] || '^' + c.p) : 'n^' + c.p);
      if (c.l) parts.push(c.l === 1 ? 'log n' : 'log' + (SUP[c.l] || '^' + c.l) + ' n');
      t = parts.join(' ') || '1';
    }
    const why = [...new Set(c.why)];
    if (!why.length) why.push('ไม่มีลูปหรือ recursion ที่โตตามขนาดข้อมูล');
    return { big: `O(${t})`, why, recursion };
  }

  const api = { analyze };
  if (typeof module !== 'undefined' && module.exports) module.exports = api; else root.BIGO = api;
})(typeof self !== 'undefined' ? self : this);
