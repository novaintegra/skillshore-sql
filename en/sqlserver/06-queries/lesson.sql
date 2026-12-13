-- Lesson 6: queries with SELECT
USE skillshore_shop;
GO

SELECT name AS product, price AS price FROM products;

SELECT name, price FROM products WHERE price > 6000;

-- TOP: the 3 most expensive products (SQL Server has no LIMIT)
SELECT TOP 3 name, price FROM products ORDER BY price DESC;

SELECT DISTINCT city FROM customers ORDER BY city;

SELECT name, price, price * 1.19 AS price_with_vat FROM products;

SELECT name, stock,
       CASE WHEN stock = 0   THEN N'out of stock'
            WHEN stock < 20  THEN N'low'
            ELSE N'enough' END AS status
FROM products
ORDER BY stock;

-- Pagination: OFFSET ... FETCH requires ORDER BY
SELECT product_id, name FROM products ORDER BY product_id OFFSET 3 ROWS FETCH NEXT 3 ROWS ONLY;
GO
