CREATE DATABASE week2_sql;
USE week2_sql;

CREATE TABLE sales (
    order_id      INT,
    customer_name VARCHAR(100),
    order_date    DATE,
    category      VARCHAR(50),
    sub_category  VARCHAR(50),
    product_name  VARCHAR(100),
    quantity      INT,
    unit_price    INT,
    total_price   INT,
    region        VARCHAR(50)
);

SELECT COUNT(*) FROM sales;

SELECT customer_name, region, SUM(total_price) AS total_spent
FROM sales
GROUP BY customer_name, region
ORDER BY total_spent DESC
LIMIT 10;

SELECT AVG(total_price) AS avg_order_value
FROM sales;

SELECT COUNT(*) AS total_orders, SUM(total_price) AS total_revenue
FROM sales;

SELECT category,
       COUNT(*) AS orders,
       SUM(total_price) AS revenue,
       AVG(total_price) AS avg_order_value
FROM sales
GROUP BY category
ORDER BY revenue DESC;

SELECT region,
       COUNT(*) AS orders,
       SUM(total_price) AS revenue,
       AVG(total_price) AS avg_order_value
FROM sales
GROUP BY region
ORDER BY revenue DESC;

SELECT customer_name, total_price
FROM sales
WHERE total_price > (SELECT AVG(total_price) FROM sales)
ORDER BY total_price DESC;


SELECT customer_name, total_price,
       CASE
           WHEN total_price >= 20000 THEN 'High'
           WHEN total_price >= 5000  THEN 'Medium'
           ELSE 'Low'
       END AS customer_level
FROM sales
ORDER BY total_price DESC;

SELECT CASE
           WHEN total_price >= 20000 THEN 'High'
           WHEN total_price >= 5000  THEN 'Medium'
           ELSE 'Low'
       END AS customer_level,
       COUNT(*) AS customers
FROM sales
GROUP BY customer_level;


SELECT customer_name, total_price
FROM sales
WHERE region = 'West'
ORDER BY total_price DESC
LIMIT 5;

SELECT DATE_FORMAT(order_date, '%Y-%m') AS order_month,
       COUNT(*) AS orders,
       SUM(total_price) AS revenue
FROM sales
GROUP BY order_month
ORDER BY order_month;