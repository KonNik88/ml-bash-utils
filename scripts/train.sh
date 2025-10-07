#!/usr/bin/env bash
set -euo pipefail

EXPERIMENT=${1:-"breast_cancer"}   # breast_cancer | wine
SEED=${SEED:-42}
MODEL_DIR="models"
LOG_DIR="logs"
mkdir -p "$MODEL_DIR" "$LOG_DIR"

echo "[train] experiment=${EXPERIMENT} seed=${SEED}"

python -u src/train.py   --experiment "$EXPERIMENT"   --seed "$SEED"   --model_path "$MODEL_DIR/model_${EXPERIMENT}.joblib"   --metrics_path "$LOG_DIR/train_metrics_${EXPERIMENT}.json"   2>&1 | tee "$LOG_DIR/train_${EXPERIMENT}.log"
