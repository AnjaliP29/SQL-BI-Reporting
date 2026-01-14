-- Row count validation
SELECT
  (SELECT COUNT(*) FROM raw_online_retail) AS raw_rows,
  (SELECT COUNT(*) FROM fact_sales)        AS fact_rows;

-- Revenue validation
SELECT ROUND(SUM(Quantity * UnitPrice), 2) FROM raw_online_retail;
SELECT ROUND(SUM(line_amount), 2) FROM fact_sales;

-- Daily vs Monthly rollup validation
SELECT ROUND(SUM(total_revenue), 2) FROM vw_daily_kpis;
SELECT ROUND(SUM(total_revenue), 2) FROM vw_monthly_kpis;
