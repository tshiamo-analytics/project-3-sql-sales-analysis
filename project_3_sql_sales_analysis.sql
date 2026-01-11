-- Total Sales
SELECT SUM(sales) AS total_sales
FROM sales;

-- Total Profit
SELECT SUM(profit) AS total_profit
FROM sales;

-- Sales by Category
SELECT category, SUM(sales) AS total_sales
FROM sales
GROUP BY category
ORDER BY total_sales DESC;

-- Profit by Category
SELECT category, SUM(profit) AS total_profit
FROM sales
GROUP BY category
ORDER BY total_profit DESC;

-- Sales by Region
SELECT region, SUM(sales) AS total_sales
FROM sales
GROUP BY region
ORDER BY total_sales DESC;

-- Top 10 Customers by Sales
SELECT customer_id, SUM(sales) AS total_sales
FROM sales
GROUP BY customer_id
ORDER BY total_sales DESC
LIMIT 10;

-- Loss-making Transactions
SELECT *
FROM sales
WHERE profit < 0;
