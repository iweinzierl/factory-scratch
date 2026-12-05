#!/bin/sh
# greet.sh prints a greeting for the name given as the first argument
# (default "world"), using the greeting word given as the optional second
# argument (default "Howdy").
#
# Options are only recognised before the name, in any order:
#   --shout        print the greeting in upper case.
#   --lang <code>  pick the greeting word by language code:
#                  en -> Hello, de -> Hallo, es -> Hola, fr -> Bonjour.
# The word is the second argument if given, else the --lang word, else
# "Howdy". An unknown or missing language code prints an error to stderr
# and exits 1. Arguments after the name are never parsed as options.
set -eu

shout=0
langword=""
while [ "$#" -gt 0 ]; do
  case "$1" in
    --shout)
      shout=1
      shift
      ;;
    --lang)
      if [ "$#" -lt 2 ]; then
        echo "greet.sh: --lang needs a language code" >&2
        exit 1
      fi
      case "$2" in
        en) langword="Hello" ;;
        de) langword="Hallo" ;;
        es) langword="Hola" ;;
        fr) langword="Bonjour" ;;
        *)
          printf 'greet.sh: unknown language: %s\n' "$2" >&2
          exit 1
          ;;
      esac
      shift 2
      ;;
    *)
      break
      ;;
  esac
done

name="${1:-world}"
word="${2:-${langword:-Howdy}}"
if [ "$shout" -eq 1 ]; then
  printf '%s, %s!\n' "$word" "$name" | tr '[:lower:]' '[:upper:]'
else
  printf '%s, %s!\n' "$word" "$name"
fi
