#!/usr/bin/env bash
set -euo pipefail

if ! meminfo="$(awk '
  /^MemTotal:/     { total = $2 }
  /^MemAvailable:/ { avail = $2 }
  END {
    if (!total) exit 1
    used = total - avail
    printf "%.1f %.1f %d%\n", used / 1048576, total / 1048576, used * 100 / total
  }
' /proc/meminfo 2>/dev/null)"; then
  printf '{"text":""}\n'
  exit 0
fi

read -r ram_used ram_total ram_pct <<< "$meminfo"
printf '{"text":"RAM %s/%sGiB %s"}\n' "$ram_used" "$ram_total" "$ram_pct"
