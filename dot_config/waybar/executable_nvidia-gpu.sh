#!/usr/bin/env bash
set -euo pipefail

if ! stats="$(nvidia-smi --query-gpu=utilization.gpu,temperature.gpu,memory.used,memory.total --format=csv,noheader,nounits 2>/dev/null)"; then
  printf '{"text":""}\n'
  exit 0
fi

stats="$(printf '%s\n' "$stats" | head -n1)"

if [ -z "$stats" ]; then
  printf '{"text":""}\n'
  exit 0
fi

IFS=',' read -r load temp vram_used vram_total <<< "$stats"
load="${load//[[:space:]]/}"
temp="${temp//[[:space:]]/}"
vram_used="${vram_used//[[:space:]]/}"
vram_total="${vram_total//[[:space:]]/}"

printf '{"text":"GPU %s%% %s°C VRAM %s/%sMiB"}\n' "$load" "$temp" "$vram_used" "$vram_total"
