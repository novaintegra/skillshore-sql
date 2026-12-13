-- Lección 11: ROLLUP, CUBE y GROUPING SETS (subtotales)
\c skillshore_shop

-- Vista base: una fila por línea de pedido pagada, con ciudad y categoría
CREATE TEMP VIEW paid_lines AS
SELECT c.city, COALESCE(cat.name, 'none') AS category, i.quantity * i.unit_price AS amount
FROM order_items i
JOIN orders o     ON o.order_id    = i.order_id AND o.status = 'PAID'
JOIN customers c  ON c.customer_id = o.customer_id
JOIN products p   ON p.product_id  = i.product_id
LEFT JOIN categories cat ON cat.category_id = p.category_id;

-- ROLLUP: subtotales jerárquicos (ciudad > categoría) y gran total
SELECT city, category, SUM(amount) AS total
FROM paid_lines
GROUP BY ROLLUP (city, category)
ORDER BY city NULLS LAST, category NULLS LAST;

-- CUBE: todas las combinaciones: por ciudad, por categoría, por ambas y total
SELECT city, category, SUM(amount) AS total
FROM paid_lines
GROUP BY CUBE (city, category)
ORDER BY city NULLS LAST, category NULLS LAST;

-- GROUPING SETS: eliges tú los grupos
SELECT city, category, SUM(amount) AS total
FROM paid_lines
GROUP BY GROUPING SETS ((city), (category), ())
ORDER BY city NULLS LAST, category NULLS LAST;

-- GROUPING(): distingue un NULL de subtotal de un NULL real
SELECT CASE WHEN GROUPING(city) = 1 THEN 'TODAS' ELSE city END AS city,
       CASE WHEN GROUPING(category) = 1 THEN 'TODAS' ELSE category END AS category,
       SUM(amount) AS total
FROM paid_lines
GROUP BY CUBE (city, category)
ORDER BY 1, 2;
