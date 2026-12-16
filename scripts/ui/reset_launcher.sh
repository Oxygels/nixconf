#!/usr/bin/env bash
# Reset the quickshell launcher's launch counts (ranking history).
# The state dir is keyed by shell id, which differs per config path, so clear all of them.
set -euo pipefail

state="${XDG_STATE_HOME:-$HOME/.local/state}/quickshell/by-shell"
shopt -s nullglob
files=("$state"/*/launcher.json)

if ((${#files[@]} == 0)); then
  echo "No launcher state found."
  exit 0
fi

rm -v -- "${files[@]}"
