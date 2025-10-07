import argparse, json, joblib
from sklearn.linear_model import LogisticRegression
from sklearn.model_selection import train_test_split
from sklearn.metrics import roc_auc_score, f1_score
from sklearn.preprocessing import StandardScaler
from sklearn.pipeline import make_pipeline

def load_data(experiment: str):
    if experiment == "breast_cancer":
        from sklearn.datasets import load_breast_cancer
        ds = load_breast_cancer(as_frame=True)
        X, y = ds.data, ds.target
        return X, y
    elif experiment == "wine":
        import pandas as pd
        df = pd.read_csv("data/winequality-red.csv", sep=";")
        X = df.drop(columns=["quality"])
        y = (df["quality"] >= 6).astype(int)
        return X, y
    else:
        raise ValueError("Unknown experiment: %s" % experiment)

def main():
    ap = argparse.ArgumentParser()
    ap.add_argument("--experiment", required=True)
    ap.add_argument("--seed", type=int, default=42)
    ap.add_argument("--model_path", required=True)
    ap.add_argument("--metrics_path", required=True)
    args = ap.parse_args()

    X, y = load_data(args.experiment)
    Xtr, Xte, ytr, yte = train_test_split(X, y, test_size=0.2, random_state=args.seed, stratify=y)

    model = make_pipeline(StandardScaler(with_mean=False), LogisticRegression(max_iter=200, n_jobs=1))
    model.fit(Xtr, ytr)
    proba = model.predict_proba(Xte)[:, 1]
    pred = (proba >= 0.5).astype(int)

    metrics = {
        "roc_auc": float(roc_auc_score(yte, proba)),
        "f1": float(f1_score(yte, pred)),
        "n_train": int(len(ytr)),
        "n_test": int(len(yte)),
    }
    with open(args.metrics_path, "w", encoding="utf-8") as f:
        json.dump(metrics, f, indent=2)

    joblib.dump(model, args.model_path)
    print("[train] saved model to:", args.model_path)
    print("[train] metrics:", metrics)

if __name__ == "__main__":
    main()
