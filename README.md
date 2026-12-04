# atomic

My Fedora Atomic setup: custom [bootc](https://bootc-dev.github.io/bootc) images for my machines, and [`chezmoi`](https://chezmoi.io) for my dotfiles.

- [`image`](image) builds the systems, rebuilt weekly and published to `ghcr.io/wiizzl/atomic`.
- [`dotfiles`](dotfiles) holds my user settings and tools.

## Images

| Tag                                | Base                                                       | For                                                  |
| ---------------------------------- | ---------------------------------------------------------- | ---------------------------------------------------- |
| [`pier`](image/pier)               | [Universal Blue](https://universal-blue.org) `base-main`   | My workstation, paired with the [dotfiles](dotfiles) |
| [`pier-nvidia`](image/pier#nvidia) | [Universal Blue](https://universal-blue.org) `base-nvidia` | The same workstation with the NVIDIA drivers         |
| [`family`](image/family)           | [Aurora](https://getaurora.dev)                            | A ready-to-use KDE desktop for my family             |
| [`server`](image/server)           | [uCore](https://projectucore.org) `ucore-minimal`          | My servers                                           |

## Installation

Download the ISO of the image, write it to a USB drive and boot from it while connected to the internet: the installer pulls the image from the registry. The installer asks for the language, keyboard, disk and user.

- [`atomic-pier.iso`](https://atomic.houlliere.com/atomic-pier.iso) ([sha256](https://atomic.houlliere.com/atomic-pier.iso.sha256))
- [`atomic-pier-nvidia.iso`](https://atomic.houlliere.com/atomic-pier-nvidia.iso) ([sha256](https://atomic.houlliere.com/atomic-pier-nvidia.iso.sha256))
- [`atomic-family.iso`](https://atomic.houlliere.com/atomic-family.iso) ([sha256](https://atomic.houlliere.com/atomic-family.iso.sha256))

Already on Fedora Atomic? Switch instead and reboot:

```sh
sudo bootc switch ghcr.io/wiizzl/atomic:<tag>
systemctl reboot
```

After the reboot, require signed images, as the ISO does:

```sh
sudo bootc switch --enforce-container-sigpolicy ghcr.io/wiizzl/atomic:<tag>
```

Some images need a few extra steps after installation, described in their directory.

### Dotfiles only

To get only my user settings and tools on any Linux, see [`dotfiles`](dotfiles).
