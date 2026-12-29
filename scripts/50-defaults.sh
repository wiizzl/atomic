#!/bin/bash

if grep -q '^#\?\s*SHELL=' /etc/default/useradd; then
  sed -i -E 's|^#?\s*SHELL=.*|SHELL=/usr/bin/fish|' /etc/default/useradd
else
  echo 'SHELL=/usr/bin/fish' >>/etc/default/useradd
fi
sed -i -E 's|^#?\s*DSHELL=.*|DSHELL=/usr/bin/fish|' /etc/adduser.conf

if ! grep -qs 'renderer: NetworkManager' /etc/netplan/*.yaml; then
  install -d -m 700 /etc/netplan.server
  find /etc/netplan -maxdepth 1 -name '*.yaml' -exec mv -t /etc/netplan.server {} +
  install -m 600 /dev/stdin /etc/netplan/01-network-manager-all.yaml <<'NETPLAN'
network:
  version: 2
  renderer: NetworkManager
NETPLAN
fi

usermod -aG docker,libvirt,kvm "$ATOMIC_USER"

glib-compile-schemas /usr/share/glib-2.0/schemas

flatpak remote-add --system --if-not-exists flathub https://dl.flathub.org/repo/flathub.flatpakrepo
flatpak install --system --noninteractive --or-update flathub \
  org.gtk.Gtk3theme.adw-gtk3//3.22 \
  org.gtk.Gtk3theme.adw-gtk3-dark//3.22 \
  com.github.tchx84.Flatseal \
  it.mijorus.gearlever \
  io.github.flattool.Warehouse \
  org.gnome.Loupe
