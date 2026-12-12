A server, built on [uCore](https://projectucore.org) `ucore-minimal`.

## Installation

There is no ISO: install [Fedora CoreOS](https://fedoraproject.org/coreos/) with the Ignition config made from [`server.bu`](server.bu). On first boot, it rebases to `ghcr.io/wiizzl/atomic:server` unverified, reboots, rebases again to the signed image and reboots once more.

1. Put your SSH public key in `server.bu`, then make the Ignition config:

   ```sh
   podman run --rm -i quay.io/coreos/butane:release --pretty --strict < server.bu > server.ign
   ```

2. Boot the [Fedora CoreOS live ISO](https://fedoraproject.org/coreos/download) on the server, copy `server.ign` to it, then install and reboot:

   ```sh
   sudo coreos-installer install /dev/sdX --ignition-file server.ign
   sudo reboot
   ```

3. Wait for the two reboots, then log in as `core` over SSH. `rpm-ostree status` should show `ostree-image-signed:docker://ghcr.io/wiizzl/atomic:server`.

## Firewall

`firewalld` is disabled, as [k3s recommends](https://docs.k3s.io/installation/requirements#operating-systems): k3s manages its own iptables rules. The server is meant to sit behind the router of the local network.

## k3s

[k3s](https://k3s.io) and its SELinux policy are installed, but disabled: the provisioning of each machine decides whether it joins a cluster. The [official install script](https://docs.k3s.io/installation/configuration#configuration-with-install-script) creates the binary, the services and `k3s-killall.sh`; the uninstall scripts are left out, since the image cannot be changed in place.

The image follows the latest patch of the minor version set in [`20-k3s.sh`](scripts/20-k3s.sh). To upgrade Kubernetes, change it there.

To make the machine a node, write `/etc/rancher/k3s/config.yaml`, then enable the server or the agent:

```sh
sudo systemctl enable --now k3s.service       # server
sudo systemctl enable --now k3s-agent.service # agent
```

The services read extra environment variables from `/etc/default/<service>` or `/etc/sysconfig/<service>` (`k3s` or `k3s-agent`), not from `k3s.service.env`, which lives in the read-only `/usr`.

`kubectl` and `crictl` point to the `k3s` binary. uCore already ships containerd's `ctr`: use `k3s ctr` for the one of k3s.
