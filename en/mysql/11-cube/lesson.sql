-- Lesson 11: ROLLUP and CUBE emulation (subtotals)
USE skillshore_shop;

CREATE OR REPLACE VIEW paid_lines AS
SELECT c.city, COALESCE(cat.name, 'none') AS category, i.quantity * i.unit_price AS amount
FROM order_items i
JOIN orders o     ON o.order_id    = i.order_id AND o.status = 'PAID'
JOIN customers c  ON c.customer_id = o.customer_id
JOIN products p   ON p.product_id  = i.product_id
LEFT JOIN categories cat ON cat.category_id = p.category_id;

-- ROLLUP: MySQL uses WITH ROLLUP at the end of GROUP BY
SELECT city, category, SUM(amount) AS total
FROM paid_lines
GROUP BY city, category WITH ROLLUP;

-- CUBE: MySQL has NO CUBE or GROUPING SETS. Emulate them by joining groupings with UNION ALL.
SELECT city, category, SUM(amount) AS total FROM paid_lines GROUP BY city, category
UNION ALL
SELECT city, NULL, SUM(amount) FROM paid_lines GROUP BY city
UNION ALL
SELECT NULL, category, SUM(amount) FROM paid_lines GROUP BY category
UNION ALL
SELECT NULL, NULL, SUM(amount) FROM paid_lines
ORDER BY city IS NULL, city, category IS NULL, category;

-- GROUPING(): with WITH ROLLUP it tells subtotals from real NULLs (MySQL 8.0)
SELECT IF(GROUPING(city), 'ALL', city) AS city,
       IF(GROUPING(category), 'ALL', category) AS category,
       SUM(amount) AS total
FROM paid_lines
GROUP BY city, category WITH ROLLUP;
