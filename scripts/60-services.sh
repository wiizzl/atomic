#!/bin/bash

systemctl daemon-reload
systemctl set-default graphical.target

systemctl enable \
  greetd.service \
  NetworkManager.service \
  cups.service \
  docker.service \
  containerd.service \
  flatpak-overrides.service

systemctl disable systemd-networkd.service systemd-networkd-wait-online.service
systemctl mask systemd-networkd-wait-online.service

# The package ships this unit outside the systemd directories.
systemctl --global link /usr/share/noctalia/assets/noctalia.service
systemctl --global add-wants umbriel-session.target noctalia.service

for unit in gnome-keyring-daemon.socket foot-server.socket chezmoi-update.timer; do
  if systemctl --global cat "$unit" >/dev/null 2>&1; then
    systemctl --global enable "$unit"
  else
    echo "warning: user unit $unit not found, not enabled" >&2
  fi
done
