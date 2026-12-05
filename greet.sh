#!/bin/sh
# greet.sh prints a greeting for the name given as the first argument
# (default "world"), using the greeting word given as the optional second
# argument (default "Hello").
set -eu

name="${1:-world}"
word="${2:-Hello}"
printf '%s, %s!\n' "$word" "$name"
