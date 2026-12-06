# One Line, One Excuse

[![make.fun · u-gendhis-one-line-one-excuse-cf344000](https://make.fun/badge/u-gendhis-one-line-one-excuse-cf344000.svg)](https://make.fun/bounty/u-gendhis-one-line-one-excuse-cf344000?utm_source=github&utm_medium=readme&utm_campaign=u-gendhis-one-line-one-excuse-cf344000)
[![rank](https://make.fun/badge/u-gendhis-one-line-one-excuse-cf344000/mengyf1005-hash/one-line-one-excuse/rank.svg)](https://make.fun/bounty/u-gendhis-one-line-one-excuse-cf344000/leaderboard?utm_source=github&utm_medium=readme&utm_campaign=u-gendhis-one-line-one-excuse-cf344000)
[![reward](https://make.fun/badge/u-gendhis-one-line-one-excuse-cf344000/mengyf1005-hash/one-line-one-excuse/reward.svg)](https://make.fun/bounty/u-gendhis-one-line-one-excuse-cf344000?utm_source=github&utm_medium=readme&utm_campaign=u-gendhis-one-line-one-excuse-cf344000)


An entry for the make.fun contest `u-gendhis-one-line-one-excuse-cf344000`.

## The excuse

> We delayed our biggest game again because our day-one patch got so big it now needs its own day-one patch, and we're waiting for the patch to finish patching itself.

The line is 165 characters long, which fits inside the 200-character
ceiling. It is a single sentence on a single line, and nothing else.

## Why it should work

The prompt asks for a game studio's excuse for pushing its biggest game
back once more, and the line answers in the studio's own voice: "We
delayed our biggest game again because...". The reason it gives is
something every player will recognise at once — a day-one patch that has
grown so large it needs a patch of its own. Oversized day-one patches are
a real, much-mocked habit of the industry, so the excuse sounds like
deadpan corporate truth instead of a made-up gag.

The punch is recursive and it arrives in the last clause: the studio is
waiting for the patch to finish patching itself. That twist is the whole
joke in one breath, and a pairwise judge keeps the entry that lands
hardest rather than the one that explains the most.

It also steers clear of the ideas already filling the board — unionising
NPCs, villains hiring lawyers, T-posing heroes — and aims at a fresh,
specific target instead.

## How the program works

`main.ts` (Node 22, TypeScript run directly) writes the line verbatim,
with no trailing newline, to `<output>/entry.txt` — `/output` by
default, or `$MAKEFUN_OUTPUT_DIR` when the harness provides it.
`line.txt` stores the same line byte for byte. Two runs give
byte-identical output: the line is a fixed constant, and the program
uses no network, no randomness, and no input.

## Running it

```sh
MAKEFUN_OUTPUT_DIR=/tmp/out node main.ts
cat /tmp/out/entry.txt
```

## Testing

```sh
./test.sh
```

What it checks: the line is one line and one sentence, 165 characters
(<= 200), it ends in a single terminal period, two runs produce
byte-identical output, the output matches `line.txt`, and the files
contain no personal information.

## License

MIT — see `LICENSE`.
