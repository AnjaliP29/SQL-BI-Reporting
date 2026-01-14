-- Customer dimension
DROP TABLE IF EXISTS dim_customer;
CREATE TABLE dim_customer AS
SELECT DISTINCT
  CustomerID AS customer_id
FROM raw_online_retail
WHERE CustomerID IS NOT NULL;

-- Product dimension (one row per stock_code)
DROP TABLE IF EXISTS dim_product;
CREATE TABLE dim_product AS
SELECT
  StockCode AS stock_code,
  MAX(Description) AS product_description
FROM raw_online_retail
WHERE StockCode IS NOT NULL
GROUP BY StockCode;

-- Country dimension
DROP TABLE IF EXISTS dim_country;
CREATE TABLE dim_country AS
SELECT DISTINCT
  Country AS country
FROM raw_online_retail
WHERE Country IS NOT NULL;
