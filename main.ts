// One Line, One Excuse
// Competition: u-gendhis-one-line-one-excuse-cf344000
//
// The entry is a single sentence (200 characters or fewer) giving a
// studio's excuse for delaying its biggest game yet again. The text
// itself lives in line.txt next to this script; this program simply
// copies those exact bytes into the harness output file, so the
// submitted entry can never drift from the approved line.
//
// Output: <output>/entry.txt — "/output" unless the harness points
// elsewhere through MAKEFUN_OUTPUT_DIR. No newline is appended, so
// the file holds exactly the line and nothing else. The result is
// fully deterministic: fixed input, no network, no randomness, no
// clock or environment dependence beyond the output directory.
import { mkdirSync, readFileSync, writeFileSync } from "node:fs";
import { dirname, join } from "node:path";
import { fileURLToPath } from "node:url";

const here = dirname(fileURLToPath(import.meta.url));
const line = readFileSync(join(here, "line.txt"), "utf8");

// Fail-fast guard: the entry must be a single non-empty sentence of
// 1-200 characters ending with a period. Throw before writing anything
// so a bad line.txt can never produce a bad entry.txt.
if (line.length === 0) throw new Error("line.txt is empty");
if (line.length > 200) throw new Error(`line is ${line.length} chars, over the 200-char limit`);
if (line.includes("\n") || line.includes("\r")) throw new Error("line must be a single line");
if (!line.endsWith(".")) throw new Error("line must end with a period");

const outDir = process.env.MAKEFUN_OUTPUT_DIR ?? "/output";
mkdirSync(outDir, { recursive: true });
writeFileSync(join(outDir, "entry.txt"), line, "utf8");
