#!/bin/bash

fedora="$(rpm -E %fedora)"
copr="https://download.copr.fedorainfracloud.org/results"

dnf install -y --refresh \
  --repofrompath="terra,https://repos.fyralabs.com/terra${fedora}" \
  --setopt=terra.gpgkey="https://repos.fyralabs.com/terra${fedora}/key.asc" \
  --setopt=terra.priority=100 \
  --repofrompath="voxtype,${copr}/scottames/voxtype/fedora-${fedora}-x86_64" \
  --setopt=voxtype.gpgkey="${copr}/scottames/voxtype/pubkey.gpg" \
  --repofrompath="tailscale,https://pkgs.tailscale.com/stable/fedora/x86_64" \
  --setopt=tailscale.gpgkey="https://pkgs.tailscale.com/stable/fedora/repo.gpg" \
  --setopt=tailscale.priority=50 \
  \
  greetd \
  umbriel \
  wl-mirror \
  \
  noctalia \
  xdg-user-dirs \
  \
  gnome-keyring \
  gnome-keyring-pam \
  \
  adw-gtk3-theme \
  papirus-icon-theme-dark \
  papirus-icon-theme-light \
  qt6ct \
  jetbrainsmono-nerd-fonts \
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
  \
  gcc \
  gcc-c++ \
  make \
  openssl3-libs \
  \
  podman-docker \
  docker-compose \
  @virtualization \
  ramalama \
  \
  tailscale \
  system-config-printer \
  \
  kitty \
  luciole \
  helium-browser-bin \
  zed \
  mpv \
  \
  wtype \
  voxtype
