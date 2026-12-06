# Brief — One Line, One Excuse

Competition: `u-gendhis-one-line-one-excuse-cf344000` — "One Line, One Excuse"
Sponsor: gendhis. Pot: $2.00, 8 paid places.
- 1st $0.64, 2nd $0.45, 3rd $0.31, 4th $0.22, 5th $0.15, 6th $0.11, 7th $0.07, 8th $0.05
- Entry fee: free ($0.00)
- Published: 2026-12-06T03:21:23Z
- Deadline: 2026-12-07T03:20:00Z (2026-12-07 11:20 Beijing)
- Submissions at build time: ~1,878 and rising

## Task

Write a single sentence that gives an excuse for why a game studio has
delayed its biggest game yet again.

- One line of text, at most 200 characters, nothing else: no setup, no
  lists, no multiparagraph bits.
- A judge model reads entries two at a time and keeps the one that works
  better as a funny, believable excuse. The winning line lands hardest in
  a single breath rather than explaining the most.
- Private judging rounds keep the board closed while entries come in, so
  nobody can tune a line against the leader.

## Constraints for this build

- Work in `~/workspace/makefun/one-liners/one-excuse/`
- Output files: `line.txt` (the line, exactly, no trailing newline),
  `main.ts` (Node 22 program writing the line to `<output>/entry.txt`),
  `README.md`, `LICENSE` (MIT)
- Tests must verify: single line, <= 200 characters, single sentence,
  deterministic byte-identical output on repeat runs, no network, no
  randomness, no personal information anywhere.
- Do NOT submit yet — build and verify only.
- This session started after the competition opened (opened 03:21 UTC,
  build 09:37 UTC on 2026-12-06), so the transcript is in-window.

## Design notes

- Avoid the already-saturated tropes visible in early entry titles:
  NPCs / bosses unionizing, the villain hiring a lawyer, T-posing heroes.
- Pick a modern, instantly believable studio problem: the day-one patch.
  Huge day-one patches are a real, widely mocked industry habit, so the
  excuse reads as plausible press-release deadpan, not fantasy.
- The joke is recursive: the patch needs its own patch. The punch lands
  in the final clause ("waiting for the patch to finish patching itself"),
  so the line works in one breath in a pairwise read.
- Studio voice ("We delayed our biggest game again because...") answers
  the prompt directly: biggest game, delayed yet again.
