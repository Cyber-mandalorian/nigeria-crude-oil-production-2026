## Question
How did Nigeria's crude oil output change month by month in 2026, and which export streams account for most of it?

## What I did
- Cleaned the NUPRC PDF tables in Power Query (398 rows).
- Loaded them into SQLite and wrote 6 SQL queries (GROUP BY, JOIN, window function, subquery).
- Built a Power BI dashboard and one DAX measure.

## Findings
- Total crude rose from 1459.24 kbpd in January to 1522.42 in November (+4.3%), peaking at 1555.21 in June, with a dip to 1313.68 in February.
- The top 5 streams made up about 67% of November crude: Bonny 20.9%, Forcados 19.3%, Qua Iboe 10.7%, Escravos 8.4%, Bonga 7.5%.
- Condensate rose from 168.22 kbpd in January to 194.33 in November (+15.5%).

## Checks
Crude and condensate totals for January and November match the PDF totals within 0.02

## Limits
- Data is provisional.
- Bonga's February figure (2.02) is unexplained in the source.
- SIMULATED_downtime contains made-up numbers, used only to practise JOINs.
- Aje reported no production, so it has no rows.

## Files
- production.csv: cleaned data from the NUPRC report (398 rows)
- queries.sql: setup and 6 SQL queries (SQLite)
- ModuleA_NUPRC.pbix: Power BI dashboard
- ModuleA_production_analysis.xlsx: Excel workbook with pivot table, SUMIFS, XLOOKUP and dashboard.
- ModuleA_pandas.ipynb: the first three queries repeated in Python (pandas)
  
Source: NUPRC. Data is provisional.
