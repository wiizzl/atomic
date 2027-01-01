# server

## Installation

Put your SSH public key in [`server.bu`](server.bu). For a disk image, also remove its `storage` and `systemd` sections. Then make the Ignition config:

```sh
podman run --rm -i quay.io/coreos/butane:release --pretty --strict < server.bu > server.ign
```

- **VM**: give `server.ign` to the [disk image](../../README.md) of your platform: [Proxmox](https://docs.fedoraproject.org/en-US/fedora-coreos/provisioning-proxmoxve/), [QEMU](https://docs.fedoraproject.org/en-US/fedora-coreos/provisioning-libvirt/) or [OpenStack](https://docs.fedoraproject.org/en-US/fedora-coreos/provisioning-openstack/).
- **Bare metal**: boot the [Fedora CoreOS ISO](https://fedoraproject.org/coreos/download), run `sudo coreos-installer install /dev/sdX --ignition-file server.ign` and reboot. It reboots twice more to switch to the signed image.

Log in as `core` over SSH.

## k3s

[k3s](https://k3s.io) is installed but disabled. Write `/etc/rancher/k3s/config.yaml`, then enable one of them:

```sh
sudo systemctl enable --now k3s.service       # server
sudo systemctl enable --now k3s-agent.service # agent
```

- Extra environment variables go in `/etc/default/k3s` or `/etc/default/k3s-agent`.
- `ctr` is the one of uCore: use `k3s ctr`.
- To upgrade Kubernetes, change the version in [`20-k3s.sh`](scripts/20-k3s.sh).
- `firewalld` is disabled, as k3s recommends: keep the server behind a router.
