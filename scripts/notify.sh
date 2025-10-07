#!/usr/bin/env bash

# auto-load .env if present
if [[ -f ".env" ]]; then
  set -a
  source ./.env
  set +a
fi

set -euo pipefail

MSG=${1:-"Job finished"}
if [[ -z "${TELEGRAM_TOKEN:-}" || -z "${TELEGRAM_CHAT:-}" ]]; then
  echo "Please set TELEGRAM_TOKEN and TELEGRAM_CHAT env vars"; exit 1
fi

curl -s "https://api.telegram.org/bot${TELEGRAM_TOKEN}/sendMessage" \
  -d chat_id="${TELEGRAM_CHAT}" \
  -d text="$MSG" >/dev/null

echo "[notify] sent"
