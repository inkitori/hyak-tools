#!/bin/bash
# Symlink every executable tool in this repo into ~/.local/bin.
# Idempotent — safe to re-run after adding new tools.
set -euo pipefail

REPO_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
BIN_DIR="$HOME/.local/bin"
mkdir -p "$BIN_DIR"

for tool in "$REPO_DIR"/*; do
    name="$(basename "$tool")"
    [[ -f "$tool" && -x "$tool" && "$name" != setup.sh ]] || continue
    ln -sfn "$tool" "$BIN_DIR/$name"
    echo "linked $BIN_DIR/$name -> $tool"
done
