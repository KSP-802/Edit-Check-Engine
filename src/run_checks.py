import pandas as pd, json, pathlib
base = pathlib.Path(".")
rules = json.load(open(base/"data/rules.json"))
ae = pd.read_csv(base/"data/ae.csv", parse_dates=["AESTDT","AEENDT"])
lb = pd.read_csv(base/"data/lb.csv")
queries = []
for r in rules:
    if r["domain"]=="AE":
        flagged = ae[ae["AEENDT"] < ae["AESTDT"]]
        for _,row in flagged.iterrows():
            queries.append((r["rule_id"], r["desc"], row["USUBJID"]))
    elif r["domain"]=="LB":
        mask = (lb["LBSTAT"]=="ABNORMAL") & (lb["LBORRES"].isna() | (lb["LBORRES"].astype(str)==""))
        flagged = lb[mask]
        for _,row in flagged.iterrows():
            queries.append((r["rule_id"], r["desc"], row["USUBJID"]))
out = pd.DataFrame(queries, columns=["Rule","Description","USUBJID"])
out.to_csv("outputs/query_log.csv", index=False)
print("✅ Wrote outputs/query_log.csv with", len(out), "queries")
