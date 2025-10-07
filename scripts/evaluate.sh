#!/usr/bin/env bash
set -euo pipefail

EXPERIMENT=${1:-"breast_cancer"}
MODEL_PATH=${2:-"models/model_${EXPERIMENT}.joblib"}
LOG_DIR="logs"
mkdir -p "$LOG_DIR"

echo "[eval] experiment=${EXPERIMENT} model=${MODEL_PATH}"

python -u src/evaluate.py   --experiment "$EXPERIMENT"   --model_path "$MODEL_PATH"   --metrics_path "$LOG_DIR/eval_metrics_${EXPERIMENT}.json"   2>&1 | tee "$LOG_DIR/eval_${EXPERIMENT}.log"
