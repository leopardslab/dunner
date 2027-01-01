#!/bin/sh
# Smoke test of a built binary. Usage: sh .github/smoke.sh ./dunner [--docker]
# --docker also runs a real task in a container.
set -eu

bin=$(cd "$(dirname "$1")" && pwd)/$(basename "$1")
work=$(mktemp -d)
trap 'rm -rf "$work"' EXIT
cd "$work"

"$bin" version
"$bin" init
"$bin" validate
"$bin" tasks
"$bin" "do" node --dry-run

if [ "${2:-}" = "--docker" ]; then
  "$bin" add hello --image alpine:3.20 -- echo hello-from-dunner
  "$bin" "do" hello > out.txt
  cat out.txt
  grep -q hello-from-dunner out.txt
fi
