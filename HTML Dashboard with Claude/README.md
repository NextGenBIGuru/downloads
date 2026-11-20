# HTML Dashboard with Claude

Claude builds a full earned-value dashboard as one HTML file from five CSV files: KPI cards, CPI by project, a health table, an S-curve, Power BI-style slicers with cross-filtering, a PowerPoint deck for a Teams meeting and a "Load new data" button for next month. No Power BI needed.

Video link coming soon. · **[Download everything as one zip](https://github.com/NextGenBIGuru/downloads/raw/main/zips/HTML%20Dashboard%20with%20Claude.zip)**

All data here is made up for teaching. There is no client or company data.

## What's inside

| Item | What it is |
|---|---|
| `portfolio-evm-dashboard.html` | The finished dashboard from the video: slicers, cross-filtering, the 0.90 health rule and the Load new data button. Double-click to open it in any browser. It works offline |
| `portfolio-evm-dashboard-2026-11.html` | The copy saved with "Save updated copy" after loading the November files, with November built in |
| `portfolio-evm-review.pptx` | The 5-slide deck for the Teams meeting, with native PowerPoint charts (right-click a chart, then Edit Data) |
| `data/` | The five CSV files, to 31 Oct 2026 |
| `data-nov-2026/` | The November update: the same five files with one more month of costs and progress, to 30 Nov 2026 |
| `prompt-pack.md` | All 8 prompts from the video, in order |

## Try the refresh yourself

1. Open `portfolio-evm-dashboard.html`. The status date is 31 Oct 2026.
2. Click **Load new data** and select all five files in `data-nov-2026` together.
3. The status date moves to 30 Nov 2026 and every number recalculates (portfolio CPI 0.962, Logistics Hub Phase 2 now at risk).
4. Click **Save updated copy** to keep a new file with November built in. A browser page can't change its own file, so the loaded data is gone when you reopen the original.

Free to use for learning and in your own work. Please don't re-upload or sell these files.
