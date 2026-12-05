#!/bin/sh
# greet.sh prints a greeting for the name given as the first argument.
set -eu

name="${1:-world}"
printf 'Hello, %s!\n' "$name"
