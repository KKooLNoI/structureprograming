/* cvm.js — ตัวแปล/จำลองการทำงานของภาษา C (เซตย่อยที่ใช้ในวิชา Structured Programming)
 * ใช้แสดงการทำงานทีละขั้นในเบราว์เซอร์ (ไม่ใช่ตัวตรวจจริง — ตัวตรวจจริงคือ gcc บนเซิร์ฟเวอร์)
 * รองรับ: int/long/char/double, อาร์เรย์ 1-2 มิติ, สตริง, pointer พื้นฐาน, ฟังก์ชัน/recursion, struct (ไม่ซ้อน), if/for/while/do/switch,
 *        printf/scanf/puts/putchar/fgets/strlen/strcpy/... และ math.h พื้นฐาน
 */
(function (root) {
  'use strict';
  class CError extends Error { constructor(m, line) { super(m); this.line = line || 0; } }
  const unsup = (what, line) => new CError('ตัวจำลองยังไม่รองรับ ' + what + ' (โค้ดนี้ยังตรวจกับ gcc จริงได้ตามปกติ)', line);

  // ------------------------------------------------------------------ lexer
  const OPS3 = ['<<=', '>>=', '...'];
  const OPS2 = ['++', '--', '->', '<<', '>>', '<=', '>=', '==', '!=', '&&', '||', '+=', '-=', '*=', '/=', '%=', '&=', '|=', '^='];
  function lex(src) {
    const toks = [], macros = new Map();
    let i = 0, line = 1; const n = src.length;
    const push = (t, v, extra) => toks.push(Object.assign({ t, v, line, pos: start, end: i }, extra));
    let start = 0;
    while (i < n) {
      const c = src[i];
      if (c === '\n') { line++; i++; continue; }
      if (/\s/.test(c)) { i++; continue; }
      if (c === '/' && src[i + 1] === '/') { while (i < n && src[i] !== '\n') i++; continue; }
      if (c === '/' && src[i + 1] === '*') { i += 2; while (i < n && !(src[i] === '*' && src[i + 1] === '/')) { if (src[i] === '\n') line++; i++; } i += 2; continue; }
      if (c === '#') {
        let j = i; while (j < n && src[j] !== '\n') j++;
        const ln = src.slice(i, j), m = /^#\s*define\s+([A-Za-z_]\w*)(\(?)\s*(.*)$/.exec(ln);
        if (m) { if (m[2]) throw unsup('macro ที่มีพารามิเตอร์', line); macros.set(m[1], m[3].trim()); }
        i = j; continue;
      }
      start = i;
      if (/[A-Za-z_]/.test(c)) { while (i < n && /\w/.test(src[i])) i++; push('id', src.slice(start, i)); continue; }
      if (/\d/.test(c) || (c === '.' && /\d/.test(src[i + 1] || ''))) {
        let m = /^(0[xX][0-9a-fA-F]+|\d*\.?\d+(?:[eE][+-]?\d+)?|\d+\.)([uUlLfF]*)/.exec(src.slice(i));
        if (!m) throw new CError('ตัวเลขไม่ถูกต้อง', line);
        i += m[0].length;
        const isF = /^(?!0[xX])/.test(m[1]) && (/[.eE]/.test(m[1]) || /[fF]/.test(m[2]));
        push('num', Number(m[1]), { f: isF, big: /[lL]/.test(m[2]) });
        continue;
      }
      if (c === '"') {
        i++; let s = '';
        while (i < n && src[i] !== '"') { if (src[i] === '\\') { const r = esc(src, i); s += r.c; i = r.i; } else { s += src[i++]; } }
        i++; push('str', s); continue;
      }
      if (c === "'") {
        i++; let ch;
        if (src[i] === '\\') { const r = esc(src, i); ch = r.c; i = r.i; } else ch = src[i++];
        i++; push('chr', ch.charCodeAt(0)); continue;
      }
      const o3 = src.substr(i, 3), o2 = src.substr(i, 2);
      if (OPS3.includes(o3)) { i += 3; push('op', o3); continue; }
      if (OPS2.includes(o2)) { i += 2; push('op', o2); continue; }
      i++; push('op', c);
    }
    start = n; push('eof', '');
    if (!macros.size) return toks;
    const out = [];
    for (const t of toks) {
      if (t.t === 'id' && macros.has(t.v)) { for (const x of lex(macros.get(t.v))) if (x.t !== 'eof') out.push(Object.assign({}, x, { line: t.line, pos: t.pos, end: t.end })); } else out.push(t);
    }
    return out;
  }
  function esc(s, i) {
    const m = { n: '\n', t: '\t', r: '\r', '0': '\0', '\\': '\\', "'": "'", '"': '"', a: '\x07', b: '\b', f: '\f', v: '\v' };
    return { c: m[s[i + 1]] !== undefined ? m[s[i + 1]] : s[i + 1], i: i + 2 };
  }

  // ------------------------------------------------------------------ parser
  const BASE = new Set(['int', 'char', 'short', 'long', 'float', 'double', 'void', 'unsigned', 'signed', 'bool', 'size_t']);
  const QUAL = new Set(['const', 'static', 'extern', 'register', 'volatile']);
  const kindOfBase = w => w.includes('double') || w.includes('float') ? 'double' : w.includes('void') ? 'void' : w.includes('char') ? 'char'
    : (w.filter(x => x === 'long').length || w.includes('size_t')) ? 'long' : 'int';

  class Parser {
    constructor(src) { this.src = src; this.t = lex(src); this.i = 0; this.structs = new Map(); this.alias = new Map(); }
    get cur() { return this.t[this.i]; }
    peek(k = 1) { return this.t[Math.min(this.i + k, this.t.length - 1)]; }
    is(v) { const c = this.cur; return (c.t === 'op' || c.t === 'id') && c.v === v; }
    eat(v) { if (this.is(v)) { this.i++; return true; } return false; }
    expect(v) {
      if (!this.eat(v)) { const c = this.cur; throw new CError(`ไวยากรณ์ผิด: คาดว่าจะเจอ "${v}" แต่เจอ "${c.t === 'eof' ? 'จบไฟล์' : c.v}"`, c.line || this.t[this.i - 1].line); }
    }
    isTypeStart(k = 0) {
      const c = this.peek(k); if (c.t !== 'id') return false;
      return BASE.has(c.v) || QUAL.has(c.v) || c.v === 'struct' || this.structs.has(c.v) || this.alias.has(c.v) || c.v === 'typedef' || c.v === 'enum';
    }
    parseType() {
      const words = []; let sname = null;
      for (;;) {
        const c = this.cur;
        if (c.t !== 'id') break;
        if (QUAL.has(c.v)) { this.i++; continue; }
        if (c.v === 'struct') { this.i++; sname = this.cur.v; this.i++; if (this.is('{')) throw unsup('การประกาศ struct ภายในฟังก์ชัน', c.line); break; }
        if (this.alias.has(c.v) && !words.length) { this.i++; return this.alias.get(c.v); }
        if (this.structs.has(c.v) && !words.length) { sname = c.v; this.i++; break; }
        if (BASE.has(c.v)) { words.push(c.v); this.i++; continue; }
        break;
      }
      if (!words.length && !sname) throw new CError('ไวยากรณ์ผิด: ต้องระบุชนิดข้อมูล', this.cur.line);
      return sname ? { b: 'struct', s: sname } : { b: kindOfBase(words) };
    }
    parseProgram() {
      const decls = [];
      while (this.cur.t !== 'eof') {
        if (this.is('typedef')) { this.parseTypedef(); continue; }
        if (this.is('enum')) throw unsup('enum', this.cur.line);
        if (this.is('struct') && this.peek(2).v === '{') { this.parseStructDef(); continue; }
        const line = this.cur.line, ty = this.parseType();
        const save = this.i, stars = this.stars(), name = this.cur;
        if (name.t === 'op' && name.v === '(' && this.peek().v === '*') { this.i = save; decls.push(this.parseDeclRest(ty, line)); this.expect(';'); continue; }
        if (name.t !== 'id') throw new CError('ไวยากรณ์ผิด: คาดว่าจะเจอชื่อ', name.line);
        this.i++;
        if (this.is('(')) {
          const params = this.parseParams();
          if (this.eat(';')) continue; // prototype
          const body = this.parseBlock();
          decls.push({ k: 'func', name: name.v, ret: stars ? 'ptr' : ty.b, rty: ty, params, body, line });
        } else {
          this.i = save; decls.push(this.parseDeclRest(ty, line)); this.expect(';');
        }
      }
      return decls;
    }
    parseTypedef() {
      this.i++;
      if (this.is('struct') && (this.peek().v === '{' || this.peek(2).v === '{')) {
        let tag = null; this.i++; if (this.cur.v !== '{') { tag = this.cur.v; this.i++; }
        const name = tag || '__anon' + this.i;
        this.parseStructBody(name, false);
        const alias = this.cur.v; this.i++; this.expect(';'); this.alias.set(alias, { b: 'struct', s: name }); return;
      }
      const ty = this.parseType(), st = this.stars();
      if (this.is('(') && this.peek().v === '*') { this.i++; this.stars(); const al = this.cur.v; this.i++; this.expect(')'); this.parseParams(); this.expect(';'); this.alias.set(al, { b: 'ptr' }); return; }
      const alias = this.cur.v; this.i++; this.expect(';');
      if (st) throw unsup('typedef ของพอยน์เตอร์', this.cur.line); this.alias.set(alias, ty);
    }
    parseStructDef() { this.i++; const name = this.cur.v; this.i++; this.parseStructBody(name, true); }
    parseStructBody(name, needSemi) {
      this.expect('{'); const fields = [];
      while (!this.is('}')) {
        const ty = this.parseType();
        do {
          if (this.is('(') && this.peek().v === '*') {
            this.i++; this.stars(); const nm = this.cur.v; this.i++; this.expect(')'); this.parseParams(); fields.push({ n: nm, ty, ptr: 1, dims: [] }); continue;
          }
          const st = this.stars(), fn = this.cur.v; this.i++; const dims = [];
          while (this.eat('[')) { dims.push(this.parseAssign()); this.expect(']'); }
          fields.push({ n: fn, ty, ptr: st, dims });
        } while (this.eat(','));
        this.expect(';');
      }
      this.expect('}'); if (needSemi) this.expect(';'); this.structs.set(name, { name, fields });
    }
    stars() { let n = 0; while (this.eat('*')) { n++; while (this.cur.t === 'id' && QUAL.has(this.cur.v)) this.i++; } return n; }
    parseParams() {
      this.expect('('); const ps = [];
      if (this.is('void') && this.peek().v === ')') { this.i++; }
      while (!this.is(')')) {
        const ty = this.parseType(), st = this.stars(); let name = null;
        if (this.is('(') && this.peek().v === '*') {
          this.i++; this.stars(); if (this.cur.t === 'id') { name = this.cur.v; this.i++; } this.expect(')'); this.parseParams();
          ps.push({ n: name, k: 'ptr', ty, ptr: 1 }); if (!this.eat(',')) break; continue;
        }
        if (this.cur.t === 'id') { name = this.cur.v; this.i++; }
        let arr = false; while (this.eat('[')) { arr = true; if (!this.is(']')) this.parseAssign(); this.expect(']'); }
        ps.push({ n: name, k: (st || arr) ? 'ptr' : ty.b, ty, ptr: st + (arr ? 1 : 0) });
        if (!this.eat(',')) break;
      }
      this.expect(')'); return ps;
    }
    parseDeclRest(ty, line) {
      const items = [];
      do {
        let ptr = this.stars(), nameTok, dims = [];
        if (this.is('(') && this.peek().v === '*') {          // int (*fp)(int, int)  /  int (*ops[3])(int, int)
          this.i++; this.stars(); nameTok = this.cur; this.i++;
          while (this.eat('[')) { dims.push(this.is(']') ? null : this.parseAssign()); this.expect(']'); }
          this.expect(')'); this.parseParams(); ptr = 1;
        } else {
          nameTok = this.cur;
          if (nameTok.t !== 'id') throw new CError('ไวยากรณ์ผิด: คาดว่าจะเจอชื่อตัวแปร', nameTok.line);
          this.i++;
          while (this.eat('[')) { dims.push(this.is(']') ? null : this.parseAssign()); this.expect(']'); }
        }
        let init = null;
        if (this.eat('=')) init = this.is('{') ? this.parseInitList() : this.parseAssign();
        items.push({ n: nameTok.v, ptr, dims, init, line: nameTok.line });
      } while (this.eat(','));
      return { k: 'decl', ty, items, line };
    }
    parseInitList() {
      this.expect('{'); const items = [];
      while (!this.is('}')) { items.push(this.is('{') ? this.parseInitList() : this.parseAssign()); if (!this.eat(',')) break; }
      this.expect('}'); return { k: 'list', items };
    }
    parseBlock() {
      const line = this.cur.line; this.expect('{'); const b = [];
      while (!this.is('}')) { if (this.cur.t === 'eof') throw new CError('ไวยากรณ์ผิด: ขาด } ปิดบล็อก', line); b.push(this.parseStmt()); }
      this.i++; return { k: 'block', b, line };
    }
    cond() { this.expect('('); const s = this.cur.pos; const e = this.parseExpr(); const txt = this.src.slice(s, this.t[this.i - 1].end); this.expect(')'); e.txt = txt; return e; }
    parseStmt() {
      const c = this.cur, line = c.line;
      if (c.t === 'op') {
        if (c.v === '{') return this.parseBlock();
        if (c.v === ';') { this.i++; return { k: 'empty', line }; }
      }
      if (c.t === 'id') {
        switch (c.v) {
          case 'if': { this.i++; const cond = this.cond(), a = this.parseStmt(); let b = null; if (this.eat('else')) b = this.parseStmt(); return { k: 'if', cond, a, b, line }; }
          case 'while': { this.i++; const cond = this.cond(); return { k: 'while', cond, body: this.parseStmt(), line }; }
          case 'do': { this.i++; const body = this.parseStmt(); this.expect('while'); const cond = this.cond(); this.expect(';'); return { k: 'do', cond, body, line }; }
          case 'for': {
            this.i++; this.expect('('); let init = null, cond = null, upd = null;
            if (!this.is(';')) init = this.isTypeStart() ? this.parseDeclRest(this.parseType(), line) : { k: 'expr', e: this.parseExpr(), line };
            this.expect(';');
            if (!this.is(';')) { const s = this.cur.pos; cond = this.parseExpr(); cond.txt = this.src.slice(s, this.t[this.i - 1].end); }
            this.expect(';');
            if (!this.is(')')) { const s = this.cur.pos; upd = this.parseExpr(); upd.txt = this.src.slice(s, this.t[this.i - 1].end); }
            this.expect(')'); return { k: 'for', init, cond, upd, body: this.parseStmt(), line };
          }
          case 'return': { this.i++; let e = null; if (!this.is(';')) e = this.parseExpr(); this.expect(';'); return { k: 'ret', e, line }; }
          case 'break': this.i++; this.expect(';'); return { k: 'brk', line };
          case 'continue': this.i++; this.expect(';'); return { k: 'cont', line };
          case 'goto': throw unsup('goto', line);
          case 'switch': {
            this.i++; const e = this.cond(); this.expect('{'); const cases = [];
            while (!this.is('}')) {
              let test = null;
              if (this.eat('case')) test = this.parseTernary(); else this.expect('default');
              this.expect(':'); const body = [];
              while (!this.is('case') && !this.is('default') && !this.is('}')) body.push(this.parseStmt());
              cases.push({ test, body });
            }
            this.i++; return { k: 'sw', e, cases, line };
          }
        }
        if (this.isTypeStart() && !(this.peek().v === '(' && this.peek(2).v !== '*')) {
          const ty = this.parseType(); const d = this.parseDeclRest(ty, line); this.expect(';'); return d;
        }
      }
      const e = this.parseExpr(); this.expect(';'); return { k: 'expr', e, line };
    }
    // ---- expressions
    parseExpr() { let e = this.parseAssign(); if (this.is(',')) { const list = [e]; while (this.eat(',')) list.push(this.parseAssign()); return { k: 'comma', list, line: e.line }; } return e; }
    parseAssign() {
      const l = this.parseTernary(), c = this.cur;
      if (c.t === 'op' && ['=', '+=', '-=', '*=', '/=', '%=', '&=', '|=', '^=', '<<=', '>>='].includes(c.v)) {
        this.i++; const r = this.parseAssign(); return { k: 'asg', op: c.v, l, r, line: c.line };
      }
      return l;
    }
    parseTernary() {
      const c = this.parseBin(1);
      if (this.is('?')) { const line = this.cur.line; this.i++; const a = this.parseExpr(); this.expect(':'); const b = this.parseTernary(); return { k: 'tern', c, a, b, line }; }
      return c;
    }
    parseBin(min) {
      const PREC = { '||': 1, '&&': 2, '|': 3, '^': 4, '&': 5, '==': 6, '!=': 6, '<': 7, '>': 7, '<=': 7, '>=': 7, '<<': 8, '>>': 8, '+': 9, '-': 9, '*': 10, '/': 10, '%': 10 };
      let l = this.parseUnary();
      for (;;) {
        const c = this.cur; if (c.t !== 'op') break;
        const p = PREC[c.v]; if (!p || p < min) break;
        this.i++; const r = this.parseBin(p + 1);
        l = (c.v === '&&' || c.v === '||') ? { k: 'log', op: c.v, l, r, line: c.line } : { k: 'bin', op: c.v, l, r, line: c.line };
      }
      return l;
    }
    parseUnary() {
      const c = this.cur, line = c.line;
      if (c.t === 'op') {
        if (['-', '+', '!', '~', '*', '&'].includes(c.v)) { this.i++; return { k: 'un', op: c.v, e: this.parseUnary(), line }; }
        if (c.v === '++' || c.v === '--') { this.i++; return { k: 'pre', op: c.v, e: this.parseUnary(), line }; }
        if (c.v === '(' && this.isTypeStart(1)) {
          this.i++; const ty = this.parseType(), st = this.stars(); this.expect(')');
          return { k: 'cast', kind: st ? 'ptr' : ty.b, e: this.parseUnary(), line };
        }
      }
      if (c.t === 'id' && c.v === 'sizeof') {
        this.i++;
        if (this.is('(') && this.isTypeStart(1)) { this.i++; const ty = this.parseType(), st = this.stars(); this.expect(')'); return { k: 'sizeof', kind: st ? 'ptr' : ty.b, ty, line }; }
        return { k: 'sizeof', e: this.parseUnary(), line };
      }
      return this.parsePostfix();
    }
    parsePostfix() {
      let e = this.parsePrimary();
      for (;;) {
        const c = this.cur, line = c.line;
        if (c.t !== 'op') break;
        if (c.v === '[') { this.i++; const idx = this.parseExpr(); this.expect(']'); e = { k: 'idx', a: e, i: idx, line }; }
        else if (c.v === '(') {
          this.i++; const args = []; while (!this.is(')')) { args.push(this.parseAssign()); if (!this.eat(',')) break; } this.expect(')');
          e = e.k === 'id' ? { k: 'call', n: e.n, args, line } : { k: 'call', fe: e, args, line };
        } else if (c.v === '++' || c.v === '--') { this.i++; e = { k: 'post', op: c.v, e, line }; }
        else if (c.v === '.' || c.v === '->') { this.i++; const f = this.cur.v; this.i++; e = { k: 'mem', e, f, arrow: c.v === '->', line }; }
        else break;
      }
      return e;
    }
    parsePrimary() {
      const c = this.cur, line = c.line;
      if (c.t === 'num') { this.i++; return { k: 'num', v: c.v, f: c.f, big: c.big, line }; }
      if (c.t === 'chr') { this.i++; return { k: 'chr', v: c.v, line }; }
      if (c.t === 'str') { this.i++; let s = c.v; while (this.cur.t === 'str') { s += this.cur.v; this.i++; } return { k: 'str', v: s, line }; }
      if (c.t === 'id') {
        this.i++;
        if (c.v === 'true') return { k: 'num', v: 1, line };
        if (c.v === 'false') return { k: 'num', v: 0, line };
        if (c.v === 'NULL' || c.v === 'stdin' || c.v === 'stdout' || c.v === 'stderr') return { k: 'num', v: 0, line };
        return { k: 'id', n: c.v, line };
      }
      if (c.t === 'op' && c.v === '(') { this.i++; const e = this.parseExpr(); this.expect(')'); return e; }
      throw new CError(`ไวยากรณ์ผิด: เจอ "${c.t === 'eof' ? 'จบไฟล์' : c.v}" ในตำแหน่งที่ไม่ถูกต้อง`, c.line);
    }
  }

  // ------------------------------------------------------------------ runtime helpers
  const SIZE = { char: 1, int: 4, long: 8, double: 8, ptr: 8 };
  function coerce(k, v) {
    if (v === undefined) return v;
    if (k === 'ptr' || k === 'struct') return v;
    if (typeof v === 'object') return 0;
    switch (k) {
      case 'int': return Number.isFinite(v) ? Math.trunc(v) | 0 : 0;
      case 'long': return Number.isFinite(v) ? Math.trunc(v) : 0;
      case 'char': return (Math.trunc(v) << 24) >> 24;
      case 'double': return +v;
      default: return v;
    }
  }
  const mkStr = s => { const a = Array.from(s, ch => ch.charCodeAt(0)); a.push(0); a.ek = 'char'; return a; };
  function cstr(p, line) {
    if (!p || typeof p !== 'object' || !p.arr) throw new CError('พยายามอ่านสตริงจากพอยน์เตอร์ที่ไม่ถูกต้อง', line);
    let s = ''; for (let i = p.idx; i < p.arr.length && p.arr[i]; i++) s += String.fromCharCode(p.arr[i] & 255); return s;
  }
  const defaultOf = k => (k === 'ptr' ? 0 : 0);

  function fmtFloat(x, prec, conv) {
    if (!Number.isFinite(x)) return Number.isNaN(x) ? 'nan' : (x < 0 ? '-inf' : 'inf');
    if (conv === 'f' || conv === 'F') {
      let s = Math.abs(x).toFixed(Math.min(prec, 100));
      // ปัด half-even สำหรับค่าที่ "เท่ากันพอดี" แบบ C (เช่น 0.5 -> 0, 2.5 -> 2)
      const scaled = Math.abs(x) * Math.pow(10, prec);
      if (prec <= 6 && scaled < 1e15 && scaled - Math.floor(scaled) === 0.5) {
        const fl = Math.floor(scaled); const r = (fl % 2 === 0 ? fl : fl + 1);
        s = (r / Math.pow(10, prec)).toFixed(prec);
      }
      return (x < 0 || Object.is(x, -0) && false ? '-' : '') + s;
    }
    if (conv === 'e' || conv === 'E') {
      let s = x.toExponential(prec).replace(/e([+-])(\d)$/, 'e$10$2'); return conv === 'E' ? s.toUpperCase() : s;
    }
    // g
    if (x === 0) return '0';
    const P = prec === 0 ? 1 : prec, ex = Math.floor(Math.log10(Math.abs(x)));
    let s;
    if (ex < -4 || ex >= P) { s = x.toExponential(P - 1).replace(/\.?0+e/, 'e').replace(/e([+-])(\d)$/, 'e$10$2'); }
    else { s = x.toFixed(Math.max(0, P - 1 - ex)); if (s.includes('.')) s = s.replace(/\.?0+$/, ''); }
    return conv === 'G' ? s.toUpperCase() : s;
  }
  function formatPrintf(fmt, args, line) {
    let ai = 0, out = '';
    const re = /%([-+ 0#]*)(\d+|\*)?(?:\.(\d+|\*))?(hh|h|ll|l|z|L)?([diuoxXfFeEgGcsp%])/g; let last = 0, m;
    while ((m = re.exec(fmt))) {
      out += fmt.slice(last, m.index); last = re.lastIndex;
      const flags = m[1], conv = m[5]; if (conv === '%') { out += '%'; continue; }
      let width = m[2] === '*' ? args[ai++] : m[2] ? +m[2] : 0, prec = m[3] === '*' ? args[ai++] : m[3] !== undefined ? +m[3] : null;
      if (ai >= args.length) throw new CError('printf ให้ค่าไม่ครบตามจำนวน % ในสตริงรูปแบบ', line);
      let v = args[ai++], s;
      switch (conv) {
        case 'd': case 'i': { if (typeof v === 'object') v = 0; const n = Math.trunc(v); s = String(Math.abs(n)); if (prec !== null) s = s.padStart(prec, '0'); s = (n < 0 ? '-' : flags.includes('+') ? '+' : flags.includes(' ') ? ' ' : '') + s; break; }
        case 'u': s = String(Math.trunc(v) >>> 0); break;
        case 'x': s = (Math.trunc(v) >>> 0).toString(16); if (flags.includes('#') && v) s = '0x' + s; break;
        case 'X': s = (Math.trunc(v) >>> 0).toString(16).toUpperCase(); break;
        case 'o': s = (Math.trunc(v) >>> 0).toString(8); break;
        case 'c': s = String.fromCharCode(v & 255); break;
        case 's': s = cstr(v, line); if (prec !== null) s = s.slice(0, prec); break;
        case 'p': s = '0x' + (0x7ffd0000 + ((v && v.idx) || 0) * 4).toString(16); break;
        default: { const x = +v, r = fmtFloat(x, prec === null ? 6 : prec, conv); s = (x >= 0 && flags.includes('+') ? '+' : x >= 0 && flags.includes(' ') ? ' ' : '') + r; }
      }
      if (s.length < width) {
        if (flags.includes('-')) s = s.padEnd(width);
        else if (flags.includes('0') && 'diufFeEgGxXo'.includes(conv)) { const sg = /^[+\- ]/.test(s) ? s[0] : ''; s = sg + s.slice(sg.length).padStart(width - sg.length, '0'); }
        else s = s.padStart(width);
      }
      out += s;
    }
    return out + fmt.slice(last);
  }

  // ------------------------------------------------------------------ VM
  class VM {
    constructor(src, input, opt) {
      this.opt = opt || {};
      const ps = new Parser(src); this.prog = ps.parseProgram(); this.structDefs = ps.structs;
      this.fns = new Map(); this.globals = new Map(); this.frames = []; this.out = ''; this.inp = input || ''; this.ip = 0; this.lt = 'int'; this.rseed = 1;
      for (const d of this.prog) if (d.k === 'func') this.fns.set(d.name, d);
      if (!this.fns.has('main')) throw new CError('ไม่พบฟังก์ชัน main()', 1);
    }
    // ---- scopes
    top() { const f = this.frames[this.frames.length - 1]; return f.scopes[f.scopes.length - 1]; }
    find(name, line) {
      const f = this.frames[this.frames.length - 1];
      if (f) for (let i = f.scopes.length - 1; i >= 0; i--) { const c = f.scopes[i].get(name); if (c) return c; }
      const g = this.globals.get(name); if (g) return g;
      throw new CError(`ไม่พบตัวแปร "${name}" (ยังไม่ได้ประกาศ หรืออยู่นอกขอบเขต)`, line);
    }
    findOpt(name) {
      const f = this.frames[this.frames.length - 1];
      if (f) for (let i = f.scopes.length - 1; i >= 0; i--) { const c = f.scopes[i].get(name); if (c) return c; }
      return this.globals.get(name) || null;
    }
    fnVal(name) { return (this.fns.has(name) || BUILTIN[name]) ? { p: 1, fn: name } : null; }
    declare(name, cell) { (this.frames.length ? this.top() : this.globals).set(name, cell); }
    // ---- memory refs
    rget(R, line) {
      if (R.cell && R.cell.isArr) { this.lt = 'ptr'; return { p: 1, arr: R.cell.v, idx: 0 }; }
      if (R.cell) { this.lt = R.cell.k === 'struct' ? 'struct' : R.cell.k; const v = R.cell.v; return v === undefined ? 0 : v; }
      const v = R.arr[R.idx];
      if (Array.isArray(v)) { this.lt = 'ptr'; return { p: 1, arr: v, idx: 0 }; }
      this.lt = R.arr.ek || 'int'; return v === undefined ? 0 : v;
    }
    rset(R, v) { if (R.cell) R.cell.v = v; else R.arr[R.idx] = v; }
    rkind(R) { return R.cell ? R.cell.k : (R.arr.ek || 'int'); }
    chk(p, line) {
      if (!p || typeof p !== 'object') throw new CError('พยายามใช้พอยน์เตอร์ NULL (ค่า 0) — เกิด Segmentation fault', line);
      if (p.arr && (p.idx < 0 || p.idx >= p.arr.length)) throw new CError(`เข้าถึงอาร์เรย์เกินขอบเขต: index ${p.idx} แต่อาร์เรย์มี ${p.arr.length} ช่อง (index 0–${p.arr.length - 1})`, line);
    }
    * lval(n) {
      switch (n.k) {
        case 'id': { const c = this.find(n.n, n.line); if (c.isArr) throw new CError('ไม่สามารถกำหนดค่าให้ทั้งอาร์เรย์ได้ (ต้องกำหนดทีละช่อง)', n.line); return { cell: c }; }
        case 'idx': {
          const b = yield* this.ev(n.a), bl = this.lt; const i = yield* this.ev(n.i);
          if (bl !== 'ptr') throw new CError('ใช้ [ ] กับสิ่งที่ไม่ใช่อาร์เรย์/พอยน์เตอร์', n.line);
          if (!b || typeof b !== 'object' || !b.arr) throw new CError('พยายามใช้พอยน์เตอร์ NULL — เกิด Segmentation fault', n.line);
          const R = { arr: b.arr, idx: b.idx + Math.trunc(i) }; this.chk(R, n.line); return R;
        }
        case 'un': if (n.op === '*') { const p = yield* this.ev(n.e); this.chk(p, n.line); return p.cell ? { cell: p.cell } : { arr: p.arr, idx: p.idx }; } break;
        case 'mem': { return yield* this.memRef(n); }
      }
      throw new CError('ด้านซ้ายของการกำหนดค่าต้องเป็นตัวแปร/ช่องอาร์เรย์', n.line);
    }
    * memRef(n) {
      let obj;
      if (n.arrow) { const p = yield* this.ev(n.e); this.chk(p, n.line); obj = p.cell ? p.cell.v : p.arr[p.idx]; }
      else { const R = yield* this.lval(n.e); obj = R.cell ? R.cell.v : R.arr[R.idx]; }
      if (!obj || !obj.f) throw new CError('ใช้ . หรือ -> กับสิ่งที่ไม่ใช่ struct', n.line);
      const fc = obj.f[n.f]; if (!fc) throw new CError(`struct นี้ไม่มีสมาชิกชื่อ "${n.f}"`, n.line);
      return { cell: fc };
    }
    // ---- types / values
    kindOf(ty, ptr) { return ptr ? 'ptr' : ty.b; }
    newCellFor(ty, ptr, dims, init, line) { return null; }
    * makeVar(ty, it) {
      const baseK = it.ptr ? 'ptr' : ty.b;
      if (baseK === 'void') throw new CError('ตัวแปรชนิด void ไม่ได้', it.line);
      if (it.dims.length) {
        const dims = []; for (const d of it.dims) dims.push(d ? Math.trunc(yield* this.ev(d)) : null);
        if (dims[0] === null) {
          if (it.init && it.init.k === 'list') dims[0] = it.init.items.length; else if (it.init && it.init.k === 'str') dims[0] = it.init.v.length + 1;
          else throw new CError(`อาร์เรย์ "${it.n}" ต้องระบุขนาด`, it.line);
        }
        for (const d of dims) if (!(d > 0) || d > 3000000) throw new CError(`ขนาดอาร์เรย์ "${it.n}" ไม่ถูกต้อง (${d})`, it.line);
        const arr = this.mkArr(ty, baseK, dims);
        if (it.init) { yield* this.fillInit(arr, it.init, baseK, it.line); this.zeroFill(arr, baseK, ty); }
        return { v: arr, k: 'ptr', isArr: true, ek: baseK, dims, ty: ty.b };
      }
      if (ty.b === 'struct' && !it.ptr) return yield* this.makeStruct(ty, it);
      const cell = { v: undefined, k: baseK, ty: ty.b };
      if (it.init) {
        if (it.init.k === 'list') throw new CError('ตัวแปรเดี่ยวกำหนดค่าด้วย { } ไม่ได้', it.line);
        const v = yield* this.ev(it.init); cell.v = this.assignConv(baseK, v, this.lt, it.line);
      }
      return cell;
    }
    assignConv(k, v, lt, line) {
      if (k === 'ptr') { if (typeof v === 'object' || v === 0) return v; throw new CError('กำหนดตัวเลขให้พอยน์เตอร์ไม่ได้ (ต้องเป็น & ของตัวแปร หรืออาร์เรย์)', line); }
      if (k === 'struct') return v;
      if (typeof v === 'object' && v !== null) throw new CError('กำหนดพอยน์เตอร์ให้ตัวแปรตัวเลขโดยตรงไม่ได้', line);
      return coerce(k, v);
    }
    mkArr(ty, ek, dims) {
      const n = dims[0]; const a = new Array(n).fill(undefined); a.ek = ek;
      if (dims.length > 1) for (let i = 0; i < n; i++) a[i] = this.mkArr(ty, ek, dims.slice(1));
      else if (ty.b === 'struct' && ek !== 'ptr') for (let i = 0; i < n; i++) a[i] = this.structObj(ty);
      return a;
    }
    structObj(ty) {
      const def = this.structDefs.get(ty.s); if (!def) throw new CError(`ไม่รู้จัก struct ${ty.s}`, 0);
      const f = {}; for (const fd of def.fields) {
        if (fd.dims.length) { const dims = fd.dims.map(d => Math.trunc(this.constEval(d))); f[fd.n] = { v: this.mkArr(fd.ty, fd.ptr ? 'ptr' : fd.ty.b, dims), k: 'ptr', isArr: true, ek: fd.ptr ? 'ptr' : fd.ty.b, dims };  }
        else if (fd.ty.b === 'struct' && !fd.ptr) f[fd.n] = { v: this.structObj(fd.ty), k: 'struct', ty: 'struct' };
        else f[fd.n] = { v: undefined, k: fd.ptr ? 'ptr' : fd.ty.b };
      }
      return { f, s: ty.s };
    }
    constEval(n) { if (n.k === 'num') return n.v; if (n.k === 'bin') { const a = this.constEval(n.l), b = this.constEval(n.r); return { '+': a + b, '-': a - b, '*': a * b, '/': Math.trunc(a / b) }[n.op]; } throw new CError('ขนาดอาร์เรย์ใน struct ต้องเป็นค่าคงที่', n.line); }
    * makeStruct(ty, it) {
      const cell = { v: this.structObj(ty), k: 'struct', ty: 'struct' };
      if (it.init && it.init.k === 'list') {
        const def = this.structDefs.get(ty.s); let i = 0;
        for (const e of it.init.items) { const fd = def.fields[i++]; if (!fd) break; const fc = cell.v.f[fd.n];
          if (fc.isArr && e.k === 'str') { const s = mkStr(e.v); for (let j = 0; j < fc.v.length; j++) fc.v[j] = s[j] === undefined ? 0 : s[j]; }
          else { const v = yield* this.ev(e); fc.v = this.assignConv(fc.k, v, this.lt, it.line); } }
        for (const fd of def.fields) { const fc = cell.v.f[fd.n]; if (fc.isArr) this.zeroFill(fc.v, fc.ek, fd.ty); else if (fc.v === undefined && fc.k !== 'struct') fc.v = 0; }
      } else if (it.init) { const v = yield* this.ev(it.init); cell.v = this.cloneStruct(v); }
      return cell;
    }
    cloneStruct(o) { const f = {}; for (const k in o.f) { const c = o.f[k]; f[k] = c.isArr ? Object.assign({}, c, { v: JSON.parse(JSON.stringify(c.v)) && this.cloneArr(c.v) }) : (c.k === 'struct' ? { v: this.cloneStruct(c.v), k: 'struct' } : { v: c.v, k: c.k }); } return { f, s: o.s }; }
    cloneArr(a) { const b = a.map(x => Array.isArray(x) ? this.cloneArr(x) : (x && x.f ? this.cloneStruct(x) : x)); b.ek = a.ek; return b; }
    zeroFill(arr, ek, ty) { for (let i = 0; i < arr.length; i++) { if (Array.isArray(arr[i])) this.zeroFill(arr[i], ek, ty); else if (arr[i] === undefined) arr[i] = 0; } }
    * fillInit(arr, init, ek, line) {
      if (init.k === 'str') { const s = mkStr(init.v); for (let i = 0; i < arr.length; i++) arr[i] = s[i] === undefined ? 0 : s[i]; if (init.v.length + 1 > arr.length + 0 && init.v.length > arr.length) throw new CError('สตริงยาวกว่าอาร์เรย์', line); return; }
      if (init.k !== 'list') throw new CError('อาร์เรย์ต้องกำหนดค่าด้วย { } หรือสตริง', line);
      if (init.items.length > arr.length) throw new CError('ค่าเริ่มต้นมากกว่าขนาดอาร์เรย์', line);
      for (let i = 0; i < init.items.length; i++) {
        const it = init.items[i];
        if (Array.isArray(arr[i])) { yield* this.fillInit(arr[i], it, ek, line); this.zeroFill(arr[i], ek); }
        else if (arr[i] && arr[i].f) { const c = { v: arr[i], k: 'struct' }; const def = this.structDefs.get(arr[i].s); let j = 0; for (const e of it.items) { const fd = def.fields[j++]; const v = yield* this.ev(e); arr[i].f[fd.n].v = this.assignConv(arr[i].f[fd.n].k, v, this.lt, line); } for (const fd of def.fields) { const fc = arr[i].f[fd.n]; if (fc.v === undefined && !fc.isArr && fc.k !== 'struct') fc.v = 0; else if (fc.isArr) this.zeroFill(fc.v, fc.ek); } }
        else { const v = yield* this.ev(it); arr[i] = this.assignConv(ek, v, this.lt, line); }
      }
    }
    // ---- expression evaluation (generator: เรียกฟังก์ชันแล้ว yield ได้)
    * ev(n) {
      switch (n.k) {
        case 'num': this.lt = n.f ? 'double' : (n.big || Math.abs(n.v) > 2147483647 ? 'long' : 'int'); return n.v;
        case 'chr': this.lt = 'int'; return n.v;
        case 'str': this.lt = 'ptr'; return { p: 1, arr: mkStr(n.v), idx: 0, lit: true };
        case 'id': {
          const c = this.findOpt(n.n) || (this.fnVal(n.n) ? { fnv: this.fnVal(n.n) } : this.find(n.n, n.line));
          if (c.fnv) { this.lt = 'ptr'; return c.fnv; }
          if (c.isArr) { this.lt = 'ptr'; return { p: 1, arr: c.v, idx: 0 }; }
          this.lt = c.k; return c.v === undefined ? 0 : c.v;
        }
        case 'idx': case 'mem': { const R = yield* this.lval(n); return this.rget(R, n.line); }
        case 'bin': {
          const a = yield* this.ev(n.l), la = this.lt, b = yield* this.ev(n.r), lb = this.lt;
          return this.binop(n.op, a, la, b, lb, n.line);
        }
        case 'log': {
          const a = yield* this.ev(n.l); const ta = a !== 0 && a !== undefined;
          if (n.op === '&&' && !ta) { this.lt = 'int'; return 0; }
          if (n.op === '||' && ta) { this.lt = 'int'; return 1; }
          const b = yield* this.ev(n.r); this.lt = 'int'; return (b !== 0 && b !== undefined) ? 1 : 0;
        }
        case 'tern': { const c = yield* this.ev(n.c); return yield* this.ev(c !== 0 ? n.a : n.b); }
        case 'comma': { let v; for (const e of n.list) v = yield* this.ev(e); return v; }
        case 'cast': { const v = yield* this.ev(n.e); if (n.kind === 'ptr') return v; if (typeof v === 'object') throw new CError('แปลงพอยน์เตอร์เป็นตัวเลขไม่ได้', n.line); this.lt = n.kind === 'char' ? 'int' : n.kind; return coerce(n.kind, v); }
        case 'sizeof': {
          this.lt = 'long';
          if (n.kind) return n.kind === 'struct' ? this.structSize(n.ty) : SIZE[n.kind] || 4;
          if (n.e.k === 'id') { const c = this.find(n.e.n, n.line); if (c.isArr) return c.dims.reduce((a, b) => a * b, 1) * (SIZE[c.ek] || 4); return SIZE[c.k] || 4; }
          const sv = yield* this.ev(n.e); return SIZE[this.lt] || 4;
        }
        case 'un': {
          if (n.op === '&') {
            if (n.e.k === 'id' && !this.findOpt(n.e.n) && this.fnVal(n.e.n)) { this.lt = 'ptr'; return this.fnVal(n.e.n); }
            if (n.e.k === 'id') { const c = this.find(n.e.n, n.line); this.lt = 'ptr'; return c.isArr ? { p: 1, arr: c.v, idx: 0 } : { p: 1, cell: c }; }
            const R = yield* this.lval(n.e); this.lt = 'ptr'; return R.cell ? { p: 1, cell: R.cell } : { p: 1, arr: R.arr, idx: R.idx };
          }
          if (n.op === '*') {
            const p = yield* this.ev(n.e);
            if (p && typeof p === 'object' && p.fn) { this.lt = 'ptr'; return p; }              // *fp = ตัวฟังก์ชันเอง
            this.chk(p, n.line); return this.rget(p.cell ? { cell: p.cell } : { arr: p.arr, idx: p.idx }, n.line);
          }
          const v = yield* this.ev(n.e), t = this.lt;
          if (typeof v === 'object') { if (n.op === '!') { this.lt = 'int'; return 0; } throw new CError('ใช้ตัวดำเนินการนี้กับพอยน์เตอร์ไม่ได้', n.line); }
          if (n.op === '!') { this.lt = 'int'; return v === 0 ? 1 : 0; }
          if (n.op === '-') { this.lt = t === 'char' ? 'int' : t; return t === 'double' ? -v : (t === 'int' ? (-v) | 0 : -v); }
          if (n.op === '~') { this.lt = t; return ~v; }
          this.lt = t; return v;
        }
        case 'pre': case 'post': {
          const R = yield* this.lval(n.e), k = this.rkind(R), old = this.rget(R, n.line), d = n.op === '++' ? 1 : -1;
          let nv;
          if (k === 'ptr') { if (!old || typeof old !== 'object') throw new CError('บวก/ลบพอยน์เตอร์ NULL ไม่ได้', n.line); nv = { p: 1, arr: old.arr, idx: old.idx + d }; }
          else nv = coerce(k, old + d);
          this.rset(R, nv); this.lt = k === 'char' ? 'int' : k; return n.k === 'pre' ? nv : old;
        }
        case 'asg': {
          const R = yield* this.lval(n.l), k = this.rkind(R);
          if (n.op === '=') {
            const v = yield* this.ev(n.r);
            if (k === 'struct') { if (!v || !v.f) throw new CError('กำหนดค่า struct ต้องมาจาก struct ชนิดเดียวกัน', n.line); const nv = this.cloneStruct(v); this.rset(R, nv); this.lt = 'struct'; return nv; }
            const nv = this.assignConv(k, v, this.lt, n.line); this.rset(R, nv); this.lt = k === 'char' ? 'int' : k; return nv;
          }
          const lcur = this.rget(R, n.line), ll = this.lt; const b = yield* this.ev(n.r), lb = this.lt;
          const r = this.binop(n.op.slice(0, -1), lcur, ll, b, lb, n.line);
          const nv = this.assignConv(k, r, this.lt, n.line); this.rset(R, nv); this.lt = k === 'char' ? 'int' : k; return nv;
        }
        case 'call': return yield* this.call(n);
      }
      throw new CError('นิพจน์ที่ตัวจำลองยังไม่รองรับ: ' + n.k, n.line);
    }
    structSize(ty) { const d = this.structDefs.get(ty.s); return d ? d.fields.reduce((s, f) => s + (f.ptr ? 8 : SIZE[f.ty.b] || 4) * (f.dims.length ? f.dims.reduce((a, b) => a * this.constEval(b), 1) : 1), 0) : 4; }
    binop(op, a, la, b, lb, line) {
      const pa = typeof a === 'object' && a, pb = typeof b === 'object' && b;
      if (pa || pb) {
        if ((op === '+' || op === '-') && pa && !pb) { if (!pa.arr) { if (b === 0) { this.lt = 'ptr'; return a; } throw new CError('คำนวณกับพอยน์เตอร์ของตัวแปรเดี่ยวไม่ได้', line); } this.lt = 'ptr'; return { p: 1, arr: pa.arr, idx: pa.idx + (op === '+' ? b : -b) }; }
        if (op === '+' && pb && !pa) { this.lt = 'ptr'; return { p: 1, arr: pb.arr, idx: pb.idx + a }; }
        if (op === '-' && pa && pb) { this.lt = 'long'; return pa.idx - pb.idx; }
        if (op === '==' || op === '!=') { this.lt = 'int'; const eq = (pa && pb) ? (pa.fn || pb.fn ? pa.fn === pb.fn : pa.arr === pb.arr && pa.idx === pb.idx && pa.cell === pb.cell) : false; return (op === '==') === eq ? 1 : 0; }
        if (['<', '>', '<=', '>='].includes(op) && pa && pb) { this.lt = 'int'; const x = pa.idx, y = pb.idx; return ({ '<': x < y, '>': x > y, '<=': x <= y, '>=': x >= y })[op] ? 1 : 0; }
        throw new CError('ตัวดำเนินการนี้ใช้กับพอยน์เตอร์ไม่ได้', line);
      }
      const kd = (la === 'double' || lb === 'double') ? 'double' : (la === 'long' || lb === 'long') ? 'long' : 'int';
      let r;
      switch (op) {
        case '+': r = a + b; break;
        case '-': r = a - b; break;
        case '*': r = kd === 'int' ? Math.imul(a, b) : a * b; break;
        case '/': if (kd === 'double') r = a / b; else { if (b === 0) throw new CError('หารด้วยศูนย์ (integer division by zero) — โปรแกรมจริงจะ crash', line); r = Math.trunc(a / b); } break;
        case '%': if (kd === 'double') throw new CError('% ใช้กับ double ไม่ได้ (ใช้ fmod)', line); if (b === 0) throw new CError('หารด้วยศูนย์ (modulo by zero)', line); r = a % b; break;
        case '<': this.lt = 'int'; return a < b ? 1 : 0;
        case '>': this.lt = 'int'; return a > b ? 1 : 0;
        case '<=': this.lt = 'int'; return a <= b ? 1 : 0;
        case '>=': this.lt = 'int'; return a >= b ? 1 : 0;
        case '==': this.lt = 'int'; return a === b ? 1 : 0;
        case '!=': this.lt = 'int'; return a !== b ? 1 : 0;
        case '&': r = a & b; break; case '|': r = a | b; break; case '^': r = a ^ b; break;
        case '<<': r = a << b; break; case '>>': r = a >> b; break;
        default: throw new CError('ตัวดำเนินการที่ไม่รองรับ ' + op, line);
      }
      this.lt = kd; if (kd === 'int') r = r | 0; return r;
    }
    // ---- calls
    * call(n) {
      const args = [], ls = [];
      let via = null, user, b;
      if (n.fe || (n.n && this.findOpt(n.n) && !this.findOpt(n.n).isArr)) {       // เรียกผ่าน function pointer
        const fv = n.fe ? yield* this.ev(n.fe) : (this.findOpt(n.n).v);
        if (!fv || typeof fv !== 'object' || !fv.fn) throw new CError(`เรียกฟังก์ชันผ่านพอยน์เตอร์ที่ไม่ได้ชี้ไปที่ฟังก์ชัน (${n.n || 'นิพจน์'} เป็น NULL หรือยังไม่ได้กำหนดค่า) — เกิด Segmentation fault`, n.line);
        via = n.n || null; user = this.fns.get(fv.fn); b = BUILTIN[fv.fn];
      } else { user = this.fns.get(n.n); b = BUILTIN[n.n]; }
      for (const a of n.args) { args.push(yield* this.ev(a)); ls.push(this.lt); }
      if (user) return yield* this.callUser(user, args, ls, n.line, via);
      if (!b) throw new CError(`ไม่พบฟังก์ชัน "${n.n}" (ยังไม่ได้เขียนหรือตัวจำลองไม่รองรับ)`, n.line);
      this.lt = 'int';
      return yield* b.call(this, args, n.line, ls);
    }
    * callUser(f, args, ls, line, via) {
      if (args.length !== f.params.length) throw new CError(`เรียก ${f.name}() ด้วยอาร์กิวเมนต์ ${args.length} ตัว แต่ฟังก์ชันรับ ${f.params.length} ตัว`, line);
      if (this.frames.length > 400) throw new CError('Stack overflow — เรียกฟังก์ชันซ้อนลึกเกินไป (recursion ไม่มีจุดหยุด?)', line);
      const fr = { fn: f.name, scopes: [new Map()], callLine: line }; this.frames.push(fr);
      f.params.forEach((p, i) => { if (p.n) fr.scopes[0].set(p.n, { v: p.k === 'struct' ? this.cloneStruct(args[i]) : this.assignConv(p.k, args[i], ls[i], line), k: p.k, ty: p.ty.b }); });
      const shown = args.map(a => typeof a === 'object' && a ? (a.fn ? a.fn : '↗') : this.fmtNum(a)).join(', ');
      yield { ev: 'call', line: f.line, note: `เรียกฟังก์ชัน ${f.name}(${shown})` + (via ? ` — ผ่าน function pointer ${via}` : '') };
      let sig; try { sig = yield* this.exec(f.body); } finally { this.frames.pop(); }
      let rv = 0; this.lt = f.ret === 'void' ? 'int' : f.ret;
      if (sig && sig.t === 'ret' && sig.v !== undefined) { rv = f.ret === 'ptr' || f.ret === 'struct' ? sig.v : coerce(f.ret, sig.v); }
      if (f.name !== 'main') yield { ev: 'ret', line, note: f.ret === 'void' ? `${f.name} ทำงานเสร็จ กลับมาที่ผู้เรียก` : `${f.name} คืนค่า ${typeof rv === 'object' ? '↗' : this.fmtNum(rv)}` };
      this.lt = f.ret === 'void' ? 'int' : f.ret; return rv;
    }
    fmtNum(v) { return typeof v === 'number' ? (Number.isInteger(v) ? String(v) : String(+v.toFixed(6))) : String(v); }
    // ---- statements
    * exec(s) {
      switch (s.k) {
        case 'block': {
          const f = this.frames[this.frames.length - 1]; f.scopes.push(new Map());
          try { for (const st of s.b) { const r = yield* this.exec(st); if (r) return r; } } finally { f.scopes.pop(); }
          return;
        }
        case 'empty': return;
        case 'decl': {
          yield { ev: 'line', line: s.line };
          for (const it of s.items) { const c = yield* this.makeVar(s.ty, it); this.declare(it.n, c); }
          return;
        }
        case 'expr': yield { ev: 'line', line: s.line }; yield* this.ev(s.e); return;
        case 'ret': { yield { ev: 'line', line: s.line, note: 'return' }; let v; if (s.e) v = yield* this.ev(s.e); return { t: 'ret', v }; }
        case 'brk': yield { ev: 'line', line: s.line, note: 'break — ออกจากลูป/switch' }; return { t: 'brk' };
        case 'cont': yield { ev: 'line', line: s.line, note: 'continue — ข้ามไปรอบถัดไป' }; return { t: 'cont' };
        case 'if': {
          const c = yield* this.ev(s.cond); const t = c !== 0;
          yield { ev: 'cond', line: s.line, note: `ตรวจเงื่อนไข ( ${s.cond.txt} ) → ${t ? 'จริง ✔ เข้า if' : 'เท็จ ✘' + (s.b ? ' ไปที่ else' : ' ข้าม')}`, res: t };
          if (t) return yield* this.exec(s.a); if (s.b) return yield* this.exec(s.b); return;
        }
        case 'while': {
          for (;;) {
            const c = yield* this.ev(s.cond), t = c !== 0;
            yield { ev: 'cond', line: s.line, note: `วนซ้ำ while ( ${s.cond.txt} ) → ${t ? 'จริง ✔ ทำต่อ' : 'เท็จ ✘ ออกจากลูป'}`, res: t };
            if (!t) return;
            const r = yield* this.exec(s.body);
            if (r) { if (r.t === 'brk') return; if (r.t === 'ret') return r; }
          }
        }
        case 'do': {
          for (;;) {
            const r = yield* this.exec(s.body);
            if (r) { if (r.t === 'brk') return; if (r.t === 'ret') return r; }
            const c = yield* this.ev(s.cond), t = c !== 0;
            yield { ev: 'cond', line: s.cond.line || s.line, note: `do-while ( ${s.cond.txt} ) → ${t ? 'จริง ✔ วนต่อ' : 'เท็จ ✘ ออกจากลูป'}`, res: t };
            if (!t) return;
          }
        }
        case 'for': {
          const f = this.frames[this.frames.length - 1]; f.scopes.push(new Map());
          try {
            if (s.init) yield* this.exec(s.init);
            for (;;) {
              if (s.cond) {
                const c = yield* this.ev(s.cond), t = c !== 0;
                yield { ev: 'cond', line: s.line, note: `ตรวจเงื่อนไขลูป for ( ${s.cond.txt} ) → ${t ? 'จริง ✔ ทำตัวลูป' : 'เท็จ ✘ ออกจากลูป'}`, res: t };
                if (!t) return;
              }
              const r = yield* this.exec(s.body);
              if (r) { if (r.t === 'brk') return; if (r.t === 'ret') return r; }
              if (s.upd) { yield { ev: 'line', line: s.line, note: `ปรับตัวนับ ${s.upd.txt}` }; yield* this.ev(s.upd); }
            }
          } finally { f.scopes.pop(); }
        }
        case 'sw': {
          const v = yield* this.ev(s.e); let start = -1;
          for (let i = 0; i < s.cases.length; i++) { const c = s.cases[i]; if (c.test) { const tv = yield* this.ev(c.test); if (tv === v) { start = i; break; } } }
          if (start < 0) start = s.cases.findIndex(c => !c.test);
          yield { ev: 'cond', line: s.line, note: `switch ( ${s.e.txt} ) = ${this.fmtNum(v)} → ${start < 0 ? 'ไม่ตรงกับ case ใดเลย' : 'เข้า case ที่ตรงกัน'}` };
          if (start < 0) return;
          const f = this.frames[this.frames.length - 1]; f.scopes.push(new Map());
          try { for (let i = start; i < s.cases.length; i++) for (const st of s.cases[i].body) { const r = yield* this.exec(st); if (r) { if (r.t === 'brk') return; return r; } } } finally { f.scopes.pop(); }
          return;
        }
      }
      throw new CError('คำสั่งที่ตัวจำลองยังไม่รองรับ: ' + s.k, s.line);
    }
    * main() {
      this.frames.push({ fn: '(global)', scopes: [new Map()], callLine: 0 });
      for (const d of this.prog) if (d.k === 'decl') for (const it of d.items) { const c = yield* this.makeVar(d.ty, it); if (c.v === undefined && !c.isArr && c.k !== 'struct') c.v = 0; this.globals.set(it.n, c); }
      this.frames.pop();
      const rv = yield* this.callUser(this.fns.get('main'), [], [], 1);
      yield { ev: 'end', line: 0, note: `โปรแกรมจบ (return ${this.fmtNum(rv)})` };
    }
    // ---- สถานะสำหรับแสดงผล
    snapshot() {
      const names = new Map();
      const scan = (c, nm) => { if (c.isArr) { names.set(c.v, nm); if (c.v.length && Array.isArray(c.v[0])) c.v.forEach((r, i) => names.set(r, `${nm}[${i}]`)); } };
      this.globals.forEach((c, nm) => scan(c, nm));
      for (const fr of this.frames) for (const sc of fr.scopes) sc.forEach((c, nm) => scan(c, nm));
      const cellName = new Map();
      this.globals.forEach((c, nm) => cellName.set(c, nm)); for (const fr of this.frames) for (const sc of fr.scopes) sc.forEach((c, nm) => cellName.set(c, nm));
      const show = c => this.showCell(c, names, cellName);
      const frames = this.frames.map(fr => {
        const vars = []; for (const sc of fr.scopes) sc.forEach((c, nm) => vars.push(Object.assign({ n: nm }, show(c))));
        return { fn: fr.fn, vars };
      });
      const g = []; this.globals.forEach((c, nm) => g.push(Object.assign({ n: nm }, show(c))));
      return { frames, globals: g };
    }
    showCell(c, names, cellName) {
      if (c.isArr) return { t: 'arr', ek: c.ek, dims: c.dims, v: this.cpArr(c.v, names, cellName, 0) };
      if (c.k === 'struct') { const f = []; for (const k in c.v.f) f.push(Object.assign({ n: k }, this.showCell(c.v.f[k], names, cellName))); return { t: 'struct', s: c.v.s, fields: f }; }
      if (c.k === 'ptr') return { t: 'ptr', v: this.showPtr(c.v, names, cellName) };
      return { t: c.k, v: c.v };
    }
    cpArr(a, names, cellName, d) {
      const lim = 64; const out = [];
      for (let i = 0; i < Math.min(a.length, lim); i++) { const x = a[i]; out.push(Array.isArray(x) ? this.cpArr(x, names, cellName, d + 1) : (x && x.f ? { t: 'struct', s: x.s, fields: Object.keys(x.f).map(k => Object.assign({ n: k }, this.showCell(x.f[k], names, cellName))) } : (a.ek === 'ptr' ? this.showPtr(x, names, cellName) : x))); }
      if (a.length > lim) out.push('…'); return out;
    }
    showPtr(p, names, cellName) {
      if (!p || typeof p !== 'object') return 'NULL';
      if (p.fn) return '→ ' + p.fn + '()';
      if (p.cell) return '→ ' + (cellName.get(p.cell) || '?');
      const nm = names.get(p.arr); if (nm) return `→ ${nm}[${p.idx}]`;
      if (p.lit) return '→ "' + cstr(p, 0).slice(0, 20) + '"'; return '→ ?';
    }
    // ---- รันให้จบโดยไม่เก็บ trace (ใช้ทดสอบ)
    runAll(maxYield) {
      const g = this.main(); let n = 0; const lim = maxYield || 5e6;
      for (;;) { const r = g.next(); if (r.done) break; if (++n > lim) throw new CError('โปรแกรมรันนานเกินกำหนด (อาจเป็นลูปไม่รู้จบ)', 0); }
      return this.out;
    }
    // ---- เก็บ trace ทีละขั้น
    trace(maxSteps) {
      const steps = []; let prev = new Map(), truncated = false, error = null;
      const g = this.main();
      const mk = (e) => {
        const sn = this.snapshot(); const cur = new Map(); const ch = new Set();
        const walk = (fi, vars) => vars.forEach(v => { const key = fi + ':' + v.n, js = JSON.stringify(v); cur.set(key, js); if (prev.get(key) !== js) ch.add(key); });
        sn.frames.forEach((f, fi) => walk(fi, f.vars)); walk('g', sn.globals);
        prev = cur;
        return { line: e.line, ev: e.ev, note: e.note || '', frames: sn.frames, globals: sn.globals, out: this.out, changed: [...ch], depth: sn.frames.length };
      };
      let guard = 0;
      try {
        for (;;) {
          const r = g.next(); if (r.done) break;
          if (++guard > (this.opt.maxYield || 3e6)) throw new CError('โปรแกรมรันนานเกินกำหนด (อาจเป็นลูปไม่รู้จบ)', r.value.line);
          if (r.value.ev === 'call' && this.frames.length === 1 && false) continue;
          steps.push(mk(r.value));
          if (steps.length >= maxSteps) { truncated = true; break; }
        }
      } catch (e) {
        if (!(e instanceof CError)) throw e;
        if (e.exit) { return { steps, truncated, error: null, out: this.out }; }
        error = e;
        const last = steps[steps.length - 1];
        steps.push(Object.assign({}, last || { frames: [], globals: [], out: this.out, changed: [], depth: 0 }, { line: e.line || (last && last.line) || 0, ev: 'error', note: '⚠ ' + e.message, out: this.out, changed: [] }));
      }
      return { steps, truncated, error: error && error.message, out: this.out };
    }
  }

  // ------------------------------------------------------------------ ฟังก์ชันไลบรารี
  const num = f => function* (a) { this.lt = 'double'; return f(a[0], a[1]); };
  const readInt = (vm, long) => { const m = /^\s*([+-]?\d+)/.exec(vm.inp.slice(vm.ip)); if (!m) return null; vm.ip += m[0].length; return Number(m[1]); };
  const BUILTIN = {
    * printf(a, line) { const s = formatPrintf(cstr(a[0], line), a.slice(1), line); this.out += s; this.lt = 'int'; return s.length; },
    * puts(a, line) { this.out += cstr(a[0], line) + '\n'; return 1; },
    * putchar(a) { this.out += String.fromCharCode(a[0] & 255); return a[0]; },
    * getchar() { if (this.ip >= this.inp.length) return -1; return this.inp.charCodeAt(this.ip++); },
    * scanf(a, line) {
      const fmt = cstr(a[0], line); let ai = 1, cnt = 0; const inp = this;
      const re = /(\s+)|%(\*?)(\d*)(hh|h|ll|l|L)?(\[\^?\]?[^\]]*\]|[diuxfeEgGcs%])|(.)/g; let m;
      while ((m = re.exec(fmt))) {
        if (m[1]) { while (inp.ip < inp.inp.length && /\s/.test(inp.inp[inp.ip])) inp.ip++; continue; }
        if (m[6]) { if (inp.inp[inp.ip] === m[6]) { inp.ip++; continue; } break; }
        const conv = m[5]; let val;
        if (conv === '%') { if (inp.inp[inp.ip] === '%') { inp.ip++; continue; } break; }
        if (conv !== 'c' && conv[0] !== '[') while (inp.ip < inp.inp.length && /\s/.test(inp.inp[inp.ip])) inp.ip++;
        if (inp.ip >= inp.inp.length) { return cnt === 0 ? -1 : cnt; }
        if (conv === 'd' || conv === 'i' || conv === 'u') { const x = readInt(inp); if (x === null) break; val = x; }
        else if (conv === 'x') { const mm = /^[0-9a-fA-F]+/.exec(inp.inp.slice(inp.ip)); if (!mm) break; inp.ip += mm[0].length; val = parseInt(mm[0], 16); }
        else if (/[feEgG]/.test(conv)) { const mm = /^[+-]?(\d+\.?\d*|\.\d+)([eE][+-]?\d+)?/.exec(inp.inp.slice(inp.ip)); if (!mm) break; inp.ip += mm[0].length; val = parseFloat(mm[0]); }
        else if (conv === 'c') val = inp.inp.charCodeAt(inp.ip++);
        else if (conv[0] === '[') {
          const neg = conv[1] === '^', set = conv.slice(neg ? 2 : 1, -1), w = m[3] ? +m[3] : 1e9;
          let s = ''; while (inp.ip < inp.inp.length && set.includes(inp.inp[inp.ip]) !== neg && s.length < w) s += inp.inp[inp.ip++];
          if (!s) break; val = s;
        }
        else { let s = ''; const w = m[3] ? +m[3] : 1e9; while (inp.ip < inp.inp.length && !/\s/.test(inp.inp[inp.ip]) && s.length < w) s += inp.inp[inp.ip++]; val = s; }
        if (m[2]) continue;
        const p = a[ai++]; if (!p || typeof p !== 'object') throw new CError('scanf ต้องรับค่าด้วยที่อยู่ของตัวแปร (&x) — ลืมใส่ & หรือเปล่า?', line);
        if (conv === 's' || conv[0] === '[') { if (!p.arr) throw new CError('scanf %s ต้องส่งอาร์เรย์ char', line); if (p.idx + val.length + 1 > p.arr.length) throw new CError(`scanf %s อ่านสตริงยาว ${val.length} ตัวแต่อาร์เรย์เหลือที่ ${p.arr.length - p.idx} ช่อง — เกินขอบเขตอาร์เรย์ (buffer overflow)`, line); for (let i = 0; i < val.length; i++) p.arr[p.idx + i] = val.charCodeAt(i); p.arr[p.idx + val.length] = 0; }
        else { const R = p.cell ? { cell: p.cell } : { arr: p.arr, idx: p.idx }; if (R.arr) this.chk(R, line); this.rset(R, coerce(conv === 'c' ? 'char' : this.rkind(R), val)); }
        cnt++;
      }
      return cnt;
    },
    * fgets(a, line) {
      const p = a[0], n = a[1]; if (this.ip >= this.inp.length) return 0;
      let i = 0; while (i < n - 1 && this.ip < this.inp.length) { const c = this.inp[this.ip++]; this.chk({ arr: p.arr, idx: p.idx + i }, line); p.arr[p.idx + i++] = c.charCodeAt(0); if (c === '\n') break; }
      p.arr[p.idx + i] = 0; this.lt = 'ptr'; return p;
    },
    * sprintf(a, line) { const s = mkStr(formatPrintf(cstr(a[1], line), a.slice(2), line)); for (let i = 0; i < s.length; i++) { this.chk({ arr: a[0].arr, idx: a[0].idx + i }, line); a[0].arr[a[0].idx + i] = s[i]; } return s.length - 1; },
    * snprintf(a, line) { const s = mkStr(formatPrintf(cstr(a[2], line), a.slice(3), line)); for (let i = 0; i < Math.min(s.length, a[1]); i++) { this.chk({ arr: a[0].arr, idx: a[0].idx + i }, line); a[0].arr[a[0].idx + i] = s[i]; } return s.length - 1; },
    hypot: num((x, y) => Math.hypot(x, y)), cbrt: num(Math.cbrt),
    * strcspn(a, line) { const x = cstr(a[0], line), set = cstr(a[1], line); let i = 0; while (i < x.length && !set.includes(x[i])) i++; this.lt = 'long'; return i; },
    * strchr(a, line) { const x = cstr(a[0], line), i = x.indexOf(String.fromCharCode(a[1])); this.lt = 'ptr'; if (a[1] === 0) return { p: 1, arr: a[0].arr, idx: a[0].idx + x.length }; return i < 0 ? 0 : { p: 1, arr: a[0].arr, idx: a[0].idx + i }; },
    * strstr(a, line) { const i = cstr(a[0], line).indexOf(cstr(a[1], line)); this.lt = 'ptr'; return i < 0 ? 0 : { p: 1, arr: a[0].arr, idx: a[0].idx + i }; },
    * strtok(a, line) {
      if (a[0] && typeof a[0] === 'object') this.tokp = { arr: a[0].arr, idx: a[0].idx }; const p = this.tokp; this.lt = 'ptr'; if (!p) return 0;
      const set = cstr(a[1], line), isd = c => set.includes(String.fromCharCode(c));
      while (p.arr[p.idx] && isd(p.arr[p.idx])) p.idx++;
      if (!p.arr[p.idx]) { this.tokp = null; return 0; }
      const start = p.idx; while (p.arr[p.idx] && !isd(p.arr[p.idx])) p.idx++;
      if (p.arr[p.idx]) { p.arr[p.idx] = 0; p.idx++; } else this.tokp = null;
      return { p: 1, arr: p.arr, idx: start };
    },
    * qsort(a, line) {
      const base = a[0], n = a[1], cmp = a[3];
      if (!cmp || !cmp.fn || !this.fns.has(cmp.fn)) throw new CError('qsort ต้องรับฟังก์ชันเปรียบเทียบเป็นอาร์กิวเมนต์ที่ 4', line);
      const f = this.fns.get(cmp.fn), at = i => ({ p: 1, arr: base.arr, idx: base.idx + i });
      for (let i = 1; i < n; i++) for (let j = i; j > 0; j--) {      // insertion sort (เสถียร) เรียก comparator ทีละคู่
        const r = yield* this.callUser(f, [at(j - 1), at(j)], ['ptr', 'ptr'], line, 'compar');
        if (!(r > 0)) break;
        const t = base.arr[base.idx + j - 1]; base.arr[base.idx + j - 1] = base.arr[base.idx + j]; base.arr[base.idx + j] = t;
      }
      return 0;
    },
    * strlen(a, line) { this.lt = 'long'; return cstr(a[0], line).length; },
    * strcpy(a, line) { const s = mkStr(cstr(a[1], line)); for (let i = 0; i < s.length; i++) { this.chk({ arr: a[0].arr, idx: a[0].idx + i }, line); a[0].arr[a[0].idx + i] = s[i]; } this.lt = 'ptr'; return a[0]; },
    * strcat(a, line) { const d = cstr(a[0], line); const s = mkStr(cstr(a[1], line)); for (let i = 0; i < s.length; i++) { this.chk({ arr: a[0].arr, idx: a[0].idx + d.length + i }, line); a[0].arr[a[0].idx + d.length + i] = s[i]; } this.lt = 'ptr'; return a[0]; },
    * strcmp(a, line) { const x = cstr(a[0], line), y = cstr(a[1], line); return x < y ? -1 : x > y ? 1 : 0; },
    * strncmp(a, line) { const x = cstr(a[0], line).slice(0, a[2]), y = cstr(a[1], line).slice(0, a[2]); return x < y ? -1 : x > y ? 1 : 0; },
    * strncpy(a, line) { const s = cstr(a[1], line); for (let i = 0; i < a[2]; i++) { this.chk({ arr: a[0].arr, idx: a[0].idx + i }, line); a[0].arr[a[0].idx + i] = i < s.length ? s.charCodeAt(i) : 0; } this.lt = 'ptr'; return a[0]; },
    * abs(a) { return Math.abs(a[0]); }, * labs(a) { this.lt = 'long'; return Math.abs(a[0]); },
    * fabs(a) { this.lt = 'double'; return Math.abs(a[0]); },
    sqrt: num(x => { return Math.sqrt(x); }), pow: num((x, y) => Math.pow(x, y)), floor: num(Math.floor), ceil: num(Math.ceil), round: num(x => Math.sign(x) * Math.round(Math.abs(x))),
    sin: num(Math.sin), cos: num(Math.cos), tan: num(Math.tan), atan: num(Math.atan), atan2: num(Math.atan2), exp: num(Math.exp), log: num(Math.log), log10: num(Math.log10), fmod: num((x, y) => x % y), asin: num(Math.asin), acos: num(Math.acos),
    * toupper(a) { return a[0] >= 97 && a[0] <= 122 ? a[0] - 32 : a[0]; }, * tolower(a) { return a[0] >= 65 && a[0] <= 90 ? a[0] + 32 : a[0]; },
    * isalpha(a) { return /[A-Za-z]/.test(String.fromCharCode(a[0])) ? 1 : 0; }, * isdigit(a) { return a[0] >= 48 && a[0] <= 57 ? 1 : 0; },
    * isupper(a) { return a[0] >= 65 && a[0] <= 90 ? 1 : 0; }, * islower(a) { return a[0] >= 97 && a[0] <= 122 ? 1 : 0; },
    * isspace(a) { return [32, 9, 10, 11, 12, 13].includes(a[0]) ? 1 : 0; }, * isalnum(a) { return /[A-Za-z0-9]/.test(String.fromCharCode(a[0])) ? 1 : 0; },
    * ispunct(a) { return /[!-\/:-@\[-`{-~]/.test(String.fromCharCode(a[0])) ? 1 : 0; },
    * atoi(a, line) { return parseInt(cstr(a[0], line), 10) || 0; }, * atof(a, line) { this.lt = 'double'; return parseFloat(cstr(a[0], line)) || 0; },
    * rand() { this.rseed = (this.rseed * 1103515245 + 12345) & 0x7fffffff; return this.rseed; }, * srand(a) { this.rseed = a[0]; return 0; },
    * exit(a) { const e = new CError('exit(' + a[0] + ') — โปรแกรมจบการทำงาน', 0); e.exit = true; throw e; },
    * time() { this.lt = 'long'; return 0; },
  };

  const api = { VM, CError, parse: src => new Parser(src).parseProgram(), run(src, input, max) { return new VM(src, input).runAll(max); } };
  if (typeof module !== 'undefined' && module.exports) module.exports = api; else root.CVM = api;
})(typeof self !== 'undefined' ? self : this);
