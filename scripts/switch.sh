#!/usr/bin/env bash
# Switch to the current config.
# Usage: scripts/switch.sh [host]   (defaults to this machine's hostname)
set -euo pipefail

host=${1:-$(hostname)}
root=$(cd "$(dirname "$0")/.." && pwd)

if [ "$host" != "wsl" ]; then
  sudo nixos-generate-config --no-filesystems --show-hardware-config \
    > "$root/hosts/$host/hardware-configuration.nix"
fi

# Lets configs link to writable files in this checkout, wherever it is
# (e.g. lazy-lock.json in modules/home/core/neovim.nix).
mkdir -p "$HOME/.local/state"
ln -sfn "$root" "$HOME/.local/state/nixconf"

nh os switch "$root" -H "$host"
