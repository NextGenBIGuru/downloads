# Sample data: construction project portfolio (synthetic)

All names, values and transactions here are **made up** for the tutorial. There's no client or company data. Data runs to 31 Oct 2026, with amounts in AED.

| File | Rows | Grain | Key columns |
|---|---|---|---|
| `dim_project.csv` | 8 | one per project | ProjectID, ProjectName, Sector, City, StartDate, PlannedFinish, ContractValueAED, ProjectManager |
| `dim_cost_code.csv` | 6 | one per cost code | CostCode, CostCategory, Discipline |
| `fact_budget.csv` | 48 | project × cost code | ProjectID, CostCode, BudgetAED |
| `fact_cost.csv` | 4,333 | one per cost transaction | TransactionID, PostingDate, ProjectID, CostCode, Vendor, CostType, AmountAED |
| `fact_progress.csv` | 160 | project × month end | ProjectID, MonthEnd, PlannedPctComplete, ActualPctComplete (cumulative, 0–1) |

## How this video uses it

The same five files as the model video. The semantic model built there (tables, Date table, relationships and the earned-value measures) is included in this project, and Claude builds the two report pages on top of it.

The story built into the data: some projects run over budget and some run behind schedule, so the report has real findings to show, such as Palm Grove Villas being at risk at the end of August 2025 and the Community Sports Centre running behind schedule.
