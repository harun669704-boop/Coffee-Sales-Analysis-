 CREATE DATABASE Coffee;
 USE Coffee;

 SELECT COUNT(*) FROM Coffee_Sales;

 SELECT * FROM Coffee_Sales LIMIT_10;

 /* Missing Values*/
 SELECT
     SUM(CASE WHEN date IS NULL THEN 1 END) AS missing_date,
     SUM(CASE WHEN datetime IS NULL THEN 1 END) AS missing_determine,
     SUM(CASE WHEN Card IS NULL THEN 1 END) AS missing_card
FROM Coffee_Sales;

/* Unique Coffee Types*/
SELECT DISTINCT Coffee_name FROM Coffee_Sales;

/* Top Selling Coffee */
SELECT Coffee_name,COUNT(*) AS total_sales
FROM Coffee_Sales
GROUP BY Coffee_name
ORDER BY total_sales DESC

/* Daily Sales Trend */
SELECT date,COUNT(*) AS total_sales
FROM Coffee_Sales
GROUP BY date
ORDER BY date;

/* Monthly Sales Trend */
SELECT FORMAT(date, 'yyy-MM') AS Month, COUNT(*) AS total_sales
FROM Coffee_Sales
GROUP BY FORMAT(date, 'yyy-MM')
ORDER BY FORMAT(date, 'yyy-MM');

/* Payment Type Analysis */
SELECT cash_type, COUNT(*) AS total_transaction
FROM Coffee_Sales
GROUP BY cash_type;

/* Hourly Sales Trend */
SELECT DATEPART(HOUR, datetime) AS hour, COUNT(*) AS total_sales
FROM Coffee_Sales
GROUP BY DATEPART(HOUR, datetime)
ORDER BY DATEPART(HOUR, datetime);