-- Q3: What share of customers (by customer_unique_id) ordered more than once,
--     and does it differ by state?

-- Prove the customer_id trap: ids versus real people
SELECT COUNT(*) AS customer_ids,
       COUNT(DISTINCT customer_unique_id) AS unique_people
FROM customers;

-- How many people made 1 order, 2 orders, 3 orders...
WITH customer_orders AS (
    SELECT
        c.customer_unique_id,
        MIN(c.customer_state)       AS state,
        COUNT(DISTINCT o.order_id)  AS n_orders
    FROM customers c
    JOIN orders o ON c.customer_id = o.customer_id
    WHERE o.order_status NOT IN ('canceled', 'unavailable')
    GROUP BY c.customer_unique_id
)
SELECT n_orders, COUNT(*) AS people
FROM customer_orders
GROUP BY n_orders
ORDER BY n_orders;

-- 3. Overall repeat share
WITH customer_orders AS (
    SELECT
        c.customer_unique_id,
        MIN(c.customer_state)       AS state,
        COUNT(DISTINCT o.order_id)  AS n_orders
    FROM customers c
    JOIN orders o ON c.customer_id = o.customer_id
    WHERE o.order_status NOT IN ('canceled', 'unavailable')
    GROUP BY c.customer_unique_id
)
SELECT
    COUNT(*) AS customers,
    SUM(CASE WHEN n_orders > 1 THEN 1 ELSE 0 END) AS repeat_customers,
    ROUND(100.0 * SUM(CASE WHEN n_orders > 1 THEN 1 ELSE 0 END) / COUNT(*), 2) AS repeat_pct
FROM customer_orders;

-- 4. Repeat share by state (states with at least 500 customers)
WITH customer_orders AS (
    SELECT
        c.customer_unique_id,
        MIN(c.customer_state)       AS state,
        COUNT(DISTINCT o.order_id)  AS n_orders
    FROM customers c
    JOIN orders o ON c.customer_id = o.customer_id
    WHERE o.order_status NOT IN ('canceled', 'unavailable')
    GROUP BY c.customer_unique_id
)
SELECT
    state,
    COUNT(*) AS customers,
    SUM(CASE WHEN n_orders > 1 THEN 1 ELSE 0 END) AS repeat_customers,
    ROUND(100.0 * SUM(CASE WHEN n_orders > 1 THEN 1 ELSE 0 END) / COUNT(*), 2) AS repeat_pct
FROM customer_orders
GROUP BY state
HAVING COUNT(*) >= 500
ORDER BY repeat_pct DESC;