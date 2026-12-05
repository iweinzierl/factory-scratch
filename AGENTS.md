# AGENTS.md

A tiny POSIX shell project. Only `/bin/sh` and git are available: no bash,
no package managers, no other languages.

- `greet.sh` is the program.
- `test.sh` holds the tests; every change adds or updates tests there.
- Validate with `sh test.sh`; it must exit 0.
