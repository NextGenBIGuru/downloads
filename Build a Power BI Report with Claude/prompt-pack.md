# Prompt pack: Build a Power BI Report with Claude

These are the 4 prompts from the video, in the order they appear on screen.

**Before you start**
- Install Git for Windows (git-scm.com) with the default options. On Windows, adding a plugin marketplace needs Git.
- In the Claude desktop app, start a new Claude Code session on your project folder and set permissions to **Manual**, so Claude asks before it changes anything.
- Add the plugin marketplace `microsoft/skills-for-fabric` (only add marketplaces you trust; this one is Microsoft's own) and install the **Powerbi authoring** plugin. Skip the plugins marked deprecated.
- Start from the semantic model from the previous video ("Power BI MCP Server with Claude" in this library), or from this project with the report pages deleted. Always work on a copy.
- Claude edits the report files directly. Save and close Power BI Desktop before each build prompt, then reopen the .pbip to see the result.

| # | Prompt |
|---|---|
| 1 | Read the semantic model in this project and propose a two-page report for a project controls manager: a portfolio overview and a project detail page. List each visual and the measures it uses. Don't build anything yet. |
| 2 | Changes before you build:<br>1. Sort the project health table with the at-risk projects at the top.<br>2. Add a small helper measure that colours the health status red, amber or green.<br>3. Skip the count of projects by health and Remaining Budget.<br>4. Page two: a project page with an S-curve of Planned Value, Earned Value and Actual Cost to Date by month, a project slicer and an SPI card, plus the budget vs actual chart titled "Budget vs actual cost to date". Drop the cost code matrix and top vendors.<br>Update the plan. Don't build anything yet. |
| 3 | Confirmed: slicer only, and page two as listed. Add the ranking measure so the order is At risk, Watch, On track.<br><br>Build page one as planned, using the company theme colours dark grey and yellow. Then validate the report files. |
| 4 | Build page two: the S-curve of Planned Value, Earned Value and Actual Cost to Date by month from the Date table, a project slicer, and a card with the selected project's SPI. Validate it. |

Claude's plan, its questions and its answers will not match the video word for word. Prompts 2 and 3 answer the questions Claude asked in the video; if it asks different ones, answer them in the same spirit. Check the result against the video: seven KPI cards on page one, and an SPI of 0.89 for Community Sports Centre on page two.
