-- Lección 6: consultas con SELECT
USE skillshore_shop;
GO

SELECT name AS producto, price AS precio FROM products;

SELECT name, price FROM products WHERE price > 6000;

-- TOP: los 3 productos más caros (en SQL Server no existe LIMIT)
SELECT TOP 3 name, price FROM products ORDER BY price DESC;

SELECT DISTINCT city FROM customers ORDER BY city;

SELECT name, price, price * 1.19 AS precio_con_iva FROM products;

SELECT name, stock,
       CASE WHEN stock = 0   THEN N'agotado'
            WHEN stock < 20  THEN N'poco'
            ELSE N'suficiente' END AS estado
FROM products
ORDER BY stock;

-- Paginación: OFFSET ... FETCH exige ORDER BY
SELECT product_id, name FROM products ORDER BY product_id OFFSET 3 ROWS FETCH NEXT 3 ROWS ONLY;
GO
