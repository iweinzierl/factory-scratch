#!/bin/sh
# test.sh runs the tests for greet.sh. It exits non-zero when one fails.
set -eu

cd "$(dirname "$0")"
failed=0

check() {
  desc="$1"; want="$2"; shift 2
  got="$("$@" 2>&1)" || true
  if [ "$got" = "$want" ]; then
    echo "ok   $desc"
  else
    echo "FAIL $desc: want '$want', got '$got'"
    failed=1
  fi
}

check "default name" "Howdy, world!" sh greet.sh
check "given name" "Howdy, Ada!" sh greet.sh Ada
check "custom word" "Hi, Ada!" sh greet.sh Ada Hi
check "default word" "Howdy, Ada!" sh greet.sh Ada
check "word with percent" "%s, Ada!" sh greet.sh Ada %s
check "shout given name" "HOWDY, ADA!" sh greet.sh --shout Ada
check "shout default name" "HOWDY, WORLD!" sh greet.sh --shout
check "shout custom word" "HI, ADA!" sh greet.sh --shout Ada Hi
check "shout not first" "--shout, Ada!" sh greet.sh Ada --shout
check "shout word with percent" "%S, ADA!" sh greet.sh --shout Ada %s
check "readme example output" "$(sh greet.sh)" \
  sed -n '/^\$ sh greet\.sh$/{n;p;}' README.md

exit "$failed"
