-- Daily KPIs
DROP VIEW IF EXISTS vw_daily_kpis;
CREATE VIEW vw_daily_kpis AS
SELECT
  invoice_date,
  ROUND(SUM(line_amount), 2)                                    AS total_revenue,
  COUNT(DISTINCT invoice_no)                                    AS total_orders,
  SUM(quantity)                                                 AS total_units,
  ROUND(SUM(line_amount) * 1.0 / COUNT(DISTINCT invoice_no), 2) AS avg_order_value
FROM fact_sales
WHERE invoice_date IS NOT NULL
GROUP BY invoice_date;

-- Monthly KPIs
DROP VIEW IF EXISTS vw_monthly_kpis;
CREATE VIEW vw_monthly_kpis AS
SELECT
  substr(invoice_date, 7, 4) || '-' || substr(invoice_date, 4, 2) AS year_month,
  ROUND(SUM(line_amount), 2)                                      AS total_revenue,
  COUNT(DISTINCT invoice_no)                                      AS total_orders,
  ROUND(SUM(line_amount) * 1.0 / COUNT(DISTINCT invoice_no), 2)   AS avg_order_value
FROM fact_sales
WHERE invoice_date IS NOT NULL
GROUP BY year_month;

-- Country KPIs
DROP VIEW IF EXISTS vw_country_kpis;
CREATE VIEW vw_country_kpis AS
SELECT
  country,
  ROUND(SUM(line_amount), 2) AS total_revenue,
  COUNT(DISTINCT invoice_no) AS total_orders
FROM fact_sales
WHERE invoice_date IS NOT NULL
GROUP BY country;
