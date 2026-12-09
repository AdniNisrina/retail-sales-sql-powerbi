--add the order count, use COUNT(DISTINCT ...) to avoid duplicates
SELECT
    date_trunc('month', o.order_purchase_timestamp)::date AS order_month,
    COUNT(DISTINCT o.order_id) AS orders,
    SUM(i.price) AS revenue
FROM orders o
JOIN order_items i ON o.order_id = i.order_id
WHERE o.order_status NOT IN ('canceled', 'unavailable')
GROUP BY order_month
ORDER BY order_month;

--the three highest months, use LIMIT 3 to keep only 3 rows
SELECT
    date_trunc('month', o.order_purchase_timestamp)::date AS order_month,
    COUNT(DISTINCT o.order_id) AS orders,
    SUM(i.price) AS revenue
FROM orders o
JOIN order_items i ON o.order_id = i.order_id
WHERE o.order_status NOT IN ('canceled', 'unavailable')
GROUP BY order_month
ORDER BY revenue DESC
LIMIT 3;