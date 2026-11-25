"""EP05 check: count risks straight from fact_risk.csv, to compare with the Power BI matrix.

Run:  python check_risk_counts.py                          (October register, whole portfolio)
      python check_risk_counts.py P03                      (one project, as with the slicer)
      python check_risk_counts.py --data november-update   (the November update, after the refresh)
      python check_risk_counts.py --status Open,Mitigating (as with a status slicer)
Options can be combined. Score = Likelihood x Impact.
Bands: Low 1-4 (green), Medium 5-12 (amber), High 15-25 (red).
"""
import argparse, csv
from pathlib import Path

ap = argparse.ArgumentParser()
ap.add_argument("project", nargs="?", help="ProjectID, for example P03")
ap.add_argument("--data", default="data", help="folder next to check\\ that holds fact_risk.csv")
ap.add_argument("--status", help="comma-separated statuses to keep, for example Open,Mitigating")
a = ap.parse_args()

rows = list(csv.DictReader((Path(__file__).resolve().parent.parent / a.data / "fact_risk.csv").open(encoding="utf-8")))
if a.project:
    rows = [r for r in rows if r["ProjectID"] == a.project]
if a.status:
    keep = {s.strip() for s in a.status.split(",")}
    rows = [r for r in rows if r["Status"] in keep]

def band(s): return "High" if s >= 15 else "Medium" if s >= 5 else "Low"

print(f"File: {a.data}\\fact_risk.csv" + (f"   project {a.project}" if a.project else "") + (f"   status {a.status}" if a.status else ""))
print(f"Risks: {len(rows)}")
print("\nRisk count by cell (Likelihood 5 at the top, Impact 1 to 5 left to right)")
print("        " + "".join(f"I{i:<4}" for i in range(1, 6)))
for l in range(5, 0, -1):
    cells = [sum(1 for r in rows if int(r["Likelihood"]) == l and int(r["Impact"]) == i) for i in range(1, 6)]
    print(f"  L{l}    " + "".join(f"{c or '.':<5}" for c in cells))

for label, key_l, key_i in (("Inherent", "Likelihood", "Impact"), ("Residual", "ResidualLikelihood", "ResidualImpact")):
    scores = [int(r[key_l]) * int(r[key_i]) for r in rows]
    counts = {b: sum(1 for s in scores if band(s) == b) for b in ("High", "Medium", "Low")}
    avg = sum(scores) / len(scores) if scores else 0
    print(f"\n{label}: average score {avg:.2f}; High (red) {counts['High']}, Medium (amber) {counts['Medium']}, Low (green) {counts['Low']}")

print("\nRed risks (score 15+) by project")
by = {}
for r in rows:
    if int(r["Likelihood"]) * int(r["Impact"]) >= 15:
        by[r["ProjectID"]] = by.get(r["ProjectID"], 0) + 1
for p, c in sorted(by.items(), key=lambda x: (-x[1], x[0])):
    print(f"  {p}: {c}")

open_top = sorted((r for r in rows if r["Status"] == "Open"),
                  key=lambda r: (-int(r["Likelihood"]) * int(r["Impact"]), r["RiskID"]))[:10]
print("\nTop 10 open risks by score (the ones prompt p-03 drafts mitigations for)")
for r in open_top:
    print(f"  {r['RiskID']} {r['ProjectID']} score {int(r['Likelihood'])*int(r['Impact']):>2}  {r['Description']}")
