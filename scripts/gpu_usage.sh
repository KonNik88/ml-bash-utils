#!/usr/bin/env bash
set -euo pipefail

INTERVAL=${1:-10}
OUT="logs/sys_usage_$(date +%Y%m%d_%H%M%S).log"
mkdir -p logs

echo "[sys] logging every ${INTERVAL}s → $OUT"
while true; do
  NOW=$(date +"%F %T")
  if command -v top >/dev/null 2>&1 && command -v free >/dev/null 2>&1; then
    # Linux/WSL
    CPU=$(top -bn1 | grep "Cpu(s)" | awk '{print $2+$4}')
    MEM=$(free -m | awk 'NR==2{printf "%.1f", $3*100/$2 }')
    echo "$NOW cpu=${CPU:-NA}% mem=${MEM:-NA}%" >> "$OUT"
  elif command -v powershell.exe >/dev/null 2>&1; then
    # Windows Git Bash (PowerShell fallback). Use single quotes to avoid Bash expanding $.
    CPU=$(powershell.exe -NoProfile -Command "(Get-CimInstance Win32_Processor | Measure-Object -Property LoadPercentage -Average).Average" | tr -d '\r')
    MEM=$(powershell.exe -NoProfile -Command '$m=Get-CimInstance Win32_OperatingSystem; [math]::Round((($m.TotalVisibleMemorySize-$m.FreePhysicalMemory)*100.0)/$m.TotalVisibleMemorySize,1)' | tr -d '\r')
    echo "$NOW cpu=${CPU:-NA}% mem=${MEM:-NA}%" >> "$OUT"
  else
    echo "$NOW cpu=NA% mem=NA%" >> "$OUT"
  fi
  sleep "$INTERVAL"
done
