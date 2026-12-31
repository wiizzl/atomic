#!/bin/bash
tmp="$(mktemp -d)"
trap 'rm -rf "$tmp"' EXIT

latest() {
  curl -fsSL "https://api.github.com/repos/$1/releases/latest" | jq -r .tag_name
}

curl -fsSL -o "$tmp/foot.deb" https://launchpad.net/ubuntu/+archive/primary/+files/foot_1.29.0-1_amd64.deb
echo "39bdea7e5260f9a321f40199ba9285636dd8f3fc6a3b90790d423afea32392fa  $tmp/foot.deb" | sha256sum -c
apt-get install -y "$tmp/foot.deb"

curl -fsSL https://get.chezmoi.io | sh -s -- -b /usr/local/bin

version="$(latest lassekongo83/adw-gtk3)"
curl -fsSL -o "$tmp/adw-gtk3.tar.xz" "https://github.com/lassekongo83/adw-gtk3/releases/download/$version/adw-gtk3$version.tar.xz"
rm -rf /usr/local/share/themes/adw-gtk3 /usr/local/share/themes/adw-gtk3-dark
install -d /usr/local/share/themes
tar -xf "$tmp/adw-gtk3.tar.xz" -C /usr/local/share/themes

version="$(latest ryanoasis/nerd-fonts)"
curl -fsSL -o "$tmp/JetBrainsMono.tar.xz" "https://github.com/ryanoasis/nerd-fonts/releases/download/$version/JetBrainsMono.tar.xz"
rm -rf /usr/local/share/fonts/JetBrainsMonoNerdFont
install -d /usr/local/share/fonts/JetBrainsMonoNerdFont
tar -xf "$tmp/JetBrainsMono.tar.xz" -C /usr/local/share/fonts/JetBrainsMonoNerdFont
fc-cache -f

ln -sf /usr/bin/batcat /usr/local/bin/bat
ln -sf /usr/bin/fdfind /usr/local/bin/fd
