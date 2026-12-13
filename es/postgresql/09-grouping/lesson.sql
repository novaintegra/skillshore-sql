-- Lección 9: agrupaciones (GROUP BY y funciones de agregación)
\c skillshore_shop

-- Agregaciones sobre toda la tabla
SELECT COUNT(*) AS products, MIN(price) AS cheapest, MAX(price) AS priciest, ROUND(AVG(price), 2) AS average
FROM products;

-- GROUP BY: una fila por grupo. Clientes por ciudad:
SELECT city, COUNT(*) AS customers FROM customers GROUP BY city ORDER BY customers DESC, city;

-- Ventas totales por producto (join + group by)
SELECT p.name, SUM(i.quantity) AS units, SUM(i.quantity * i.unit_price) AS revenue
FROM order_items i
JOIN products p ON p.product_id = i.product_id
GROUP BY p.name
ORDER BY revenue DESC;

-- Agrupar por dos columnas: ventas por mes y estado
SELECT to_char(o.order_date, 'YYYY-MM') AS month, o.status, COUNT(*) AS orders
FROM orders o
GROUP BY month, o.status
ORDER BY month, o.status;

-- Regla: toda columna del SELECT que no sea una agregación debe estar en el GROUP BY.
-- COUNT(*) cuenta filas; COUNT(columna) ignora los NULL
SELECT COUNT(*) AS all_products, COUNT(category_id) AS with_category FROM products;
