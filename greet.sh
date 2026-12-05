#!/bin/sh
# greet.sh prints a greeting for the name given as the first argument
# (default "world"), using the greeting word given as the optional second
# argument (default "Howdy"). If the first argument is exactly "--shout",
# it is dropped and the greeting is printed in upper case.
set -eu

shout=0
if [ "${1:-}" = "--shout" ]; then
  shout=1
  shift
fi

name="${1:-world}"
word="${2:-Howdy}"
if [ "$shout" -eq 1 ]; then
  printf '%s, %s!\n' "$word" "$name" | tr '[:lower:]' '[:upper:]'
else
  printf '%s, %s!\n' "$word" "$name"
fi
