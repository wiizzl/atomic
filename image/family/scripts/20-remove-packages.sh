#!/bin/bash

for pkg in tailscale Sunshine vim-enhanced vim-common vim-minimal vim-data; do
  if rpm -q "$pkg" >/dev/null; then
    dnf -y remove "$pkg"
  fi
done
