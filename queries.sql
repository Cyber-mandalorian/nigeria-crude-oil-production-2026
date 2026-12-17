-- Module A: NUPRC crude oil and condensate production, Jan-Nov 2026 (provisional data)
-- Source: NUPRC. SIMULATED_downtime is made-up data, labelled as SIMULATED.

-- Setup (run once): import production_clean.csv as table "production"
-- (DB Browser: File > Import > Table from CSV file, comma, column names in first line)
-- SIMULATED data: made-up numbers, used only to practise JOINs
DROP TABLE IF EXISTS SIMULATED_downtime;
CREATE TABLE SIMULATED_downtime (Stream TEXT, downtime_days REAL);
INSERT INTO SIMULATED_downtime VALUES
('BONNY', 2.0), ('FORCADOS', 3.5), ('QUA IBOE', 1.0), ('ESCRAVOS', 4.0), ('BONGA', 0.5);

-- Skeleton: SELECT (what to show), FROM (which table), JOIN (second table),
-- WHERE (filter rows), GROUP BY (one group per...), ORDER BY (sort), LIMIT (top N)


-- Query 1: monthly totals by liquid type.
SELECT MonthStart, LiquidType, ROUND(SUM(kbpd),2) AS total_kbpd
FROM production
GROUP BY MonthStart, LiquidType
ORDER BY MonthStart, LiquidType;

--Query 2: top 5 streams by average monthly production
SELECT Stream, LiquidType, ROUND(AVG(kbpd),2) AS avg_kbpd, COUNT(*) AS months_reported
FROM production
GROUP BY Stream, LiquidType
ORDER BY avg_kbpd DESC
LIMIT 5;

--Query 3: month-on-month change in crude production
SELECT MonthStart,
       ROUND(SUM(kbpd),2) AS total_kbpd,
       ROUND(SUM(kbpd) - LAG(SUM(kbpd)) OVER (ORDER BY MonthStart),2) AS change_kbpd
FROM production
WHERE LiquidType = 'Crude Oil'
GROUP BY MonthStart
ORDER BY MonthStart;

-- Query 4: average crude production per stream joined to SIMULATED downtime
SELECT p.Stream, ROUND(AVG(p.kbpd),2) AS avg_kbpd, d.downtime_days
FROM production p
JOIN SIMULATED_downtime d ON p.Stream = d.Stream
WHERE p.LiquidType = 'Crude Oil'
GROUP BY p.Stream, d.downtime_days
ORDER BY avg_kbpd DESC;

-- Query 5: same as Query 4 but LEFT JOIN keeps streams with no downtime data
SIMULATED downtime
SELECT p.Stream, ROUND(AVG(p.kbpd),2) AS avg_kbpd, d.downtime_days
FROM production p
LEFT JOIN SIMULATED_downtime d ON p.Stream = d.Stream
WHERE p.LiquidType = 'Crude Oil'
GROUP BY p.Stream, d.downtime_days
ORDER BY avg_kbpd DESC;

-- Query 6: each crude stream's share of November total crude (subquery)
SELECT Stream, kbpd,
       ROUND(100.0 * kbpd / (SELECT SUM(kbpd) FROM production WHERE LiquidType = 'Crude Oil' AND MonthStart LIKE '2026-11%'), 1) AS pct_of_total
FROM production
WHERE LiquidType = 'Crude Oil' AND MonthStart LIKE '2026-11%'
ORDER BY kbpd DESC
LIMIT 5;
