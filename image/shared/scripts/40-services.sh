#!/bin/bash

for scope in system user; do
  preset="/usr/lib/systemd/$scope-preset/50-atomic.preset"
  [[ -f "$preset" ]] || continue

  mapfile -t units < <(awk '$1 ~ /^(enable|disable)$/ { print $2 }' "$preset")
  ((${#units[@]})) || continue

  if [[ "$scope" == user ]]; then
    systemctl --global preset "${units[@]}"
  else
    systemctl preset "${units[@]}"
  fi
done
