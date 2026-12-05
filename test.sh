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

check "default name" "Hello, world!" sh greet.sh
check "given name" "Hello, Ada!" sh greet.sh Ada
check "custom word" "Hi, Ada!" sh greet.sh Ada Hi
check "default word" "Hello, Ada!" sh greet.sh Ada
check "word with percent" "%s, Ada!" sh greet.sh Ada %s

exit "$failed"
