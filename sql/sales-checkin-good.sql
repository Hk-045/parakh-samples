-- SQL check-in: sales by region and customer: a correct answer

-- Q1 (paste into the Q1 box)
SELECT strftime('%Y-%m', order_date) AS month, COUNT(*) AS order_count
FROM orders
WHERE order_date BETWEEN '2024-01-01' AND '2024-12-31'
GROUP BY month
ORDER BY month;

-- Q2 (paste into the Q2 box)
SELECT c.customer_name, SUM(o.amount) AS total_spend
FROM orders o
JOIN customers c ON c.customer_id = o.customer_id
WHERE o.order_date BETWEEN '2024-01-01' AND '2024-12-31'
GROUP BY c.customer_id, c.customer_name
ORDER BY total_spend DESC
LIMIT 3;

-- Q3 (paste into the Q3 box)
SELECT r.region_name
FROM regions r
LEFT JOIN customers c ON c.region_id = r.region_id
LEFT JOIN orders o ON o.customer_id = c.customer_id
GROUP BY r.region_id, r.region_name
HAVING COUNT(o.order_id) = 0;

-- Q4 (paste into the Q4 box)
SELECT c.customer_name, MIN(o.order_date) AS first_order_date
FROM customers c
JOIN orders o ON o.customer_id = c.customer_id
GROUP BY c.customer_id, c.customer_name;

-- Q5 (paste into the Q5 box)
SELECT r.region_name,
       ROUND(100.0 * SUM(o.amount) / (SELECT SUM(amount) FROM orders), 1) AS revenue_share_pct
FROM orders o
JOIN customers c ON c.customer_id = o.customer_id
JOIN regions r ON r.region_id = c.region_id
GROUP BY r.region_name
ORDER BY revenue_share_pct DESC;
