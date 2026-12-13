-- Lección 11: ROLLUP y simulación de CUBE (subtotales)
USE skillshore_shop;

CREATE OR REPLACE VIEW paid_lines AS
SELECT c.city, COALESCE(cat.name, 'none') AS category, i.quantity * i.unit_price AS amount
FROM order_items i
JOIN orders o     ON o.order_id    = i.order_id AND o.status = 'PAID'
JOIN customers c  ON c.customer_id = o.customer_id
JOIN products p   ON p.product_id  = i.product_id
LEFT JOIN categories cat ON cat.category_id = p.category_id;

-- ROLLUP: MariaDB usa WITH ROLLUP al final del GROUP BY
SELECT city, category, SUM(amount) AS total
FROM paid_lines
GROUP BY city, category WITH ROLLUP;

-- CUBE: MariaDB NO tiene CUBE ni GROUPING SETS. Se simula uniendo agrupaciones con UNION ALL.
SELECT city, category, SUM(amount) AS total FROM paid_lines GROUP BY city, category
UNION ALL
SELECT city, NULL, SUM(amount) FROM paid_lines GROUP BY city
UNION ALL
SELECT NULL, category, SUM(amount) FROM paid_lines GROUP BY category
UNION ALL
SELECT NULL, NULL, SUM(amount) FROM paid_lines
ORDER BY city IS NULL, city, category IS NULL, category;

-- Etiquetar los subtotales. MariaDB no tiene GROUPING() con WITH ROLLUP (MySQL 8 sí). Aquí city y category nunca son NULL en los datos, así que COALESCE sirve para etiquetar.
SELECT COALESCE(city, 'TODAS') AS city,
       COALESCE(category, 'TODAS') AS category,
       SUM(amount) AS total
FROM paid_lines
GROUP BY city, category WITH ROLLUP;
