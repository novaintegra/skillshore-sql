-- Lesson 11: ROLLUP, CUBE and GROUPING SETS (subtotals)
\c skillshore_shop

-- Base view: one row per paid order line, with city and category
CREATE TEMP VIEW paid_lines AS
SELECT c.city, COALESCE(cat.name, 'none') AS category, i.quantity * i.unit_price AS amount
FROM order_items i
JOIN orders o     ON o.order_id    = i.order_id AND o.status = 'PAID'
JOIN customers c  ON c.customer_id = o.customer_id
JOIN products p   ON p.product_id  = i.product_id
LEFT JOIN categories cat ON cat.category_id = p.category_id;

-- ROLLUP: hierarchical subtotals (city > category) and grand total
SELECT city, category, SUM(amount) AS total
FROM paid_lines
GROUP BY ROLLUP (city, category)
ORDER BY city NULLS LAST, category NULLS LAST;

-- CUBE: all combinations: by city, by category, by both and overall
SELECT city, category, SUM(amount) AS total
FROM paid_lines
GROUP BY CUBE (city, category)
ORDER BY city NULLS LAST, category NULLS LAST;

-- GROUPING SETS: you choose the groups
SELECT city, category, SUM(amount) AS total
FROM paid_lines
GROUP BY GROUPING SETS ((city), (category), ())
ORDER BY city NULLS LAST, category NULLS LAST;

-- GROUPING(): tells a subtotal NULL from a real NULL
SELECT CASE WHEN GROUPING(city) = 1 THEN 'ALL' ELSE city END AS city,
       CASE WHEN GROUPING(category) = 1 THEN 'ALL' ELSE category END AS category,
       SUM(amount) AS total
FROM paid_lines
GROUP BY CUBE (city, category)
ORDER BY 1, 2;
