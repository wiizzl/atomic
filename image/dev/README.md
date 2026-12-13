A headless development machine, built on [uCore](https://projectucore.org) `ucore-minimal` and paired with the [dotfiles](https://github.com/wiizzl/dotfiles).

## Installation

There is no ISO: install [Fedora CoreOS](https://fedoraproject.org/coreos/) with the Ignition config made from [`dev.bu`](dev.bu), as for the [server](../server/README.md#installation). On first boot, it rebases to `ghcr.io/wiizzl/atomic:dev` unverified, reboots, rebases again to the signed image and reboots once more.

## After installation

1. Log in as `core` over SSH and join the tailnet, letting `core` configure Tailscale Serve for T3 Code:

   ```sh
   sudo tailscale up --operator=core
   ```

2. Apply the dotfiles, choosing the `dev` profile:

   ```sh
   chezmoi init wiizzl --apply
   ```
