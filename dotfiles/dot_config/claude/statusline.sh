#!/usr/bin/env bash

IFS=$'\x1f' read -r dir model pct cost add del < <(
  jq -r '[
    (.workspace.current_dir // .cwd // ""),
    (.model.display_name // "Claude"),
    (.context_window.used_percentage // 0),
    (.cost.total_cost_usd // 0),
    (.cost.total_lines_added // 0),
    (.cost.total_lines_removed // 0)
  ] | map(tostring) | join("\u001f")'
)

dim=$'\033[2m'; rst=$'\033[0m'
sep=" ${dim}│${rst} "
out=""

if top=$(git -C "$dir" --no-optional-locks rev-parse --show-toplevel 2>/dev/null); then
  branch=$(git -C "$dir" --no-optional-locks branch --show-current 2>/dev/null)
  out="${top##*/}"
  [ -n "$branch" ] && out+=" ${dim}(${rst}\033[36m${branch}${rst}${dim})${rst}"
  out+="$sep"
fi

pct=$(printf '%.0f' "$pct"); [ "$pct" -gt 100 ] && pct=100
if [ "$pct" -ge 80 ]; then c=31; elif [ "$pct" -ge 50 ]; then c=33; else c=32; fi
filled=$((pct / 10))
bar=$(printf '%*s' "$filled" '' | sed 's/ /█/g')
empty=$(printf '%*s' $((10 - filled)) '' | sed 's/ /░/g')
out+="\033[${c}m${bar}${rst}${dim}${empty}${rst} \033[${c}m${pct}%${rst}"

out+="${sep}\$$(printf '%.2f' "$cost")"
out+="${sep}\033[32m+${add}${rst} \033[31m-${del}${rst}"

out+="${sep}\033[36m${model}${rst}"

printf '%b' "$out"
