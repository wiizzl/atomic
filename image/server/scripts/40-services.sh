#!/bin/bash

preset=/usr/lib/systemd/system-preset/50-server.preset
mapfile -t units < <(awk '$1 ~ /^(enable|disable)$/ { print $2 }' "$preset")
systemctl preset "${units[@]}"
