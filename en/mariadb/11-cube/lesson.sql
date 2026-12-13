-- Lesson 11: ROLLUP and CUBE emulation (subtotals)
USE skillshore_shop;

CREATE OR REPLACE VIEW paid_lines AS
SELECT c.city, COALESCE(cat.name, 'none') AS category, i.quantity * i.unit_price AS amount
FROM order_items i
JOIN orders o     ON o.order_id    = i.order_id AND o.status = 'PAID'
JOIN customers c  ON c.customer_id = o.customer_id
JOIN products p   ON p.product_id  = i.product_id
LEFT JOIN categories cat ON cat.category_id = p.category_id;

-- ROLLUP: MariaDB uses WITH ROLLUP at the end of GROUP BY
SELECT city, category, SUM(amount) AS total
FROM paid_lines
GROUP BY city, category WITH ROLLUP;

-- CUBE: MariaDB has NO CUBE or GROUPING SETS. Emulate them by joining groupings with UNION ALL.
SELECT city, category, SUM(amount) AS total FROM paid_lines GROUP BY city, category
UNION ALL
SELECT city, NULL, SUM(amount) FROM paid_lines GROUP BY city
UNION ALL
SELECT NULL, category, SUM(amount) FROM paid_lines GROUP BY category
UNION ALL
SELECT NULL, NULL, SUM(amount) FROM paid_lines
ORDER BY city IS NULL, city, category IS NULL, category;

-- Label the subtotals. MariaDB has no GROUPING() with WITH ROLLUP (MySQL 8 does). Here city and category are never NULL in the data, so COALESCE works for labeling.
SELECT COALESCE(city, 'ALL') AS city,
       COALESCE(category, 'ALL') AS category,
       SUM(amount) AS total
FROM paid_lines
GROUP BY city, category WITH ROLLUP;
