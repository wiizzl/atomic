#!/bin/bash

for pkg in ibus firefox firefox-langpacks htop nvtop tmux vim-enhanced vim-minimal vim-data distrobox; do
  if rpm -q "$pkg" >/dev/null; then
    dnf -y remove "$pkg"
  fi
done
