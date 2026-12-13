-- Lección 6: consultas con SELECT
USE skillshore_shop;

SELECT name AS producto, price AS precio FROM products;

SELECT name, price FROM products WHERE price > 6000;

-- Los 3 productos más caros
SELECT name, price FROM products ORDER BY price DESC LIMIT 3;

SELECT DISTINCT city FROM customers ORDER BY city;

SELECT name, price, price * 1.19 AS precio_con_iva FROM products;

SELECT name, stock,
       CASE WHEN stock = 0   THEN 'agotado'
            WHEN stock < 20  THEN 'poco'
            ELSE 'suficiente' END AS estado
FROM products
ORDER BY stock;

-- Paginación: LIMIT cantidad OFFSET saltar
SELECT product_id, name FROM products ORDER BY product_id LIMIT 3 OFFSET 3;
