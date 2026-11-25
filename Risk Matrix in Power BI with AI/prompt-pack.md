# Prompt pack: Risk Matrix in Power BI with AI

These are the 5 prompts from the video, in the order they appear on screen.

**Before you start**
- Install Claude Code and Microsoft's Power BI plugin ("Powerbi authoring", from the `microsoft/skills-for-fabric` marketplace). The plugin adds the Power BI MCP server, which builds the model, and the report skill, which builds the page. The earlier video shows the setup: https://youtu.be/hkKcy1Eewjc
- Unzip the download (see README.md), open `Construction Portfolio.pbip` in Power BI Desktop, then open Claude Code on the same folder and set it to ask before it changes anything.
- Claude works on your files directly. Always work on a copy.
- The project in this download is the finished one. To follow the video from the start, remove the Risk page, the Risk, Likelihood and Impact tables and the three risk measures first, or start from the EP02 project in the library.

| # | Prompt |
|---|---|
| 1 | Load fact_risk.csv into the Power BI model and relate it to the projects. Add Likelihood and Impact tables from one to five, with labels from Rare to Almost certain and from Minor to Severe. Then create measures for risk count, average risk score, and residual risk score, where score is likelihood times impact. |
| 2 | Build a report page with a risk matrix: Likelihood on rows from 5 at the top to 1 at the bottom, Impact on columns from 1 to 5, the risk count in each cell, and the cell background green, amber or red by risk score. Above it, cards for the three measures. Add slicers for project and status, and a table of the risks in the selected cell. Validate it. |
| 3 | For the ten open risks with the highest score, draft a mitigation action of one or two sentences each: what to do, who owns it, and by when. Save them as a separate column called Mitigation draft, and don't change the original risk data. |
| 4 | The risks table on the Risk page doesn't show the mitigation drafts. Add the Mitigation draft column to it, right after Description, with the header "Mitigation draft (for review)", and let long text wrap. Don't change anything else on the page. |
| 5 | My risk reviews happen in Teams, with PowerPoint. Make a short PowerPoint deck from this model: the risk matrix as a native table coloured green, amber and red, the red risks by project, and the ten mitigation drafts, marked as drafts for review. 16:9, dark grey and yellow. Save it as risk-review.pptx in this folder. |

**Power BI Desktop and file changes:** Claude edits the project files (PBIP). If Power BI Desktop has unsaved changes, close it without saving and open the project again when Claude asks, so your work isn't overwritten.

**Check the result:** `python check/check_risk_counts.py` counts the risks per cell straight from the CSV (63 risks, 14 red in October). Add `--data november-update --status Open,Mitigating` for the November numbers (49 risks, 14 red).

Claude's answers will not match the video word for word. The mitigation drafts are drafts: a project manager reads every one and owns it.
