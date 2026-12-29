My workstation on Ubuntu 26.04 LTS, paired with the [dotfiles](https://github.com/wiizzl/dotfiles).

Ubuntu Server is the base: it has no desktop to remove first. The script adds the desktop (greetd, Umbriel, Noctalia, Luciole), the tools and the defaults.

## Installation

1. Install [Ubuntu Server 26.04 LTS](https://ubuntu.com/download/server) and choose the minimized install.
2. Log in, then get this repository and run the script:

   ```sh
   git clone -b work https://github.com/wiizzl/atomic.git
   sudo atomic/install.sh
   ```

3. Apply the dotfiles, choosing the `work` profile:

   ```sh
   chezmoi init wiizzl --apply
   ```

4. Reboot, then log in from the login screen.

The script can be run again: it overwrites the files it manages.
