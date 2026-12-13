-- Lección 9: agrupaciones (GROUP BY y funciones de agregación)
USE skillshore_shop;
GO

SELECT COUNT(*) AS products, MIN(price) AS cheapest, MAX(price) AS priciest, ROUND(AVG(price), 2) AS average FROM products;

SELECT city, COUNT(*) AS customers FROM customers GROUP BY city ORDER BY customers DESC, city;

SELECT p.name, SUM(i.quantity) AS units, SUM(i.quantity * i.unit_price) AS revenue
FROM order_items i
JOIN products p ON p.product_id = i.product_id
GROUP BY p.name
ORDER BY revenue DESC;

-- T-SQL no permite usar el alias en GROUP BY: se repite la expresión.
SELECT FORMAT(o.order_date, 'yyyy-MM') AS month, o.status, COUNT(*) AS orders
FROM orders o
GROUP BY FORMAT(o.order_date, 'yyyy-MM'), o.status
ORDER BY month, o.status;

-- COUNT(*) cuenta filas; COUNT(columna) ignora los NULL
SELECT COUNT(*) AS all_products, COUNT(category_id) AS with_category FROM products;
GO
