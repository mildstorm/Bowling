// Headless check: boot the ROM, optionally press keys / switches, dump the screen codes as JSON.
// node emu/test.js out.json [script]
//   script: comma list of  k:<key>  s:<table 1-18 toggle>  c:<table call button>  w:<seconds>  t:<+seconds RTC>
const fs = require("fs"), path = require("path");
const Board = require("./board.js");
const root = path.join(__dirname, "..");
const b = new Board(fs.readFileSync(path.join(root, "rom/romB_27128.bin")), fs.readFileSync(path.join(root, "rom/romA_2764.bin")));
const sec = (s) => b.run(Math.round(b.clock * s));
sec(2);
for (const cmd of (process.argv[3] || "").split(",").filter(Boolean)) {
  const [k, v] = cmd.split(":");
  if (k === "k") { b.keys.add(v); sec(0.15); b.keys.delete(v); sec(0.3); }
  else if (k === "s") { b.switches[v - 1] ^= 1; sec(0.5); }
  else if (k === "c") { b.buttons[v - 1] = 1; sec(0.3); b.buttons[v - 1] = 0; sec(1); }
  else if (k === "w") sec(parseFloat(v));
  else if (k === "t") { b.rtc.addSeconds(parseInt(v)); sec(0.5); }
}
fs.writeFileSync(process.argv[2], JSON.stringify({ pc: b.cpu.pc.toString(16), crtc: Array.from(b.crtc), screen: b.screenCodes() }));
console.log("pc", b.cpu.pc.toString(16), "cycles", b.cpu.cycles, "crtc", Array.from(b.crtc).map((x) => x.toString(16)).join(" "));
