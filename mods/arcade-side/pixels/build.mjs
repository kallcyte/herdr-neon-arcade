// Builds the animated sprites: pixels/<name>.webp (16 px rows, 128x128) and
// pixels/<name>-r.webp (18 px folded rail, 144x144) from the SVG frames.
// Frame 0 is <name>.svg; frame k is <name>-<k+1>.svg. LOOPS lists [frame, ms] slots.
// Run: node mods/arcade-side/pixels/build.mjs   (needs img2webp, from webp homebrew)
import fs from "node:fs";
import os from "node:os";
import path from "node:path";
import zlib from "node:zlib";
import { execFileSync } from "node:child_process";
import { fileURLToPath } from "node:url";

const DIR = path.dirname(fileURLToPath(import.meta.url));
const COLORS = {
  W: [0xec, 0xe7, 0xff], K: [0x10, 0x0a, 0x20], P: [0xff, 0x5c, 0xc8], C: [0x4b, 0xf0, 0xe6],
  M: [0x5d, 0xf2, 0xa0], R: [0xff, 0x61, 0x88], Y: [0xff, 0xd8, 0x66], B: [0xff, 0xd0, 0xee],
  N: [0x4b, 0x55, 0x96], D: [0xc4, 0x7a, 0x3d], G: [0x7e, 0xe0, 0x4a],
};
const LOOPS = {
  ghost: [[0, 420], [1, 420], [0, 420], [1, 420], [2, 150]],
  invader: [[0, 460], [1, 460]],
  cat: [[0, 900], [1, 130], [0, 700], [2, 180]],
  sushi: [[0, 420], [1, 300]],
  footprints: [[0, 380], [1, 380]],
  house: [[0, 1100], [1, 420]],
  note: [[0, 380], [1, 380]],
  robot: [[0, 650], [1, 650]],
  star: [[0, 560], [1, 300]],
  heart: [[0, 560], [1, 130], [0, 140], [1, 130]],
  slime: [[0, 460], [1, 420]],
  smile: [[0, 1150], [1, 130]],
  fire: [[0, 260], [1, 220], [0, 260], [2, 220]],
  rocket: [[0, 200], [1, 200]],
  flower: [[0, 700], [1, 500]],
  penguin: [[0, 1100], [1, 140]],
  mushroom: [[0, 430], [1, 430]],
  pacman: [[0, 170], [1, 170]],
  pokeball: [[0, 750], [1, 180]],
  creeper: [[0, 1250], [1, 150]],
  eiffel: [[0, 560], [1, 420]],
  torii: [[0, 1000], [1, 320]],
  pyramid: [[0, 650], [1, 300]],
  monas: [[0, 300], [1, 240], [0, 300], [2, 220]],
};

const CRC = (() => {
  const t = new Uint32Array(256);
  for (let n = 0; n < 256; n++) {
    let c = n;
    for (let k = 0; k < 8; k++) c = c & 1 ? 0xedb88320 ^ (c >>> 1) : c >>> 1;
    t[n] = c >>> 0;
  }
  return t;
})();
function crc32(buf) {
  let c = 0xffffffff;
  for (const b of buf) c = CRC[(c ^ b) & 0xff] ^ (c >>> 8);
  return (c ^ 0xffffffff) >>> 0;
}
function chunk(type, data) {
  const len = Buffer.alloc(4); len.writeUInt32BE(data.length);
  const body = Buffer.concat([Buffer.from(type, "ascii"), data]);
  const crc = Buffer.alloc(4); crc.writeUInt32BE(crc32(body));
  return Buffer.concat([len, body, crc]);
}
function png(grid, scale) {
  const w = 8 * scale, h = 8 * scale, stride = w * 4 + 1;
  const raw = Buffer.alloc(stride * h);
  for (let y = 0; y < h; y++) {
    for (let x = 0; x < w; x++) {
      const ch = grid[Math.floor(y / scale)][Math.floor(x / scale)];
      if (ch === ".") continue;
      const rgb = COLORS[ch];
      const o = y * stride + 1 + x * 4;
      raw[o] = rgb[0]; raw[o + 1] = rgb[1]; raw[o + 2] = rgb[2]; raw[o + 3] = 255;
    }
  }
  const ihdr = Buffer.alloc(13);
  ihdr.writeUInt32BE(w, 0); ihdr.writeUInt32BE(h, 4); ihdr[8] = 8; ihdr[9] = 6;
  return Buffer.concat([
    Buffer.from([137, 80, 78, 71, 13, 10, 26, 10]),
    chunk("IHDR", ihdr), chunk("IDAT", zlib.deflateSync(raw, { level: 9 })), chunk("IEND", Buffer.alloc(0)),
  ]);
}
const REV = Object.fromEntries(Object.entries(COLORS).map(([k, v]) => ["#" + v.map((c) => c.toString(16).padStart(2, "0")).join(""), k]));
function readGrid(file) {
  const src = fs.readFileSync(file, "utf8");
  const grid = Array.from({ length: 8 }, () => Array(8).fill("."));
  for (const m of src.matchAll(/<rect x="(\d+)" y="(\d+)" width="(\d+)" height="1" fill="(#[0-9a-f]{6})"\/>/g)) {
    const ch = REV[m[4]];
    if (!ch) throw new Error(`unknown color ${m[4]} in ${file}`);
    for (let i = 0; i < +m[3]; i++) grid[+m[2]][+m[1] + i] = ch;
  }
  const rows = grid.map((r) => r.join(""));
  if (rows.some((r) => !/^[A-Z.]{8}$/.test(r))) throw new Error(`bad grid ${file}`);
  return rows;
}

const tmp = fs.mkdtempSync(path.join(os.tmpdir(), "herdr-sprites-"));
try {
  for (const [name, loop] of Object.entries(LOOPS)) {
    const grids = new Map();
    const frame = (f) => {
      if (!grids.has(f)) grids.set(f, readGrid(path.join(DIR, f === 0 ? `${name}.svg` : `${name}-${f + 1}.svg`)));
      return grids.get(f);
    };
    for (const [variant, scale] of [["", 16], ["-r", 18]]) {
      const args = ["-loop", "0", "-exact"];
      loop.forEach(([f, ms], i) => {
        const file = path.join(tmp, `${name}-${variant || "c"}-${i}.png`);
        fs.writeFileSync(file, png(frame(f), scale));
        args.push("-d", String(ms), file);
      });
      args.push("-o", path.join(DIR, `${name}${variant}.webp`));
      execFileSync("img2webp", args, { stdio: "pipe" });
    }
  }
} finally {
  fs.rmSync(tmp, { recursive: true, force: true });
}
const count = (suffix) => fs.readdirSync(DIR).filter((f) => f.endsWith(suffix)).length;
console.log(`built ${Object.keys(LOOPS).length} sprites: ${count(".webp")} webp, ${count(".svg")} svg`);
