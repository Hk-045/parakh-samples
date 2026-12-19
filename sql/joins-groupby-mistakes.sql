-- Joins and GROUP BY practice: an answer with mistakes

-- Q1 (paste into the Q1 box)
SELECT r.region_name, SUM(o.amount) AS total_revenue
FROM orders o
JOIN customers c ON c.customer_id = o.customer_id
JOIN regions r ON r.region_id = c.region_id
GROUP BY r.region_name;

-- Q2 (paste into the Q2 box)
select customer_name, count(*) as order_count from orders o join customers c on c.customer_id = o.customer_id group by c.customer_id having count(*) > 3;

-- Q3 (paste into the Q3 box)
SELECT strftime('%Y-%m', order_date) AS month, ROUND(AVG(amount), 2) AS avg_order_value
FROM orders
WHERE order_date BETWEEN '2024-01-01' AND '2024-12-31'
GROUP BY month;

-- Q4 (paste into the Q4 box)
SELECT r.region_name, SUM(o.amount) AS revenue_2024
FROM orders o
JOIN customers c ON c.customer_id = o.customer_id
JOIN regions r ON r.region_id = c.region_id
GROUP BY r.region_name
ORDER BY revenue_2024 DESC;

-- Q5 (paste into the Q5 box)
SELECT c.customer_name, SUM(o.amount) AS lifetime_revenue
FROM orders o
JOIN customers c ON c.customer_id = o.customer_id
GROUP BY c.customer_id, c.customer_name
ORDER BY lifetime_revenue DESC
LIMIT 3;
