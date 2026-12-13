-- Lesson 6: queries with SELECT
\c skillshore_shop

-- Specific columns and aliases
SELECT name AS product, price AS price FROM products;

-- Filter with WHERE
SELECT name, price FROM products WHERE price > 6000;

-- Sort and limit: the 3 most expensive products
SELECT name, price FROM products ORDER BY price DESC LIMIT 3;

-- Distinct values
SELECT DISTINCT city FROM customers ORDER BY city;

-- Calculated expressions
SELECT name, price, price * 1.19 AS price_with_vat FROM products;

-- CASE: conditional logic inside the query
SELECT name, stock,
       CASE WHEN stock = 0   THEN 'out of stock'
            WHEN stock < 20  THEN 'low'
            ELSE 'enough' END AS status
FROM products
ORDER BY stock;

-- Pagination: skip 3 rows and fetch the next 3
SELECT product_id, name FROM products ORDER BY product_id LIMIT 3 OFFSET 3;
