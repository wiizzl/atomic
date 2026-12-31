#!/bin/bash

# Noctalia's papirus-icons template needs gsettings (libglib2.0-bin) and
# strtonum(), which gawk has but Ubuntu's default mawk does not.
# greetd's config is already in place from rootfs: keep it without asking.
apt-get install -y \
  -o Dpkg::Options::=--force-confdef \
  -o Dpkg::Options::=--force-confold \
  greetd \
  umbriel \
  xdg-desktop-portal-umbriel \
  xdg-desktop-portal-gtk \
  wl-mirror \
  \
  noctalia \
  xdg-user-dirs \
  xdg-utils \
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
  qemu-system-x86 \
  libvirt-daemon-system \
  virtinst \
  virt-manager \
  \
  cups \
  system-config-printer \
  \
  flatpak \
  gvfs-backends \
  foot \
  luciole \
  helium-bin \
  mpv
