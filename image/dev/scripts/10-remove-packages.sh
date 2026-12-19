#!/bin/bash

for pkg in moby-engine docker-cli docker-buildx containerd vim-minimal vim-data tmux; do
  if rpm -q "$pkg" >/dev/null; then
    dnf -y remove "$pkg"
  fi
done

if grep -q '^docker:' /etc/group; then
  groupdel docker
fi
