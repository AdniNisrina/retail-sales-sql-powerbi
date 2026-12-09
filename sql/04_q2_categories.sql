--Products with no English category name, use LEFT JOIN
SELECT p.product_category_name, COUNT(*) AS products
FROM products p
LEFT JOIN category_translation t
       ON p.product_category_name = t.product_category_name
WHERE t.product_category_name IS NULL
GROUP BY p.product_category_name
ORDER BY products DESC;

--Top 10 categories by revenue
SELECT
    COALESCE(t.product_category_name_english, p.product_category_name, 'unknown') AS category,
    COUNT(*)     AS items_sold,
    SUM(i.price) AS revenue
FROM order_items i
JOIN orders o   ON i.order_id = o.order_id
JOIN products p ON i.product_id = p.product_id
LEFT JOIN category_translation t
       ON p.product_category_name = t.product_category_name
WHERE o.order_status NOT IN ('canceled', 'unavailable')
GROUP BY category
ORDER BY revenue DESC
LIMIT 10;

--Bottom 10 by revenue (includes tiny niche categories)
SELECT
    COALESCE(t.product_category_name_english, p.product_category_name, 'unknown') AS category,
    COUNT(*)     AS items_sold,
    SUM(i.price) AS revenue
FROM order_items i
JOIN orders o   ON i.order_id = o.order_id
JOIN products p ON i.product_id = p.product_id
LEFT JOIN category_translation t
       ON p.product_category_name = t.product_category_name
WHERE o.order_status NOT IN ('canceled', 'unavailable')
GROUP BY category
ORDER BY revenue ASC
LIMIT 10;

--Only categories with at least 100 items sold, with the average price per item
SELECT
    COALESCE(t.product_category_name_english, p.product_category_name, 'unknown') AS category,
    COUNT(*)               AS items_sold,
    SUM(i.price)           AS revenue,
    ROUND(AVG(i.price), 2) AS avg_price
FROM order_items i
JOIN orders o   ON i.order_id = o.order_id
JOIN products p ON i.product_id = p.product_id
LEFT JOIN category_translation t
       ON p.product_category_name = t.product_category_name
WHERE o.order_status NOT IN ('canceled', 'unavailable')
GROUP BY category
HAVING COUNT(*) >= 100
ORDER BY revenue ASC
LIMIT 10;