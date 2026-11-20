# Sample data: construction project portfolio (synthetic)

All names, values and transactions here are **made up** for the tutorial. There's no client or company data. Data runs to 31 Oct 2026, with amounts in AED.

| File | Rows | Grain | Key columns |
|---|---|---|---|
| `dim_project.csv` | 8 | one per project | ProjectID, ProjectName, Sector, City, StartDate, PlannedFinish, ContractValueAED, ProjectManager |
| `dim_cost_code.csv` | 6 | one per cost code | CostCode, CostCategory, Discipline |
| `fact_budget.csv` | 48 | project × cost code | ProjectID, CostCode, BudgetAED |
| `fact_cost.csv` | 4,333 | one per cost transaction | TransactionID, PostingDate, ProjectID, CostCode, Vendor, CostType, AmountAED |
| `fact_progress.csv` | 160 | project × month end | ProjectID, MonthEnd, PlannedPctComplete, ActualPctComplete (cumulative, 0–1) |

The same five files as the Power BI videos in this library, so you can check the HTML dashboard against the Power BI model: portfolio CPI 0.957 and SPI 0.943 at 31 Oct 2026.

`../data-nov-2026/` holds the November update used for the refresh: 4,524 cost transactions (to 30 Nov 2026) and 168 progress rows. The project, cost code and budget files are unchanged.
