-- Sales fact table
DROP TABLE IF EXISTS fact_sales;

CREATE TABLE fact_sales AS
SELECT
  InvoiceNo                  AS invoice_no,
  StockCode                  AS stock_code,
  CustomerID                 AS customer_id,
  Country                    AS country,
  InvoiceDate                AS invoice_datetime,
  substr(InvoiceDate, 1, 10) AS invoice_date,
  Quantity                   AS quantity,
  UnitPrice                  AS unit_price,
  Quantity * UnitPrice       AS line_amount
FROM raw_online_retail;
