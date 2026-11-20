# Prompt pack: HTML Dashboard with Claude

These are the 8 prompts from the video, in the order they appear on screen. They were sent in the Claude desktop app, in a normal chat with the five CSV files from `data/` attached.

| # | Prompt |
|---|---|
| 1 | Here are five CSV files from a construction portfolio. Before building anything, tell me what each file holds, how they join, and which earned-value numbers we can calculate per project: planned value, earned value, actual cost, CPI and SPI. |
| 2 | Build a one-page HTML dashboard from this data for a project controls manager. Four KPI cards: portfolio CPI, SPI, cost variance and estimate at completion. A bar chart of CPI by project. A project health table with the at-risk projects first. And an S-curve of planned value, earned value and actual cost by month, for the project I pick. One single HTML file, no external libraries, so it works offline. Use dark grey and yellow. |
| 3 | Show me how you calculated the portfolio CPI, step by step, with the totals you used, so I can check it against my Power BI model. |
| 4 | Use the same health rule as my Power BI report: At risk if CPI or SPI is below 0.90, Watch if either is below 1.00, otherwise On track. Test the unrounded values, not the rounded ones. Update the dashboard and show the rule on the page under the health table. |
| 5 | Add slicers like in Power BI, in a bar across the top: an as-of month that defaults to the latest month, and filters for sector, city and project manager. Every KPI card, the CPI chart, the health table and the S-curve should follow them, and the project picker should only list the projects that pass the filters. |
| 6 | One thing is confusing: the S-curve has its own project picker, separate from the slicers. Make it work like Power BI. Move the project choice into the slicer bar as a Project slicer and remove the picker from the S-curve. When no project is selected, show the portfolio S-curve for the filtered projects. Picking a project, or clicking a project's bar or row, should filter everything on the page. |
| 7 | My project reviews happen in Teams, with PowerPoint. Turn this into a short PowerPoint deck from the same numbers: a KPI summary slide, CPI by project, the health table with the at-risk projects first, and the S-curve of each at-risk project. Use native PowerPoint charts so I can edit them, 16:9, dark grey and yellow. Also give me a one-page PDF of the dashboard that I can send before the meeting. |
| 8 | Right now this dashboard is a snapshot of October. Add a "Load new data" button so I can refresh it myself when next month's five CSVs arrive: I pick the files, it checks they have the columns it needs, recalculates everything, and moves the as-of month to the latest month in the data. Keep it one HTML file, no libraries, working offline. |

Claude's answers and its layout will not match the video word for word. Check the numbers instead: portfolio CPI 0.957, SPI 0.943, cost variance −30.4m and EAC 766.3m at 31 Oct 2026. If Claude picks its own health rule after prompt 2 (in the video it used 0.95), prompt 4 sets yours.
