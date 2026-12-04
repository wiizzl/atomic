#!/bin/bash

k3s_channel="v1.37"
rancher="https://rpm.rancher.io"

dnf install -y \
  --repofrompath="rancher-k3s-common,$rancher/k3s/stable/common/coreos/noarch" \
  --setopt=rancher-k3s-common.gpgcheck=1 \
  --setopt=rancher-k3s-common.gpgkey="$rancher/public.key" \
  --repo=rancher-k3s-common \
  k3s-selinux

curl -fsSL -o /tmp/install.sh https://get.k3s.io

export INSTALL_K3S_CHANNEL="$k3s_channel"
export INSTALL_K3S_BIN_DIR=/usr/bin
export INSTALL_K3S_SYSTEMD_DIR=/usr/lib/systemd/system
export INSTALL_K3S_SKIP_SELINUX_RPM=true
export INSTALL_K3S_SKIP_ENABLE=true
export INSTALL_K3S_SKIP_START=true

INSTALL_K3S_EXEC=server sh /tmp/install.sh
INSTALL_K3S_EXEC=agent INSTALL_K3S_SKIP_DOWNLOAD=true sh /tmp/install.sh

rm /usr/bin/k3s-uninstall.sh /usr/bin/k3s-agent-uninstall.sh
