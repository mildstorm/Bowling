// SEMI AUTOCOM billiards system main board (Z80 + MC6845 + RP5C01), as worked out in docs/io_map.md.
//
// Memory (IC6 74LS139, A15/A14):
//   0000-3FFF ROM-B 27128          4000-7FFF work RAM 8K (6000 = mirror), battery backed
//   8000-BFFF video RAM window: 8000-81FF (A8 = window bit), bank (VRAM A9-A10) chosen by reading C000/C004/C008/C00C
//   C000 write: MC6845 address reg, C001 write: data reg     D000-D00F: RP5C01 (4-bit)
//   E000 read: toggle the speaker                              F000 write: keypad row latch (low 4 bits)
// I/O (IC7 74LS138, A0-A2 + /IORQ only):
//   00 keypad columns (bit0-3, 0 = pressed)   01-03 table switches (0 = on)   04-06 call buttons (0 = pressed)
(function (root) {
  "use strict";
  const Z80 = typeof module !== "undefined" && module.exports ? require("./z80.js") : root.Z80;

  // keypad matrix: F000 row (bit = 0 selects) x port 00 bit
  const KEYMAP = [["7", "4", "1", "B"], ["8", "5", "2", "0"], ["9", "6", "3", "E"], ["F", "G", null, null]];

  class RP5C01 {
    constructor() {
      this.mode = 0; this.h24 = 1; this.leap = 0;
      this.alarm = new Uint8Array(13); this.ram = new Uint8Array(26);
      this.d = new Uint8Array(13);          // s1 s10 m1 m10 h1 h10 wd D1 D10 M1 M10 Y1 Y10
      this.fromDate(new Date());
      this.last = Date.now();
    }
    fromDate(t) {
      const v = [t.getSeconds(), t.getMinutes(), t.getHours()], d = this.d;
      for (let i = 0; i < 3; i++) { d[i * 2] = v[i] % 10; d[i * 2 + 1] = (v[i] / 10) | 0; }
      d[6] = t.getDay();
      const dm = [t.getDate(), t.getMonth() + 1, t.getFullYear() % 100];
      for (let i = 0; i < 3; i++) { d[7 + i * 2] = dm[i] % 10; d[8 + i * 2] = (dm[i] / 10) | 0; }
    }
    toDate() {
      const d = this.d, s = d[1] * 10 + d[0], m = d[3] * 10 + d[2], h = d[5] * 10 + d[4];
      const D = d[8] * 10 + d[7], M = d[10] * 10 + d[9], Y = 2000 + d[12] * 10 + d[11];
      if (s > 59 || m > 59 || h > 23 || D < 1 || D > 31 || M < 1 || M > 12) return null;
      return new Date(Y, M - 1, D, h, m, s);
    }
    addSeconds(n) { const t = this.toDate(); if (t) this.fromDate(new Date(t.getTime() + n * 1000)); }
    tick() {
      const el = Math.floor((Date.now() - this.last) / 1000);
      if (el > 0) { this.last += el * 1000; this.addSeconds(el); }
    }
    read(r) {
      if (r === 13) return 0xf0 | this.mode;
      if (r > 13) return 0xff;
      const bank = this.mode & 3;
      if (bank === 0) { this.tick(); return 0xf0 | this.d[r]; }
      if (bank === 1) return 0xf0 | (r === 10 ? this.h24 : r === 11 ? this.leap : this.alarm[r]);
      return 0xf0 | this.ram[(bank - 2) * 13 + r];
    }
    write(r, v) {
      v &= 15;
      if (r === 13) { this.mode = v; return; }
      if (r > 13) return;                   // test / reset registers
      const bank = this.mode & 3;
      if (bank === 0) { this.tick(); this.d[r] = v; }
      else if (bank === 1) { if (r === 10) this.h24 = v & 1; else if (r === 11) this.leap = v & 3; else this.alarm[r] = v; }
      else this.ram[(bank - 2) * 13 + r] = v;
    }
  }

  class Board {
    constructor(romB, romA) {
      this.rom = new Uint8Array(16384); this.rom.set(romB.subarray(0, 16384));
      this.font = romA;
      this.ram = new Uint8Array(8192);
      this.vram = new Uint8Array(2048);
      this.crtc = new Uint8Array(18); this.crtcAddr = 0;
      this.bank = 0;
      this.kbdRow = 0x0f;
      this.keys = new Set();
      this.switches = new Uint8Array(18);   // 1 = table switch on
      this.buttons = new Uint8Array(18);    // 1 = call button held
      this.rtc = new RP5C01();
      this.toggles = [];                    // CPU cycle of each speaker toggle
      this.dirty = true;
      this.clock = 17430000 / 4;            // 17.430 MHz crystal / 4 (estimate)
      this.cpu = new Z80(this);
    }
    reset() { this.cpu.reset(); this.kbdRow = 0x0f; this.dirty = true; }
    read(a) {
      switch (a >> 14) {
        case 0: return this.rom[a];
        case 1: return this.ram[a & 0x1fff];
        case 2: return this.vram[(this.bank << 9) | (a & 0x1ff)];
        default:
          switch ((a >> 12) & 3) {
            case 0: this.bank = (a >> 2) & 3; return 0xff;
            case 1: return this.rtc.read(a & 15);
            case 2: this.toggles.push(this.cpu.cycles); return 0xff;
            default: return 0xff;
          }
      }
    }
    write(a, v) {
      switch (a >> 14) {
        case 0: return;
        case 1: this.ram[a & 0x1fff] = v; return;
        case 2: this.vram[(this.bank << 9) | (a & 0x1ff)] = v; this.dirty = true; return;
        default:
          switch ((a >> 12) & 3) {
            case 0: if (a & 1) { if (this.crtcAddr < 18) this.crtc[this.crtcAddr] = v; this.dirty = true; } else this.crtcAddr = v & 31; return;
            case 1: this.rtc.write(a & 15, v); return;
            case 3: this.kbdRow = v & 15; return;
          }
      }
    }
    input(port) {
      const p = port & 7;
      if (p === 0) {
        let cols = 0x0f;
        for (let r = 0; r < 4; r++) {
          if (this.kbdRow & (1 << r)) continue;
          for (let c = 0; c < 4; c++) if (KEYMAP[r][c] && this.keys.has(KEYMAP[r][c])) cols &= ~(1 << c);
        }
        return 0xf0 | cols;
      }
      if (p === 7) return 0xff;
      const src = p <= 3 ? this.switches : this.buttons, base = ((p - 1) % 3) * 8;
      let v = 0xff;
      for (let b = 0; b < 8; b++) if (base + b < 18 && src[base + b]) v &= ~(1 << b);
      return v;
    }
    output() {}                             // the ROM has no OUT instruction
    run(cycles) {
      const end = this.cpu.cycles + cycles, cpu = this.cpu;
      while (cpu.cycles < end) cpu.step();
    }
    // text of the visible screen (for tests): rows of character codes
    screenCodes() {
      const c = this.crtc, cols = c[1], rows = c[6], start = (c[12] << 8) | c[13], out = [];
      for (let r = 0; r < rows; r++) {
        const row = [];
        for (let x = 0; x < cols; x++) row.push(this.vram[(start + r * cols + x) & 0x7ff]);
        out.push(row);
      }
      return out;
    }
  }
  Board.KEYMAP = KEYMAP;
  if (typeof module !== "undefined" && module.exports) module.exports = Board; else root.Board = Board;
})(this);
