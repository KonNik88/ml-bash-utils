# ML Bash Utils — Lightweight ML Automation with Bash
[![Python](https://img.shields.io/badge/python-3.11-blue.svg)](https://www.python.org/)
[![License: MIT](https://img.shields.io/badge/License-MIT-green.svg)](./LICENSE)

A small portfolio-ready project that demonstrates how **Bash scripting** can automate typical **Data Science / ML engineering tasks**: training a model, evaluating it, logging metrics, monitoring system usage, and sending notifications.

The project uses the **Breast Cancer dataset** from scikit-learn and a simple Logistic Regression model. Focus is not on the ML itself, but on **wrapping workflows into reproducible Bash utilities**.

---

## What's inside

- `scripts/train.sh` — run training, save model + metrics  
- `scripts/evaluate.sh` — evaluate saved model on the dataset  
- `scripts/gpu_usage.sh` — log CPU/MEM usage at intervals  
- `scripts/notify.sh` — send a Telegram notification when a job finishes  
- `src/train.py` — training logic (LogReg, metrics)  
- `src/evaluate.py` — evaluation logic  
- `requirements.txt` — minimal dependencies

---

## How to run

```bash
# 1) Create and activate a virtual env
python -m venv .venv && source .venv/bin/activate
pip install -r requirements.txt

# 2) Train model (Breast Cancer dataset)
./scripts/train.sh breast_cancer

# 3) Evaluate model
./scripts/evaluate.sh breast_cancer

# 4) Monitor system usage every 5 sec
./scripts/gpu_usage.sh 5

# 5) Send Telegram notification
export TELEGRAM_TOKEN=xxx
export TELEGRAM_CHAT=123456
./scripts/notify.sh "Training OK"
```

Logs and metrics are saved under `logs/`, models under `models/`.

---

## Why this project?

- Shows an **engineering mindset**: using Bash to orchestrate ML pipelines  
- Lightweight and **easy to reproduce**  
- Easy to extend:
  - other datasets (e.g., Wine Quality)
  - Docker build scripts
  - housekeeping scripts (`clean_data.sh`, `split_data.sh`)
  - cron jobs for scheduling

---

## Project structure

```
ml-bash-utils/
├─ logs/
├─ models/
├─ scripts/
│  ├─ train.sh
│  ├─ evaluate.sh
│  ├─ gpu_usage.sh
│  └─ notify.sh
├─ src/
│  ├─ train.py
│  └─ evaluate.py
├─ requirements.txt
├─ .gitignore
└─ LICENSE
```

---

## Repo metadata

- **Name**: `ml-bash-utils`  
- **Description**: *Lightweight Bash utilities for ML engineers: training, evaluation, logging, monitoring, and notifications (Breast Cancer dataset).*  
- **Topics/Tags**: `bash`, `machine-learning`, `mlops`, `automation`, `scikit-learn`, `portfolio-project`
