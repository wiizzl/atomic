# atomic

My [bootc](https://bootc-dev.github.io/bootc) images, rebuilt weekly and paired with my [dotfiles](https://github.com/wiizzl/dotfiles).

| Image                    | For                         | Base                                                     | Download                                                                                                                                                                                                      |
| ------------------------ | --------------------------- | -------------------------------------------------------- | ------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- |
| [`pier`](image/pier)     | My workstation              | [Universal Blue](https://universal-blue.org) `base-main` | [ISO](https://atomic.houlliere.com/atomic-pier.iso)                                                                                                                                                           |
| [`family`](image/family) | A KDE desktop for my family | [Aurora](https://getaurora.dev)                          | [ISO](https://atomic.houlliere.com/atomic-family.iso)                                                                                                                                                         |
| [`dev`](image/dev)       | A headless dev machine      | [uCore](https://projectucore.org) `ucore-minimal`        | [Proxmox](https://atomic.houlliere.com/atomic-dev-proxmoxve.qcow2), [QEMU](https://atomic.houlliere.com/atomic-dev-qemu.qcow2), [OpenStack](https://atomic.houlliere.com/atomic-dev-openstack.qcow2)          |
| [`server`](image/server) | My servers                  | [uCore](https://projectucore.org) `ucore-minimal`        | [Proxmox](https://atomic.houlliere.com/atomic-server-proxmoxve.qcow2), [QEMU](https://atomic.houlliere.com/atomic-server-qemu.qcow2), [OpenStack](https://atomic.houlliere.com/atomic-server-openstack.qcow2) |

Add `.sha256` to a link for its checksum. The ISOs need an internet connection to install; the disk images need an [Ignition config](image/server/README.md#installation).

Already on Fedora Atomic? Switch, reboot, then switch again to require signed images:

```sh
sudo bootc switch ghcr.io/wiizzl/atomic:<image>
systemctl reboot
sudo bootc switch --enforce-container-sigpolicy ghcr.io/wiizzl/atomic:<image>
```
