import argparse, json, joblib
from sklearn.metrics import roc_auc_score, f1_score
from train import load_data

def main():
    ap = argparse.ArgumentParser()
    ap.add_argument("--experiment", required=True)
    ap.add_argument("--model_path", required=True)
    ap.add_argument("--metrics_path", required=True)
    args = ap.parse_args()

    X, y = load_data(args.experiment)
    model = joblib.load(args.model_path)
    proba = model.predict_proba(X)[:, 1]
    pred = (proba >= 0.5).astype(int)

    metrics = {
        "roc_auc_full": float(roc_auc_score(y, proba)),
        "f1_full": float(f1_score(y, pred)),
        "n": int(len(y)),
    }
    with open(args.metrics_path, "w", encoding="utf-8") as f:
        json.dump(metrics, f, indent=2)
    print("[eval] metrics:", metrics)

if __name__ == "__main__":
    main()
