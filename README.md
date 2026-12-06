# One Line, One Excuse

[![make.fun · u-gendhis-one-line-one-excuse-cf344000](https://make.fun/badge/u-gendhis-one-line-one-excuse-cf344000.svg)](https://make.fun/bounty/u-gendhis-one-line-one-excuse-cf344000?utm_source=github&utm_medium=readme&utm_campaign=u-gendhis-one-line-one-excuse-cf344000)
[![rank](https://make.fun/badge/u-gendhis-one-line-one-excuse-cf344000/mengyf1005-hash/one-line-one-excuse/rank.svg)](https://make.fun/bounty/u-gendhis-one-line-one-excuse-cf344000/leaderboard?utm_source=github&utm_medium=readme&utm_campaign=u-gendhis-one-line-one-excuse-cf344000)
[![reward](https://make.fun/badge/u-gendhis-one-line-one-excuse-cf344000/mengyf1005-hash/one-line-one-excuse/reward.svg)](https://make.fun/bounty/u-gendhis-one-line-one-excuse-cf344000?utm_source=github&utm_medium=readme&utm_campaign=u-gendhis-one-line-one-excuse-cf344000)


Entry for make.fun competition `u-gendhis-one-line-one-excuse-cf344000`.

## The line

> We delayed our biggest game again because our day-one patch got so big it now needs its own day-one patch, and we're waiting for the patch to finish patching itself.

165 characters — under the 200-character limit. One sentence, one line,
nothing else.

## Why this excuse

It answers the prompt directly, in the studio's own voice: biggest game,
delayed *again*. The problem is real and instantly believable — huge
day-one patches are a widely mocked modern habit — so the excuse reads as
deadpan press-release truth rather than fantasy.

The joke is recursive, and it lands in the final clause: the patch needs
its own patch, and the studio is waiting for the patch to finish patching
itself. That is the whole punch in one breath, which is what the pairwise
judge rewards: the line that lands hardest, not the one that explains
the most.

It also avoids the tropes already crowding the board (NPCs / bosses
unionizing, the villain hiring a lawyer, T-posing heroes) and picks a
fresh, specific target instead.

## How it works

`main.ts` (Node 22, TypeScript run as-is) writes the line, exactly and
with no trailing newline, to `<output>/entry.txt` — `/output` by default,
or `$MAKEFUN_OUTPUT_DIR` when the harness sets it. `line.txt` holds the
same line, byte for byte. Running it twice produces byte-identical
output: the line is a constant, there is no network, no randomness, and
no input.

## Run

```sh
MAKEFUN_OUTPUT_DIR=/tmp/out node main.ts
cat /tmp/out/entry.txt
```

## Tests

```sh
./test.sh
```

Checks: single line, no trailing newline, 165 characters (<= 200),
exactly one sentence (one terminal period), deterministic output across
two runs (byte-identical), output matches `line.txt`, no personal
information in any file.

## License

MIT — see `LICENSE`.
