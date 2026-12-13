-- Lesson 6: queries with SELECT
SET DEFINE OFF
SET LINESIZE 200
SET PAGESIZE 100

SELECT name AS "product", price AS "price" FROM products;

SELECT name, price FROM products WHERE price > 6000;

-- FETCH FIRST: the 3 most expensive products (Oracle 12c+, there is no LIMIT)
SELECT name, price FROM products ORDER BY price DESC FETCH FIRST 3 ROWS ONLY;

SELECT DISTINCT city FROM customers ORDER BY city;

SELECT name, price, price * 1.19 AS "price_with_vat" FROM products;

SELECT name, stock,
       CASE WHEN stock = 0  THEN 'out of stock'
            WHEN stock < 20 THEN 'low'
            ELSE 'enough' END AS "status"
FROM products
ORDER BY stock;

-- Pagination
SELECT product_id, name FROM products ORDER BY product_id OFFSET 3 ROWS FETCH NEXT 3 ROWS ONLY;

-- DUAL: one-row table for calculating without a table
SELECT 2 + 3 AS result, SYSDATE AS today FROM dual;
