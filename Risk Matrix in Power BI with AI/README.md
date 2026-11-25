# Risk Matrix in Power BI with AI

Turn a risk register into a 5x5 risk matrix in Power BI with Claude Code, draft mitigation actions for the top risks, build a PowerPoint deck for your Teams risk review, and refresh it with next month's register.

**[Download everything as one zip](https://github.com/NextGenBIGuru/downloads/raw/main/zips/Risk%20Matrix%20in%20Power%20BI%20with%20AI.zip)**

All data here is made up for teaching. There is no client or company data.

## What's inside

| Item | What it is |
|---|---|
| `Construction Portfolio.pbip` | The finished Power BI project (PBIP) with the Risk page. Open this file in Power BI Desktop |
| `data/` | The CSV files the model loads: the 8 projects, their costs and progress, the October risk register (`fact_risk.csv`, 63 risks) and the 10 mitigation drafts (`risk_mitigation_draft.csv`) |
| `november-update/fact_risk.csv` | The November register (same file name, same columns) for the refresh at the end of the video |
| `risk-review.pptx` | The 5-slide PowerPoint deck Claude made for the Teams risk review |
| `check/check_risk_counts.py` | Counts the risks per cell straight from the CSV, to check the matrix (Python 3, no extra packages) |
| `prompt-pack.md` | The 5 prompts from the video, in the order used |

## Before you open it

1. Unzip into `C:\NextGenBIGuru\`, so the data sits in `C:\NextGenBIGuru\Risk Matrix in Power BI with AI\data\`.
2. Using another folder? In Power BI Desktop: Transform data, then Manage parameters, and set **DataFolder** and **RiskDataFolder** to your `data` folder, written the same way as the current value (no backslash at the end). Then Refresh.
3. To try the refresh: copy `november-update\fact_risk.csv` over `data\fact_risk.csv`, then Home, Refresh.

Free to use for learning and in your own work. Please don't re-upload or sell these files.
