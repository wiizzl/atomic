#!/bin/bash
set -euo pipefail

[[ $EUID -eq 0 ]] || exec sudo "$0" "$@"

# shellcheck source=/dev/null
. /etc/os-release
if [[ $ID != ubuntu || $VERSION_CODENAME != resolute ]]; then
  echo "This script targets Ubuntu 26.04 LTS (resolute), not $PRETTY_NAME." >&2
  exit 1
fi

if [[ -z ${SUDO_USER:-} || $SUDO_USER == root ]]; then
  echo "Run it with sudo from your own account." >&2
  exit 1
fi

ctx="$(cd "${BASH_SOURCE%/*}" && pwd)"
export DEBIAN_FRONTEND=noninteractive
export ATOMIC_USER="$SUDO_USER"

while IFS= read -r -d '' file; do
  install -D -m "$(stat -c %a "$file")" "$file" "/${file#"$ctx/rootfs/"}"
done < <(find "$ctx/rootfs" -type f -print0)

for step in "$ctx"/scripts/[0-9][0-9]-*.sh; do
  echo "==> ${step##*/}"
  bash -euxo pipefail "$step"
done

echo "Done: reboot to start on the login screen."
