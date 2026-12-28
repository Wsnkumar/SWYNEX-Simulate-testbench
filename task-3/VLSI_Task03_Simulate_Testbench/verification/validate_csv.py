import csv
from pathlib import Path
root=Path(__file__).resolve().parents[1]
out=[]
with (root/"data/practice-data.csv").open(newline="") as f:
 for row in csv.DictReader(f):
  try:
   v={}
   for k in ("reset","enable","input_a","input_b"):
    raw=row.get(k,"")
    if raw is None or raw.strip()=="": raise ValueError("Missing "+k)
    v[k]=int(raw)
    if v[k] not in (0,1): raise ValueError(k+" must be 0 or 1")
   exp=int(row["expected_output"])
   obs=0 if v["reset"] else v["enable"]&v["input_a"]&v["input_b"]
   status="PASS" if exp==obs else "FAIL"; note="Valid input"
  except Exception as ex:
   exp=row.get("expected_output",""); obs=""; status="REJECTED"; note=str(ex)
  out.append([row.get("case_id",""),exp,obs,status,note])
with (root/"results/csv-validation-results.csv").open("w",newline="") as f:
 w=csv.writer(f); w.writerow(["case_id","expected_result","observed_result","status","notes"]); w.writerows(out)
for x in out: print(x)
