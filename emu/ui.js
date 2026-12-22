// Browser front end: CRT canvas, keypad, 18 table switches, call buttons, speaker, battery RAM.
(function () {
  "use strict";
  const b64 = (s) => Uint8Array.from(atob(s), (c) => c.charCodeAt(0));
  const board = new Board(b64(ROM_B), b64(ROM_A));
  const RAM_KEY = "semiautocom-ram";
  try { const s = localStorage.getItem(RAM_KEY); if (s) board.ram.set(b64(s)); } catch (e) {}
  const saveRam = () => { try { localStorage.setItem(RAM_KEY, btoa(String.fromCharCode(...board.ram))); } catch (e) {} };

  // ---------- screen (same look as tools/crt.py: dots as stored, 4:3, pale yellow on grey-green)
  const SX = 2, LINES = 210, W = 640 * SX, H = 960;
  const cv = document.getElementById("crt"), ctx = cv.getContext("2d");
  cv.width = W; cv.height = H;
  const glow = document.createElement("canvas"); glow.width = W; glow.height = H;
  const gctx = glow.getContext("2d");
  const img = ctx.createImageData(W, H), px = new Uint32Array(img.data.buffer);
  const rgb = (r, g, b) => (255 << 24) | (b << 16) | (g << 8) | r;
  const BG = rgb(34, 40, 38), FG = rgb(246, 246, 226), GAP = rgb(211, 208, 172);
  const y0 = [], y1 = [];
  for (let s = 0; s <= LINES; s++) y0.push(Math.round(s * H / LINES));
  for (let s = 0; s < LINES; s++) y1.push(y0[s + 1]);
  let fields = 0, lastBlink = -1;

  function render() {
    const c = board.crtc, cols = c[1] || 80, rows = c[6] || 21, rl = (c[9] & 31) + 1;
    const start = (c[12] << 8) | c[13], curs = ((c[14] << 8) | c[15]) & 0x7ff;
    const cs = c[10] & 31, ce = c[11] & 31, bm = (c[10] >> 5) & 3;
    const blinkOn = bm === 0 ? true : bm === 1 ? false : ((fields >> (bm === 2 ? 3 : 4)) & 1) === 0;
    px.fill(BG);
    const font = board.font, vram = board.vram;
    for (let r = 0; r < rows; r++) {
      for (let ln = 0; ln < rl; ln++) {
        const sl = r * rl + ln;
        if (sl >= LINES) break;
        const ya = y0[sl], yb = y1[sl];
        for (let x = 0; x < cols && x < 80; x++) {
          const ma = (start + r * cols + x) & 0x7ff;
          let bits = ln < 16 ? font[vram[ma] * 16 + ln] : 0;
          if (ma === curs && blinkOn && ln >= cs && ln <= ce) bits = 0xff;
          if (!bits) continue;
          for (let d = 0; d < 8; d++) {
            if (!(bits & (0x80 >> d))) continue;
            const xo = (x * 8 + d) * SX;
            for (let yy = ya; yy < yb; yy++) {
              const col = yy === yb - 1 ? GAP : FG, o = yy * W + xo;
              for (let k = 0; k < SX; k++) px[o + k] = col;
            }
          }
        }
      }
    }
    ctx.putImageData(img, 0, 0);
    // faint glow, like the phosphor in the photo
    gctx.clearRect(0, 0, W, H); gctx.filter = "blur(2px)"; gctx.drawImage(cv, 0, 0);
    ctx.globalCompositeOperation = "lighter"; ctx.globalAlpha = 0.22; ctx.drawImage(glow, 0, 0);
    ctx.globalCompositeOperation = "source-over"; ctx.globalAlpha = 1;
  }

  // ---------- speaker: E000 reads toggle a square wave
  let audio = null, nextT = 0, level = 0;
  const soundBox = document.getElementById("sound");
  function ensureAudio() {
    if (!audio && soundBox.checked) { try { audio = new AudioContext(); } catch (e) {} }
    if (audio && audio.state === "suspended") audio.resume();
  }
  function playToggles(t0, t1) {
    const tg = board.toggles; board.toggles = [];
    if (!audio || !soundBox.checked || !tg.length) return;
    const sr = audio.sampleRate, dur = (t1 - t0) / board.clock, n = Math.max(1, Math.ceil(dur * sr));
    const buf = audio.createBuffer(1, n, sr), d = buf.getChannelData(0);
    let i = 0, lv = level;
    for (const t of tg) {
      const e = Math.min(n, Math.floor((t - t0) / board.clock * sr));
      for (; i < e; i++) d[i] = lv ? 0.12 : -0.12;
      lv ^= 1;
    }
    const last = tg[tg.length - 1];
    for (; i < n; i++) d[i] = (t1 - last) / board.clock < 0.01 ? (lv ? 0.12 : -0.12) : 0;
    level = lv;
    const src = audio.createBufferSource(); src.buffer = buf; src.connect(audio.destination);
    nextT = Math.max(nextT, audio.currentTime + 0.03); src.start(nextT); nextT += dur;
  }

  // ---------- main loop
  let lastTime = performance.now(), running = true;
  function frame(now) {
    const dt = Math.min(0.1, (now - lastTime) / 1000); lastTime = now;
    if (running) {
      const t0 = board.cpu.cycles;
      board.run(Math.round(board.clock * dt));
      playToggles(t0, board.cpu.cycles);
      fields += dt * 59.8;
      const blink = (Math.floor(fields) >> 4) & 1;
      if (board.dirty || blink !== lastBlink) { board.dirty = false; lastBlink = blink; render(); }
    }
    requestAnimationFrame(frame);
  }
  requestAnimationFrame(frame);
  setInterval(saveRam, 3000);
  addEventListener("beforeunload", saveRam);

  // ---------- keypad (physical layout guessed from the matrix: one column per F000 row)
  const PAD = [["7", "8", "9", "F"], ["4", "5", "6", "G"], ["1", "2", "3", ""], ["B", "0", "E", ""]];
  const LABEL = { B: "B<small>취소</small>", E: "E<small>확인</small>", F: "F<small>초기화</small>", G: "G<small>암호</small>" };
  const pad = document.getElementById("pad"), keyEls = {}, downAt = {};
  // the ROM scans the keypad between other work: hold every key at least 100 ms so a quick tap is never missed
  function keyDown(k) {
    if (board.keys.has(k)) return;
    ensureAudio(); board.keys.add(k); downAt[k] = performance.now(); keyEls[k] && keyEls[k].classList.add("on");
  }
  function keyUp(k) {
    if (!board.keys.has(k)) return;
    const wait = Math.max(0, 100 - (performance.now() - downAt[k]));
    setTimeout(() => { board.keys.delete(k); keyEls[k] && keyEls[k].classList.remove("on"); }, wait);
  }
  for (const row of PAD) for (const k of row) {
    const el = document.createElement("button");
    if (!k) { el.disabled = true; el.className = "blank"; pad.appendChild(el); continue; }
    el.innerHTML = LABEL[k] || k; keyEls[k] = el;
    el.addEventListener("pointerdown", (e) => { e.preventDefault(); keyDown(k); });
    el.addEventListener("pointerup", () => keyUp(k)); el.addEventListener("pointerleave", () => keyUp(k));
    pad.appendChild(el);
  }
  const KB = { Enter: "E", Backspace: "B", Escape: "B", e: "E", b: "B", f: "F", g: "G" };
  const mapKey = (e) => /^[0-9]$/.test(e.key) ? e.key : KB[e.key] || KB[e.key.toLowerCase()];
  addEventListener("keydown", (e) => {
    if (e.target.tagName === "INPUT" && e.target.type !== "checkbox") return;
    const k = mapKey(e); if (!k) return;
    e.preventDefault(); keyDown(k);
  });
  addEventListener("keyup", (e) => { const k = mapKey(e); if (k) keyUp(k); });

  // ---------- tables: switch (on/off) + call button
  for (const side of [0, 1]) {
    const box = document.getElementById(side ? "tablesR" : "tablesL");
    for (let i = 0; i < 9; i++) {
      const t = side * 9 + i, row = document.createElement("div");
      row.className = "trow";
      row.innerHTML = `<span class="no">${String(t + 1).padStart(2, "0")}</span>` +
        `<button class="sw">꺼짐</button><button class="call">호출</button>`;
      const sw = row.querySelector(".sw"), call = row.querySelector(".call");
      sw.onclick = () => {
        ensureAudio(); board.switches[t] ^= 1;
        sw.classList.toggle("on", !!board.switches[t]); sw.textContent = board.switches[t] ? "켜짐" : "꺼짐";
      };
      let cAt = 0;
      const cdown = (e) => { e.preventDefault(); ensureAudio(); board.buttons[t] = 1; cAt = performance.now(); call.classList.add("on"); };
      const cup = () => {
        if (!board.buttons[t]) return;
        setTimeout(() => { board.buttons[t] = 0; call.classList.remove("on"); }, Math.max(0, 150 - (performance.now() - cAt)));
      };
      call.addEventListener("pointerdown", cdown); call.addEventListener("pointerup", cup); call.addEventListener("pointerleave", cup);
      box.appendChild(row);
    }
  }

  // ---------- machine controls
  const $ = (id) => document.getElementById(id);
  $("fwd10").onclick = () => board.rtc.addSeconds(600);
  $("fwd60").onclick = () => board.rtc.addSeconds(3600);
  $("now").onclick = () => { board.rtc.fromDate(new Date()); board.rtc.last = Date.now(); };
  $("reset").onclick = () => { saveRam(); board.reset(); };
  $("battery").onclick = () => {
    if (!confirm("배터리 백업 RAM(요금·기록·암호)을 모두 지우고 다시 켭니다.")) return;
    board.ram.fill(0); saveRam(); board.reset();
  };
  $("pause").onclick = () => { running = !running; $("pause").textContent = running ? "일시정지" : "계속"; lastTime = performance.now(); };
  soundBox.onchange = ensureAudio;
})();
