-- Joins and GROUP BY practice: a correct answer

-- Q1 (paste into the Q1 box)
SELECT r.region_name, SUM(o.amount) AS total_revenue
FROM orders o
JOIN customers c ON c.customer_id = o.customer_id
JOIN regions r ON r.region_id = c.region_id
GROUP BY r.region_name;

-- Q2 (paste into the Q2 box)
SELECT c.customer_name, COUNT(*) AS order_count
FROM orders o
JOIN customers c ON c.customer_id = o.customer_id
GROUP BY c.customer_id, c.customer_name
HAVING COUNT(*) > 3;

-- Q3 (paste into the Q3 box)
SELECT strftime('%Y-%m', order_date) AS month,
       ROUND(AVG(amount), 2) AS avg_order_value
FROM orders
WHERE order_date >= '2024-01-01' AND order_date < '2025-01-01'
GROUP BY month;

-- Q4 (paste into the Q4 box)
SELECT r.region_name, SUM(o.amount) AS revenue_2024
FROM orders o
JOIN customers c ON c.customer_id = o.customer_id
JOIN regions r ON r.region_id = c.region_id
WHERE o.order_date BETWEEN '2024-01-01' AND '2024-12-31'
GROUP BY r.region_name
ORDER BY revenue_2024 DESC;

-- Q5 (paste into the Q5 box)
SELECT c.customer_name, SUM(o.amount) AS lifetime_revenue
FROM orders o
JOIN customers c ON c.customer_id = o.customer_id
GROUP BY c.customer_id, c.customer_name
ORDER BY lifetime_revenue DESC
LIMIT 3;
