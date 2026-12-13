#!/bin/bash
set -euo pipefail

fish="$(command -v fish)" || exit 0

if [[ "$(getent passwd "$USER" | cut -d: -f7)" != "$fish" ]]; then
  if sudo -n true 2>/dev/null; then
    sudo usermod -s "$fish" "$USER"
  else
    chsh -s "$fish"
  fi
fi
