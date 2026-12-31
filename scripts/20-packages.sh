#!/bin/bash

apt-get install -y \
  -o Dpkg::Options::=--force-confdef \
  -o Dpkg::Options::=--force-confold \
  greetd \
  umbriel \
  xdg-desktop-portal-umbriel \
  xdg-desktop-portal-gtk \
  wl-mirror \
  wl-clipboard \
  \
  noctalia \
  xdg-user-dirs \
  xdg-utils \
  libnotify-bin \
  libglib2.0-bin \
  gawk \
  \
  pipewire \
  pipewire-pulse \
  wireplumber \
  libspa-0.2-bluetooth \
  bluez \
  network-manager \
  power-profiles-daemon \
  upower \
  mesa-vulkan-drivers \
  intel-media-va-driver \
  fwupd \
  ufw \
  \
  gnome-keyring \
  libpam-gnome-keyring \
  \
  papirus-icon-theme \
  qt6ct \
  fonts-noto-core \
  fonts-noto-color-emoji \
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
  iputils-ping \
  unzip \
  wget \
  mise \
  \
  build-essential \
  libssl-dev \
  \
  docker-ce \
  docker-ce-cli \
  containerd.io \
  docker-buildx-plugin \
  docker-compose-plugin \
  \
  cups \
  system-config-printer \
  \
  flatpak \
  gvfs-backends \
  luciole \
  helium-bin \
  mpv
