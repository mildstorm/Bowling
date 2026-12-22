// Z80 CPU core (documented instructions + common undocumented ones: IXH/IXL, SLL, DDCB copies).
// Usage: const cpu = new Z80({read(a), write(a, v), input(port), output(port, v)}); cycles = cpu.step();
(function (root) {
  "use strict";
  const FC = 1, FN = 2, FPV = 4, F3 = 8, FH = 16, F5 = 32, FZ = 64, FS = 128;
  const SZ = new Uint8Array(256), SZP = new Uint8Array(256);
  for (let i = 0; i < 256; i++) {
    const s = (i & 0xa8) | (i ? 0 : FZ);
    let p = i; p ^= p >> 4; p ^= p >> 2; p ^= p >> 1;
    SZ[i] = s; SZP[i] = s | (p & 1 ? 0 : FPV);
  }
  // base T-states of unprefixed opcodes (conditional ops: not-taken value)
  const CYC = new Uint8Array(256);
  const X0 = [4,10,7,6,4,4,7,4, 4,11,7,6,4,4,7,4, 8,10,7,6,4,4,7,4, 12,11,7,6,4,4,7,4,
              7,10,16,6,4,4,7,4, 7,11,16,6,4,4,7,4, 7,10,13,6,11,11,10,4, 7,11,13,6,4,4,7,4];
  const X3 = [5,10,10,10,10,11,7,11, 5,10,10,0,10,17,7,11, 5,10,10,11,10,11,7,11, 5,4,10,11,10,0,7,11,
              5,10,10,19,10,11,7,11, 5,4,10,4,10,0,7,11, 5,10,10,4,10,11,7,11, 5,6,10,4,10,0,7,11];
  for (let o = 0; o < 64; o++) { CYC[o] = X0[o]; CYC[192 + o] = X3[o]; }
  for (let o = 64; o < 192; o++) CYC[o] = ((o & 7) === 6 || (o >= 0x70 && o < 0x78)) ? 7 : 4;
  CYC[0x76] = 4;

  class Z80 {
    constructor(bus) {
      this.bus = bus;
      this.reset();
    }
    reset() {
      this.a = 0xff; this.f = 0xff; this.b = this.c = this.d = this.e = this.h = this.l = 0;
      this.a_ = this.f_ = this.b_ = this.c_ = this.d_ = this.e_ = this.h_ = this.l_ = 0;
      this.ix = this.iy = 0xffff; this.sp = 0xffff; this.pc = 0;
      this.i = 0; this.r = 0; this.iff1 = this.iff2 = 0; this.im = 0; this.halted = false;
      this.cycles = 0;
    }
    // ---- memory helpers
    rd(a) { return this.bus.read(a & 0xffff); }
    wr(a, v) { this.bus.write(a & 0xffff, v & 0xff); }
    fetch() { const v = this.rd(this.pc); this.pc = (this.pc + 1) & 0xffff; return v; }
    fetch16() { const lo = this.fetch(); return lo | (this.fetch() << 8); }
    rd16(a) { return this.rd(a) | (this.rd(a + 1) << 8); }
    wr16(a, v) { this.wr(a, v); this.wr(a + 1, v >> 8); }
    push(v) { this.sp = (this.sp - 1) & 0xffff; this.wr(this.sp, v >> 8); this.sp = (this.sp - 1) & 0xffff; this.wr(this.sp, v); }
    pop() { const v = this.rd16(this.sp); this.sp = (this.sp + 2) & 0xffff; return v; }
    // ---- register pairs
    get bc() { return (this.b << 8) | this.c; } set bc(v) { this.b = (v >> 8) & 255; this.c = v & 255; }
    get de() { return (this.d << 8) | this.e; } set de(v) { this.d = (v >> 8) & 255; this.e = v & 255; }
    get hl() { return (this.h << 8) | this.l; } set hl(v) { this.h = (v >> 8) & 255; this.l = v & 255; }
    get af() { return (this.a << 8) | this.f; } set af(v) { this.a = (v >> 8) & 255; this.f = v & 255; }
    // index-aware HL (idx: 0 = HL, 1 = IX, 2 = IY)
    getXY() { return this.idx === 0 ? this.hl : this.idx === 1 ? this.ix : this.iy; }
    setXY(v) { v &= 0xffff; if (this.idx === 0) this.hl = v; else if (this.idx === 1) this.ix = v; else this.iy = v; }
    getRP(p) { return p === 0 ? this.bc : p === 1 ? this.de : p === 2 ? this.getXY() : this.sp; }
    setRP(p, v) { v &= 0xffff; if (p === 0) this.bc = v; else if (p === 1) this.de = v; else if (p === 2) this.setXY(v); else this.sp = v; }
    getRP2(p) { return p === 3 ? this.af : this.getRP(p); }
    setRP2(p, v) { if (p === 3) this.af = v & 0xffff; else this.setRP(p, v); }
    // address of (HL) / (IX+d) - fetches displacement once
    memAddr() {
      if (this.idx === 0) return this.hl;
      const d = this.fetch(); this.extra += 8;
      return ((this.idx === 1 ? this.ix : this.iy) + (d << 24 >> 24)) & 0xffff;
    }
    // 8-bit register r (0 B,1 C,2 D,3 E,4 H,5 L,7 A); plain = ignore IX/IY substitution
    getR(r, plain) {
      switch (r) {
        case 0: return this.b; case 1: return this.c; case 2: return this.d; case 3: return this.e;
        case 4: return plain || this.idx === 0 ? this.h : ((this.idx === 1 ? this.ix : this.iy) >> 8);
        case 5: return plain || this.idx === 0 ? this.l : ((this.idx === 1 ? this.ix : this.iy) & 255);
        case 7: return this.a;
      }
    }
    setR(r, v, plain) {
      v &= 255;
      switch (r) {
        case 0: this.b = v; break; case 1: this.c = v; break; case 2: this.d = v; break; case 3: this.e = v; break;
        case 4: if (plain || this.idx === 0) this.h = v; else if (this.idx === 1) this.ix = (this.ix & 255) | (v << 8); else this.iy = (this.iy & 255) | (v << 8); break;
        case 5: if (plain || this.idx === 0) this.l = v; else if (this.idx === 1) this.ix = (this.ix & 0xff00) | v; else this.iy = (this.iy & 0xff00) | v; break;
        case 7: this.a = v; break;
      }
    }
    cond(y) {
      const f = this.f;
      switch (y) {
        case 0: return !(f & FZ); case 1: return !!(f & FZ); case 2: return !(f & FC); case 3: return !!(f & FC);
        case 4: return !(f & FPV); case 5: return !!(f & FPV); case 6: return !(f & FS); default: return !!(f & FS);
      }
    }
    // ---- ALU
    add8(v, c) {
      const a = this.a, r = a + v + c;
      this.f = SZ[r & 255] | ((r >> 8) & 1) | ((a ^ v ^ r) & FH) | ((((v ^ a ^ 0x80) & (v ^ r)) & 0x80) >> 5);
      this.a = r & 255;
    }
    sub8(v, c, store) {
      const a = this.a, r = a - v - c;
      let f = SZ[r & 255] | ((r >> 8) & 1) | FN | ((a ^ v ^ r) & FH) | ((((v ^ a) & (a ^ r)) & 0x80) >> 5);
      if (store) this.a = r & 255; else f = (f & ~0x28) | (v & 0x28);
      this.f = f;
    }
    alu(y, v) {
      switch (y) {
        case 0: this.add8(v, 0); break;
        case 1: this.add8(v, this.f & FC); break;
        case 2: this.sub8(v, 0, true); break;
        case 3: this.sub8(v, this.f & FC, true); break;
        case 4: this.a &= v; this.f = SZP[this.a] | FH; break;
        case 5: this.a ^= v; this.f = SZP[this.a]; break;
        case 6: this.a |= v; this.f = SZP[this.a]; break;
        case 7: this.sub8(v, 0, false); break;
      }
    }
    inc8(v) { const r = (v + 1) & 255; this.f = (this.f & FC) | SZ[r] | (r === 0x80 ? FPV : 0) | ((r & 15) === 0 ? FH : 0); return r; }
    dec8(v) { const r = (v - 1) & 255; this.f = (this.f & FC) | SZ[r] | FN | (v === 0x80 ? FPV : 0) | ((v & 15) === 0 ? FH : 0); return r; }
    add16(a, b) {
      const r = a + b;
      this.f = (this.f & (FS | FZ | FPV)) | ((r >> 16) & 1) | (((a ^ b ^ r) >> 8) & FH) | ((r >> 8) & 0x28);
      return r & 0xffff;
    }
    adc16(v) {
      const hl = this.hl, r = hl + v + (this.f & FC);
      this.f = ((r >> 16) & 1) | (((hl ^ v ^ r) >> 8) & FH) | ((((v ^ hl ^ 0x8000) & (v ^ r)) & 0x8000) >> 13) | ((r >> 8) & 0xa8) | ((r & 0xffff) ? 0 : FZ);
      this.hl = r & 0xffff;
    }
    sbc16(v) {
      const hl = this.hl, r = hl - v - (this.f & FC);
      this.f = FN | ((r >> 16) & 1) | (((hl ^ v ^ r) >> 8) & FH) | ((((v ^ hl) & (hl ^ r)) & 0x8000) >> 13) | ((r >> 8) & 0xa8) | ((r & 0xffff) ? 0 : FZ);
      this.hl = r & 0xffff;
    }
    rot(y, v) {
      let c;
      switch (y) {
        case 0: c = v >> 7; v = ((v << 1) | c) & 255; break;
        case 1: c = v & 1; v = (v >> 1) | (c << 7); break;
        case 2: c = v >> 7; v = ((v << 1) | (this.f & FC)) & 255; break;
        case 3: c = v & 1; v = (v >> 1) | ((this.f & FC) << 7); break;
        case 4: c = v >> 7; v = (v << 1) & 255; break;
        case 5: c = v & 1; v = (v >> 1) | (v & 0x80); break;
        case 6: c = v >> 7; v = ((v << 1) | 1) & 255; break;
        default: c = v & 1; v = v >> 1; break;
      }
      this.f = SZP[v] | c;
      return v;
    }
    // ---- execution
    step() {
      if (this.halted) { this.cycles += 4; return 4; }
      this.idx = 0; this.extra = 0;
      let op = this.fetch(), t = 0;
      this.r = (this.r & 0x80) | ((this.r + 1) & 0x7f);
      while (op === 0xdd || op === 0xfd) {      // index prefixes
        this.idx = op === 0xdd ? 1 : 2; t += 4;
        op = this.fetch(); this.r = (this.r & 0x80) | ((this.r + 1) & 0x7f);
      }
      if (op === 0xcb) t += this.execCB();
      else if (op === 0xed) { this.idx = 0; t += this.execED(); }
      else t += this.execMain(op);
      t += this.extra;
      this.cycles += t;
      return t;
    }
    execMain(op) {
      const x = op >> 6, y = (op >> 3) & 7, z = op & 7, p = y >> 1, q = y & 1;
      let t = CYC[op];
      if (x === 1) {
        if (op === 0x76) { this.halted = true; return t; }
        if (z === 6) this.setR(y, this.rd(this.memAddr()), true);
        else if (y === 6) this.wr(this.memAddr(), this.getR(z, true));
        else this.setR(y, this.getR(z));
        return t;
      }
      if (x === 2) { this.alu(y, z === 6 ? this.rd(this.memAddr()) : this.getR(z)); return t; }
      if (x === 0) {
        switch (z) {
          case 0:
            if (y === 0) {}
            else if (y === 1) { let v = this.a; this.a = this.a_; this.a_ = v; v = this.f; this.f = this.f_; this.f_ = v; }
            else if (y === 2) { const d = this.fetch(); this.b = (this.b - 1) & 255; if (this.b) { this.pc = (this.pc + (d << 24 >> 24)) & 0xffff; t += 5; } }
            else if (y === 3) { const d = this.fetch(); this.pc = (this.pc + (d << 24 >> 24)) & 0xffff; }
            else { const d = this.fetch(); if (this.cond(y - 4)) { this.pc = (this.pc + (d << 24 >> 24)) & 0xffff; t += 5; } }
            break;
          case 1:
            if (q === 0) this.setRP(p, this.fetch16());
            else this.setXY(this.add16(this.getXY(), this.getRP(p)));
            break;
          case 2:
            if (q === 0) {
              if (p === 0) this.wr(this.bc, this.a); else if (p === 1) this.wr(this.de, this.a);
              else if (p === 2) this.wr16(this.fetch16(), this.getXY()); else this.wr(this.fetch16(), this.a);
            } else {
              if (p === 0) this.a = this.rd(this.bc); else if (p === 1) this.a = this.rd(this.de);
              else if (p === 2) this.setXY(this.rd16(this.fetch16())); else this.a = this.rd(this.fetch16());
            }
            break;
          case 3: this.setRP(p, this.getRP(p) + (q ? -1 : 1)); break;
          case 4: case 5: {
            const f = z === 4 ? this.inc8.bind(this) : this.dec8.bind(this);
            if (y === 6) { const a = this.memAddr(); this.wr(a, f(this.rd(a))); }
            else this.setR(y, f(this.getR(y)));
            break;
          }
          case 6:
            if (y === 6) { const a = this.memAddr(); this.wr(a, this.fetch()); this.extra -= this.idx ? 3 : 0; }
            else this.setR(y, this.fetch());
            break;
          case 7: {
            const a = this.a, f = this.f & (FS | FZ | FPV);
            switch (y) {
              case 0: this.a = ((a << 1) | (a >> 7)) & 255; this.f = f | (a >> 7) | (this.a & 0x28); break;
              case 1: this.a = (a >> 1) | ((a & 1) << 7); this.f = f | (a & 1) | (this.a & 0x28); break;
              case 2: this.a = ((a << 1) | (this.f & FC)) & 255; this.f = f | (a >> 7) | (this.a & 0x28); break;
              case 3: this.a = (a >> 1) | ((this.f & FC) << 7); this.f = f | (a & 1) | (this.a & 0x28); break;
              case 4: {
                let c = this.f & FC, h = this.f & FH, n = this.f & FN, adj = 0, hn;
                if (h || (a & 15) > 9) adj = 6;
                if (c || a > 0x99) { adj |= 0x60; c = 1; }
                if (n) { hn = h && (a & 15) < 6; this.a = (a - adj) & 255; }
                else { hn = (a & 15) > 9; this.a = (a + adj) & 255; }
                this.f = SZP[this.a] | (c ? FC : 0) | n | (hn ? FH : 0);
                break;
              }
              case 5: this.a = a ^ 255; this.f = (this.f & (FS | FZ | FPV | FC)) | FH | FN | (this.a & 0x28); break;
              case 6: this.f = f | FC | (a & 0x28); break;
              case 7: this.f = f | ((this.f & FC) ? FH : FC) | (a & 0x28); break;
            }
            break;
          }
        }
        return t;
      }
      // x === 3
      switch (z) {
        case 0: if (this.cond(y)) { this.pc = this.pop(); t += 6; } break;
        case 1:
          if (q === 0) this.setRP2(p, this.pop());
          else if (p === 0) this.pc = this.pop();
          else if (p === 1) {
            let v;
            v = this.b; this.b = this.b_; this.b_ = v; v = this.c; this.c = this.c_; this.c_ = v;
            v = this.d; this.d = this.d_; this.d_ = v; v = this.e; this.e = this.e_; this.e_ = v;
            v = this.h; this.h = this.h_; this.h_ = v; v = this.l; this.l = this.l_; this.l_ = v;
          } else if (p === 2) this.pc = this.getXY();
          else this.sp = this.getXY();
          break;
        case 2: { const a = this.fetch16(); if (this.cond(y)) this.pc = a; break; }
        case 3:
          switch (y) {
            case 0: this.pc = this.fetch16(); break;
            case 2: { const n = this.fetch(); this.bus.output((this.a << 8) | n, this.a); break; }
            case 3: { const n = this.fetch(); this.a = this.bus.input((this.a << 8) | n) & 255; break; }
            case 4: { const v = this.rd16(this.sp); this.wr16(this.sp, this.getXY()); this.setXY(v); break; }
            case 5: { const v = this.de; this.de = this.hl; this.hl = v; break; }
            case 6: this.iff1 = this.iff2 = 0; break;
            case 7: this.iff1 = this.iff2 = 1; break;
          }
          break;
        case 4: { const a = this.fetch16(); if (this.cond(y)) { this.push(this.pc); this.pc = a; t += 7; } break; }
        case 5:
          if (q === 0) this.push(this.getRP2(p));
          else { const a = this.fetch16(); this.push(this.pc); this.pc = a; }
          break;
        case 6: this.alu(y, this.fetch()); break;
        case 7: this.push(this.pc); this.pc = y * 8; break;
      }
      return t;
    }
    execCB() {
      let addr, op, t;
      if (this.idx) {               // DD CB d op
        const d = this.fetch(); op = this.fetch();
        addr = ((this.idx === 1 ? this.ix : this.iy) + (d << 24 >> 24)) & 0xffff;
        t = ((op >> 6) === 1) ? 16 : 19;
      } else {
        op = this.fetch(); this.r = (this.r & 0x80) | ((this.r + 1) & 0x7f);
        addr = this.hl;
        t = (op & 7) === 6 ? (((op >> 6) === 1) ? 12 : 15) : 8;
      }
      const x = op >> 6, y = (op >> 3) & 7, z = op & 7;
      const useMem = this.idx || z === 6;
      const v = useMem ? this.rd(addr) : this.getR(z, true);
      let r;
      if (x === 0) r = this.rot(y, v);
      else if (x === 1) {
        const m = v & (1 << y);
        this.f = (this.f & FC) | FH | (m ? (m & FS) : (FZ | FPV)) | (v & 0x28);
        return t;
      } else if (x === 2) r = v & ~(1 << y);
      else r = v | (1 << y);
      if (useMem) { this.wr(addr, r); if (this.idx && z !== 6) this.setR(z, r, true); }
      else this.setR(z, r, true);
      return t;
    }
    execED() {
      const op = this.fetch(); this.r = (this.r & 0x80) | ((this.r + 1) & 0x7f);
      const x = op >> 6, y = (op >> 3) & 7, z = op & 7, p = y >> 1, q = y & 1;
      if (x === 1) {
        switch (z) {
          case 0: { const v = this.bus.input(this.bc) & 255; if (y !== 6) this.setR(y, v); this.f = (this.f & FC) | SZP[v]; return 12; }
          case 1: this.bus.output(this.bc, y === 6 ? 0 : this.getR(y)); return 12;
          case 2: if (q === 0) this.sbc16(this.getRP(p)); else this.adc16(this.getRP(p)); return 15;
          case 3: { const a = this.fetch16(); if (q === 0) this.wr16(a, this.getRP(p)); else this.setRP(p, this.rd16(a)); return 20; }
          case 4: { const v = this.a; this.a = 0; this.sub8(v, 0, true); return 8; }
          case 5: this.pc = this.pop(); this.iff1 = this.iff2; return 14;
          case 6: this.im = [0, 0, 1, 2][y & 3]; return 8;
          case 7:
            switch (y) {
              case 0: this.i = this.a; return 9;
              case 1: this.r = this.a; return 9;
              case 2: this.a = this.i; this.f = (this.f & FC) | SZ[this.a] | (this.iff2 ? FPV : 0); return 9;
              case 3: this.a = this.r; this.f = (this.f & FC) | SZ[this.a] | (this.iff2 ? FPV : 0); return 9;
              case 4: { const m = this.rd(this.hl); this.wr(this.hl, (this.a << 4) | (m >> 4)); this.a = (this.a & 0xf0) | (m & 15); this.f = (this.f & FC) | SZP[this.a]; return 18; }
              case 5: { const m = this.rd(this.hl); this.wr(this.hl, (m << 4) | (this.a & 15)); this.a = (this.a & 0xf0) | (m >> 4); this.f = (this.f & FC) | SZP[this.a]; return 18; }
              default: return 8;
            }
        }
      }
      if (x === 2 && y >= 4 && z <= 3) {
        const dir = (y & 1) ? -1 : 1, rep = y >= 6;
        let t = 16;
        if (z === 0) {            // LDI/LDD/LDIR/LDDR
          const v = this.rd(this.hl); this.wr(this.de, v);
          this.hl = this.hl + dir; this.de = this.de + dir; this.bc = this.bc - 1;
          const n = v + this.a;
          this.f = (this.f & (FS | FZ | FC)) | (this.bc ? FPV : 0) | (n & F3) | ((n & 2) << 4);
          if (rep && this.bc) { this.pc = (this.pc - 2) & 0xffff; t += 5; }
        } else if (z === 1) {     // CPI/CPD/CPIR/CPDR
          const v = this.rd(this.hl), r = (this.a - v) & 255, h = (this.a ^ v ^ r) & FH;
          this.hl = this.hl + dir; this.bc = this.bc - 1;
          const n = r - (h ? 1 : 0);
          this.f = (this.f & FC) | (SZ[r] & ~0x28) | h | FN | (this.bc ? FPV : 0) | (n & F3) | ((n & 2) << 4);
          if (rep && this.bc && r) { this.pc = (this.pc - 2) & 0xffff; t += 5; }
        } else if (z === 2) {     // INI/IND/INIR/INDR
          const v = this.bus.input(this.bc) & 255; this.wr(this.hl, v);
          this.hl = this.hl + dir; this.b = (this.b - 1) & 255;
          this.f = SZ[this.b] | FN | (this.f & FC);
          if (rep && this.b) { this.pc = (this.pc - 2) & 0xffff; t += 5; }
        } else {                  // OUTI/OUTD/OTIR/OTDR
          const v = this.rd(this.hl); this.b = (this.b - 1) & 255; this.bus.output(this.bc, v);
          this.hl = this.hl + dir;
          this.f = SZ[this.b] | FN | (this.f & FC);
          if (rep && this.b) { this.pc = (this.pc - 2) & 0xffff; t += 5; }
        }
        return t;
      }
      return 8;                   // ED NOPs
    }
  }
  if (typeof module !== "undefined" && module.exports) module.exports = Z80; else root.Z80 = Z80;
})(this);
