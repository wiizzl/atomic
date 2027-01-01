# dev

Install it like the [server](../server/README.md#installation), with [`dev.bu`](dev.bu). With a disk image, keep the `linger` file of its `storage` section.

Then log in as `core` over SSH, join the tailnet and apply the dotfiles with the `dev` profile:

```sh
sudo tailscale up --operator=core --advertise-tags=tag:server
chezmoi init wiizzl --apply
```

`tag:server` must exist in the `tagOwners` of the tailnet policy.
