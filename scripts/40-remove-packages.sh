#!/bin/bash

# Removing these packages removes the ubuntu-* metapackages that depend on
# them: keep what those metapackages brought in from being autoremoved.
mapfile -t metas < <(
  dpkg-query -W -f='${Package} ${Status}\n' ubuntu-minimal ubuntu-standard ubuntu-server ubuntu-server-minimal 2>/dev/null |
    awk '/install ok installed/ { print $1 }'
)
if ((${#metas[@]})); then
  mapfile -t keep < <(
    apt-cache depends --installed --no-suggests --no-conflicts --no-breaks --no-replaces --no-enhances "${metas[@]}" |
      awk '$1 ~ /^(Depends|PreDepends|Recommends):$/ && $2 !~ /^</ { print $2 }' | sort -u
  )
  ((${#keep[@]})) && apt-mark manual "${keep[@]}"
fi

for pkg in cloud-init snapd multipath-tools htop nvtop tmux vim vim-tiny; do
  if dpkg-query -W -f='${Status}' "$pkg" 2>/dev/null | grep -q 'install ok installed'; then
    apt-get purge -y "$pkg"
  fi
done

cat >/etc/apt/preferences.d/no-snapd <<'PIN'
Package: snapd
Pin: release a=*
Pin-Priority: -10
PIN

rm -rf /etc/cloud /var/lib/cloud /snap /var/snap /var/lib/snapd
apt-get autoremove --purge -y
