#!/bin/sh
# One Line, One Excuse — u-gendhis-one-line-one-excuse-cf344000
# Checks the line is a single 165-char sentence, the program output is
# deterministic and identical to line.txt, and the files carry no
# personal information.
set -eu
cd "$(dirname "$0")"

passed=0
failed=0
ok() { # ok <label> <cmd...>
  label="$1"; shift
  if "$@"; then
    echo "PASS: $label"
    passed=$((passed + 1))
  else
    echo "FAIL: $label"
    failed=$((failed + 1))
  fi
}

text=$(cat line.txt)
size=$(wc -c < line.txt | tr -d ' ')
lines=$(grep -c '' line.txt || true)
lastbyte_newlines=$(tail -c 1 line.txt | wc -l | tr -d ' ')
periods=$(grep -o '\.' line.txt | wc -l | tr -d ' ')

ok "line.txt present and non-empty" test -s line.txt
ok "exactly one line" test "$lines" -eq 1
ok "no trailing newline" test "$lastbyte_newlines" -eq 0
ok "165 characters, within 200" test "$size" -eq 165
ok "one sentence: a single period" test "$periods" -eq 1
ok "ends with a period" test "${text%\.}" != "$text"
ok "names the delayed biggest game" grep -q "delayed our biggest game again" line.txt
ok "gives the day-one patch reason" grep -q "day-one patch" line.txt
ok "no list or setup markers" sh -c '! grep -qE "^(1\.|-|\\*)" line.txt'

# Determinism: run main.ts twice into separate dirs and compare bytes.
rm -rf /tmp/one-excuse-run-a /tmp/one-excuse-run-b
MAKEFUN_OUTPUT_DIR=/tmp/one-excuse-run-a node main.ts
MAKEFUN_OUTPUT_DIR=/tmp/one-excuse-run-b node main.ts
ok "run A wrote entry.txt" test -s /tmp/one-excuse-run-a/entry.txt
ok "both runs byte-identical" cmp -s /tmp/one-excuse-run-a/entry.txt /tmp/one-excuse-run-b/entry.txt
ok "entry.txt equals line.txt byte for byte" cmp -s /tmp/one-excuse-run-a/entry.txt line.txt
ok "entry.txt is 165 bytes" test "$(wc -c < /tmp/one-excuse-run-a/entry.txt | tr -d ' ')" -eq 165
ok "entry.txt is one line" test "$(grep -c '' /tmp/one-excuse-run-a/entry.txt)" -eq 1

# Personal-information scan of the deliverables only (this script is
# excluded because it holds the search patterns themselves).
deliverables="line.txt main.ts README.md LICENSE BRIEF.md"
ok "no email-shaped strings in deliverables" sh -c '! grep -E "[A-Za-z0-9._%+-]+@[A-Za-z0-9.-]+\.[A-Za-z]{2,}" '"$deliverables"
ok "no home-directory paths in deliverables" sh -c '! grep -F "/home/hatch" '"$deliverables"
ok "no phone-shaped digit runs in deliverables" sh -c '! grep -E "1[0-9]{10}" '"$deliverables"

echo "passed=$passed failed=$failed"
if [ "$failed" -eq 0 ]; then
  echo "ALL TESTS PASSED"
else
  echo "SOME TESTS FAILED"
  exit 1
fi
