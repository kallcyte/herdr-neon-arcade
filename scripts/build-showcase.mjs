// Builds an animated showcase grid of all 24 sprites for the README.
// Run from repo root: node scripts/build-showcase.mjs (needs img2webp)
import fs from "node:fs";
import os from "node:os";
import path from "node:path";
import zlib from "node:zlib";
import { execFileSync } from "node:child_process";

const ROOT = process.cwd();
const PIXELS = path.join(ROOT, "mods/arcade-side/pixels");
const OUT = path.join(ROOT, "assets/sprites.webp");
fs.mkdirSync(path.dirname(OUT), { recursive: true });

// Reuse the frame timings from the sprite build script.
const build = fs.readFileSync(path.join(PIXELS, "build.mjs"), "utf8");
const loopsBody = build.match(/const LOOPS = (\{[\s\S]*?\n\});/)[1];
const LOOPS = new Function(`return ${loopsBody}`)();

const ORDER = [
  "ghost", "invader", "cat", "sushi", "footprints", "house",
  "note", "robot", "star", "heart", "slime", "smile",
  "fire", "rocket", "flower", "penguin", "mushroom", "pacman",
  "pokeball", "creeper", "eiffel", "torii", "pyramid", "monas",
];
const C = {
  W: [0xec, 0xe7, 0xff], K: [0x10, 0x0a, 0x20], P: [0xff, 0x5c, 0xc8], C: [0x4b, 0xf0, 0xe6],
  M: [0x5d, 0xf2, 0xa0], R: [0xff, 0x61, 0x88], Y: [0xff, 0xd8, 0x66], B: [0xff, 0xd0, 0xee],
  N: [0x4b, 0x55, 0x96], D: [0xc4, 0x7a, 0x3d], G: [0x7e, 0xe0, 0x4a],
};
const REV = Object.fromEntries(Object.entries(C).map(([k, v]) => ["#" + v.map((n) => n.toString(16).padStart(2, "0")).join(""), k]));
function grid(file) {
  const src = fs.readFileSync(file, "utf8");
  const g = Array.from({ length: 8 }, () => Array(8).fill("."));
  for (const m of src.matchAll(/<rect x="(\d+)" y="(\d+)" width="(\d+)" height="1" fill="(#[0-9a-f]{6})"\/>/g)) {
    const ch = REV[m[4]];
    if (!ch) throw new Error(`unknown color ${m[4]} in ${file}`);
    for (let i = 0; i < +m[3]; i++) g[+m[2]][+m[1] + i] = ch;
  }
  return g.map((r) => r.join(""));
}
const frames = {};
for (const name of ORDER) {
  frames[name] = [grid(path.join(PIXELS, `${name}.svg`))];
  for (let k = 2; fs.existsSync(path.join(PIXELS, `${name}-${k}.svg`)); k++) frames[name].push(grid(path.join(PIXELS, `${name}-${k}.svg`)));
}
const period = (name) => LOOPS[name].reduce((s, [, ms]) => s + ms, 0);
function frameAt(name, t) {
  let x = t % period(name);
  for (const [f, ms] of LOOPS[name]) { if (x < ms) return f; x -= ms; }
  return LOOPS[name][0][0];
}

// Grid layout: 6 columns x 4 rows, 8x pixels, on the theme's colors.
const SCALE = 8, PIX = 8 * SCALE, PAD = 18, GAP = 8;
const COLS = 6, ROWS = 4;
const W = PAD * 2 + COLS * PIX + (COLS - 1) * GAP;
const H = PAD * 2 + ROWS * PIX + (ROWS - 1) * GAP;
const BG = [0x0b, 0x07, 0x18], PANEL = [0x15, 0x0e, 0x2b];

const CRC = (() => {
  const t = new Uint32Array(256);
  for (let n = 0; n < 256; n++) { let c = n; for (let k = 0; k < 8; k++) c = c & 1 ? 0xedb88320 ^ (c >>> 1) : c >>> 1; t[n] = c >>> 0; }
  return t;
})();
const crc32 = (buf) => { let c = 0xffffffff; for (const b of buf) c = CRC[(c ^ b) & 0xff] ^ (c >>> 8); return (c ^ 0xffffffff) >>> 0; };
const chunk = (type, data) => {
  const len = Buffer.alloc(4); len.writeUInt32BE(data.length);
  const body = Buffer.concat([Buffer.from(type, "ascii"), data]);
  const crc = Buffer.alloc(4); crc.writeUInt32BE(crc32(body));
  return Buffer.concat([len, body, crc]);
};
function png(rgb, w, h) {
  const stride = w * 3 + 1;
  const raw = Buffer.alloc(stride * h);
  for (let y = 0; y < h; y++) rgb.copy(raw, y * stride + 1, y * w * 3, (y + 1) * w * 3);
  const ihdr = Buffer.alloc(13);
  ihdr.writeUInt32BE(w, 0); ihdr.writeUInt32BE(h, 4); ihdr[8] = 8; ihdr[9] = 2;
  return Buffer.concat([
    Buffer.from([137, 80, 78, 71, 13, 10, 26, 10]),
    chunk("IHDR", ihdr), chunk("IDAT", zlib.deflateSync(raw, { level: 9 })), chunk("IEND", Buffer.alloc(0)),
  ]);
}
function render(t) {
  const px = Buffer.alloc(W * H * 3);
  const put = (x, y, c) => { const o = (y * W + x) * 3; px[o] = c[0]; px[o + 1] = c[1]; px[o + 2] = c[2]; };
  for (let y = 0; y < H; y++) for (let x = 0; x < W; x++) put(x, y, BG);
  ORDER.forEach((name, i) => {
    const cx = PAD + (i % COLS) * (PIX + GAP), cy = PAD + Math.floor(i / COLS) * (PIX + GAP);
    for (let y = 0; y < PIX; y++) for (let x = 0; x < PIX; x++) put(cx + x, cy + y, PANEL);
    const g = frames[name][frameAt(name, t)];
    for (let y = 0; y < PIX; y++) for (let x = 0; x < PIX; x++) {
      const ch = g[Math.floor(y / SCALE)][Math.floor(x / SCALE)];
      if (ch !== ".") put(cx + x, cy + y, C[ch]);
    }
  });
  return px;
}

const DURATION = 2400, STEP = 50;
const tmp = fs.mkdtempSync(path.join(os.tmpdir(), "herdr-showcase-"));
try {
  const args = ["-loop", "0", "-lossless"];
  for (let t = 0, i = 0; t < DURATION; t += STEP, i++) {
    const file = path.join(tmp, `f${String(i).padStart(2, "0")}.png`);
    fs.writeFileSync(file, png(render(t), W, H));
    args.push("-d", String(STEP), file);
  }
  args.push("-o", OUT);
  execFileSync("img2webp", args, { stdio: "pipe" });
} finally {
  fs.rmSync(tmp, { recursive: true, force: true });
}
console.log(`wrote ${path.relative(ROOT, OUT)} (${W}x${H}, ${DURATION / STEP} frames)`);
