#!/bin/sh
# test.sh runs the tests for greet.sh and goodbye.sh. It exits non-zero
# when one fails.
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
check "lang en" "Hello, Ada!" sh greet.sh --lang en Ada
check "lang de" "Hallo, Ada!" sh greet.sh --lang de Ada
check "lang es" "Hola, Ada!" sh greet.sh --lang es Ada
check "lang fr" "Bonjour, Ada!" sh greet.sh --lang fr Ada
check "lang default name" "Hallo, world!" sh greet.sh --lang de
check "custom word wins over lang" "Hi, Ada!" sh greet.sh --lang de Ada Hi
check "shout then lang" "BONJOUR, ADA!" sh greet.sh --shout --lang fr Ada
check "lang then shout" "BONJOUR, ADA!" sh greet.sh --lang fr --shout Ada
check "lang unknown code" "greet.sh: unknown language: xx
exit=1" sh -c 'sh greet.sh --lang xx Ada; echo "exit=$?"'
check "lang unknown code stderr only" "" sh -c 'sh greet.sh --lang xx Ada 2>/dev/null'
check "lang missing code" "greet.sh: --lang needs a language code
exit=1" sh -c 'sh greet.sh --lang; echo "exit=$?"'
check "lang missing code stderr only" "" sh -c 'sh greet.sh --lang 2>/dev/null'
check "lang not first" "--lang, Ada!" sh greet.sh Ada --lang
check "readme author" "Ingo Weinzierl" \
  sed -n '/^## Author$/{n;n;p;}' README.md
check "goodbye default name" "Goodbye, world!" sh goodbye.sh
check "goodbye given name" "Goodbye, Ada!" sh goodbye.sh Ada
check "goodbye name with percent" "Goodbye, %s!" sh goodbye.sh %s
check "goodbye extra args ignored" "Goodbye, Ada!" sh goodbye.sh Ada Hi
check "goodbye exit status" "Goodbye, Ada!
exit=0" sh -c 'sh goodbye.sh Ada; echo "exit=$?"'
check "goodbye no stderr" "" sh -c 'sh goodbye.sh Ada 2>&1 >/dev/null'
check "readme goodbye example output" "$(sh goodbye.sh)" \
  sed -n '/^\$ sh goodbye\.sh$/{n;p;}' README.md

exit "$failed"
