#!/bin/sh
# goodbye.sh prints a goodbye message for the name given as the first
# argument (default "world"). Arguments after the first are ignored and
# nothing is parsed as an option.
set -eu

name="${1:-world}"
printf 'Goodbye, %s!\n' "$name"
