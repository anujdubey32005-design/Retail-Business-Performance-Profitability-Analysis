-- Retail Business Performance & Profitability Analysis
-- Dataset: retail_transactions.csv (synthetic practice dataset)
-- Database: retail_analysis

CREATE DATABASE IF NOT EXISTS retail_analysis;
USE retail_analysis;

DROP TABLE IF EXISTS retail_transactions;
CREATE TABLE retail_transactions (
  order_id VARCHAR(20) PRIMARY KEY,
  order_date DATE,
  region VARCHAR(30),
  category VARCHAR(50),
  subcategory VARCHAR(50),
  product VARCHAR(100),
  unit_price DECIMAL(12,2),
  quantity INT,
  discount DECIMAL(5,2),
  sales DECIMAL(14,2),
  cost DECIMAL(14,2),
  profit DECIMAL(14,2),
  inventory_days INT,
  season VARCHAR(20)
);

-- Import retail_transactions.csv using MySQL Workbench:
-- Server > Data Import (or Table Data Import Wizard), select the CSV,
-- map columns to retail_transactions, and confirm the date format YYYY-MM-DD.

-- 1. Check records and missing values
SELECT COUNT(*) AS total_rows FROM retail_transactions;
SELECT
  SUM(region IS NULL) AS missing_region,
  SUM(subcategory IS NULL) AS missing_subcategory,
  SUM(inventory_days IS NULL) AS missing_inventory_days
FROM retail_transactions;

-- 2. Overall business KPIs
SELECT
  ROUND(SUM(sales),2) AS total_sales,
  ROUND(SUM(profit),2) AS total_profit,
  ROUND(100*SUM(profit)/NULLIF(SUM(sales),0),2) AS profit_margin_pct,
  COUNT(DISTINCT order_id) AS total_orders,
  ROUND(SUM(sales)/NULLIF(COUNT(DISTINCT order_id),0),2) AS average_order_value
FROM retail_transactions;

-- 3. Profitability by category
SELECT category, ROUND(SUM(sales),2) AS sales,
       ROUND(SUM(profit),2) AS profit,
       ROUND(100*SUM(profit)/NULLIF(SUM(sales),0),2) AS profit_margin_pct
FROM retail_transactions
GROUP BY category ORDER BY profit DESC;

-- 4. Profitability by category and subcategory
SELECT category, subcategory, ROUND(SUM(sales),2) AS sales,
       ROUND(SUM(profit),2) AS profit,
       ROUND(100*SUM(profit)/NULLIF(SUM(sales),0),2) AS profit_margin_pct
FROM retail_transactions
GROUP BY category, subcategory ORDER BY profit_margin_pct ASC;

-- 5. Region performance
SELECT region, ROUND(SUM(sales),2) AS sales, ROUND(SUM(profit),2) AS profit
FROM retail_transactions GROUP BY region ORDER BY profit DESC;

-- 6. Seasonal product behavior
SELECT season, ROUND(SUM(sales),2) AS sales, ROUND(SUM(profit),2) AS profit
FROM retail_transactions GROUP BY season
ORDER BY FIELD(season,'Winter','Spring','Summer','Autumn');

-- 7. Slow-moving / high-inventory products
SELECT category, subcategory, product,
       ROUND(AVG(inventory_days),1) AS avg_inventory_days,
       ROUND(SUM(profit),2) AS total_profit
FROM retail_transactions
GROUP BY category, subcategory, product
HAVING AVG(inventory_days) >= 65
ORDER BY avg_inventory_days DESC;

-- 8. Monthly trend
SELECT DATE_FORMAT(order_date,'%Y-%m') AS month,
       ROUND(SUM(sales),2) AS sales, ROUND(SUM(profit),2) AS profit
FROM retail_transactions
GROUP BY DATE_FORMAT(order_date,'%Y-%m')
ORDER BY month;
