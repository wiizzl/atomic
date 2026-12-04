A server, built on [uCore](https://projectucore.org) `ucore-minimal`.

There is no ISO: install Fedora CoreOS with an Ignition config that rebases to `ghcr.io/wiizzl/atomic:server`, as the [uCore documentation](https://projectucore.org/docs/first-install) describes.

## k3s

[k3s](https://k3s.io) and its SELinux policy are installed, but disabled: the provisioning of each machine decides whether it joins a cluster. The [official install script](https://docs.k3s.io/installation/configuration#configuration-with-install-script) creates the binary, the services and `k3s-killall.sh`; the uninstall scripts are left out, since the image cannot be changed in place.

The image follows the latest patch of the minor version set in [`20-k3s.sh`](scripts/20-k3s.sh). To upgrade Kubernetes, change it there, one minor version at a time.

To make the machine a node, write `/etc/rancher/k3s/config.yaml`, then enable the server or the agent:

```sh
sudo systemctl enable --now k3s.service       # server
sudo systemctl enable --now k3s-agent.service # agent
```

`kubectl` and `crictl` point to the `k3s` binary. uCore already ships containerd's `ctr`: use `k3s ctr` for the one of k3s.
