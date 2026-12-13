-- Lesson 6: queries with SELECT
USE skillshore_shop;

SELECT name AS product, price AS price FROM products;

SELECT name, price FROM products WHERE price > 6000;

-- The 3 most expensive products
SELECT name, price FROM products ORDER BY price DESC LIMIT 3;

SELECT DISTINCT city FROM customers ORDER BY city;

SELECT name, price, price * 1.19 AS price_with_vat FROM products;

SELECT name, stock,
       CASE WHEN stock = 0   THEN 'out of stock'
            WHEN stock < 20  THEN 'low'
            ELSE 'enough' END AS status
FROM products
ORDER BY stock;

-- Pagination: LIMIT count OFFSET skip
SELECT product_id, name FROM products ORDER BY product_id LIMIT 3 OFFSET 3;
