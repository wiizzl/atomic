#!/bin/bash

# shellcheck source=/dev/null
codename="$(. /etc/os-release && echo "$VERSION_CODENAME")"
keyrings=/etc/apt/keyrings
sources=/etc/apt/sources.list.d
install -d -m 755 "$keyrings"

apt-get update
apt-get install -y curl gnupg jq

# Only bootstrap the keyring: once installed, the repository keeps it updated.
if ! dpkg-query -W -f='${Status}' nickh-archive-keyring 2>/dev/null | grep -q 'install ok installed'; then
  tmp="$(mktemp -d)"
  curl -fsSL -o "$tmp/noctalia-keyring.deb" https://pkg.noctalia.dev/deb/nickh-archive-keyring.deb
  apt-get install -y "$tmp/noctalia-keyring.deb"
  rm -rf "$tmp"
fi
curl -fsSL -o "$sources/noctalia-$codename.sources" "https://pkg.noctalia.dev/deb/noctalia-$codename.sources"

curl -fsSL https://raw.githubusercontent.com/imputnet/helium-linux/main/pubkey.asc | gpg --dearmor --yes -o "$keyrings/helium.gpg"
cat >"$sources/helium.sources" <<SOURCES
Types: deb
URIs: https://pkg.helium.computer/deb
Suites: stable
Components: main
Architectures: amd64
Signed-By: $keyrings/helium.gpg
SOURCES

curl -fsSL -o "$keyrings/docker.asc" https://download.docker.com/linux/ubuntu/gpg
cat >"$sources/docker.sources" <<SOURCES
Types: deb
URIs: https://download.docker.com/linux/ubuntu
Suites: $codename
Components: stable
Architectures: amd64
Signed-By: $keyrings/docker.asc
SOURCES

curl -fsSL https://mise.jdx.dev/gpg-key.pub | gpg --dearmor --yes -o "$keyrings/mise-archive-keyring.gpg"
echo "deb [signed-by=$keyrings/mise-archive-keyring.gpg arch=amd64] https://mise.jdx.dev/deb stable main" >"$sources/mise.list"

apt-get update
