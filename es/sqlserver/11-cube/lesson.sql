-- Lección 11: ROLLUP, CUBE y GROUPING SETS (subtotales)
USE skillshore_shop;
GO

-- T-SQL no tiene vistas temporales: creamos una vista normal
CREATE OR ALTER VIEW paid_lines AS
SELECT c.city, COALESCE(cat.name, N'none') AS category, i.quantity * i.unit_price AS amount
FROM order_items i
JOIN orders o     ON o.order_id    = i.order_id AND o.status = 'PAID'
JOIN customers c  ON c.customer_id = o.customer_id
JOIN products p   ON p.product_id  = i.product_id
LEFT JOIN categories cat ON cat.category_id = p.category_id;
GO

-- ROLLUP
SELECT city, category, SUM(amount) AS total
FROM paid_lines
GROUP BY ROLLUP (city, category)
ORDER BY GROUPING(city), city, GROUPING(category), category;      -- T-SQL no tiene NULLS LAST

-- CUBE
SELECT city, category, SUM(amount) AS total
FROM paid_lines
GROUP BY CUBE (city, category)
ORDER BY GROUPING(city), city, GROUPING(category), category;

-- GROUPING SETS
SELECT city, category, SUM(amount) AS total
FROM paid_lines
GROUP BY GROUPING SETS ((city), (category), ())
ORDER BY GROUPING(city), city, GROUPING(category), category;

-- GROUPING()
SELECT CASE WHEN GROUPING(city) = 1 THEN N'TODAS' ELSE city END AS city,
       CASE WHEN GROUPING(category) = 1 THEN N'TODAS' ELSE category END AS category,
       SUM(amount) AS total
FROM paid_lines
GROUP BY CUBE (city, category)
ORDER BY 1, 2;
GO
