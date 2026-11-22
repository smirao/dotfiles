#!/usr/bin/env bash
# Links every folder in ./config into ~/.config, backing up anything already there.
set -euo pipefail
DOT="$(cd "$(dirname "$0")" && pwd)"
STAMP="$(date +%Y%m%d-%H%M%S)"
mkdir -p ~/.config
for src in "$DOT"/config/*/; do
  name="$(basename "$src")"; dest="$HOME/.config/$name"
  if [ -L "$dest" ] && [ "$(readlink -f "$dest")" = "$(readlink -f "$src")" ]; then
    echo "ok      $name"; continue
  fi
  [ -e "$dest" ] || [ -L "$dest" ] && mv "$dest" "$dest.bak-$STAMP" && echo "backup  $name"
  ln -s "${src%/}" "$dest" && echo "linked  $name"
done
