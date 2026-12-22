#!/bin/bash

fedora="$(rpm -E %fedora)"

dnf install -y --refresh \
  --repofrompath="terra,https://repos.fyralabs.com/terra${fedora}" \
  --setopt=terra.gpgkey="https://repos.fyralabs.com/terra${fedora}/key.asc" \
  --setopt=terra.priority=100 \
  \
  fish \
  starship \
  zoxide \
  fzf \
  bat \
  eza \
  ripgrep \
  fd-find \
  btop \
  chezmoi \
  mise \
  git \
  \
  podman-docker \
  docker-compose \
  \
  gcc \
  gcc-c++ \
  make
