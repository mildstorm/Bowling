// Headless check: boot the ROM, press keys / switches, take screen snapshots.
// node emu/test.js out.json "<script>"
//   script: comma list of
//     k:<key>            press and release a keypad key (0-9 B E F G)
//     n:<digits>         press several keys, e.g. n:1234
//     s:<1-18>           toggle a ROOM SWITCH        c:<1-18>  press a call button
//     w:<seconds>        run                          t:<seconds> move the RTC forward
//     r                  RESET (RAM kept)             p:<label>  snapshot the screen
//     g:<n>:<table>:<min> play n games of <min> minutes on a table
const fs = require("fs"), path = require("path");
const Board = require("./board.js");
const root = path.join(__dirname, "..");
const b = new Board(fs.readFileSync(path.join(root, "rom/romB_27128.bin")), fs.readFileSync(path.join(root, "rom/romA_2764.bin")));
const sec = (s) => b.run(Math.round(b.clock * s));
const key = (k) => { b.keys.add(k); sec(0.15); b.keys.delete(k); sec(0.35); };
const snaps = [];
let toggles = 0;
const snap = (label) => {
  const d = b.rtc.d;
  snaps.push({ label, screen: b.screenCodes(), beeps: b.toggles.length - toggles,
    rtc: `${d[5]}${d[4]}:${d[3]}${d[2]}:${d[1]}${d[0]}`, ram: { pw: b.ram[0xf1].toString(16) + b.ram[0xf0].toString(16) } });
  toggles = b.toggles.length;
};
sec(2);
for (const cmd of (process.argv[3] || "").split(",").filter(Boolean)) {
  const [k, v, v2, v3] = cmd.split(":");
  if (k === "k") key(v);
  else if (k === "n") for (const ch of v) key(ch);
  else if (k === "s") { b.switches[v - 1] ^= 1; sec(0.6); }
  else if (k === "c") { b.buttons[v - 1] = 1; sec(0.3); b.buttons[v - 1] = 0; sec(1.5); }
  else if (k === "w") sec(parseFloat(v));
  else if (k === "t") { b.rtc.addSeconds(parseInt(v)); sec(0.6); }
  else if (k === "r") { b.reset(); sec(2); }
  else if (k === "p") snap(v);
  else if (k === "g") for (let i = 0; i < +v; i++) { b.switches[v2 - 1] = 1; sec(0.6); b.rtc.addSeconds(v3 * 60); sec(0.6); b.switches[v2 - 1] = 0; sec(0.6); }
}
snap("end");
fs.writeFileSync(process.argv[2], JSON.stringify({ pc: b.cpu.pc.toString(16), snaps }));
console.log("pc", b.cpu.pc.toString(16), snaps.map((s) => `${s.label}: beeps ${s.beeps} rtc ${s.rtc} pw ${s.ram.pw}`).join(" | "));
