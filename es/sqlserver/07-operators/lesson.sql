-- Lección 7: operadores (AND, OR, NOT, IN, BETWEEN, LIKE, IS NULL)
USE skillshore_shop;
GO

SELECT name, price, stock FROM products WHERE price > 5000 AND stock > 20;
SELECT name, city FROM customers WHERE city = N'Cali' OR city = N'Medellín';

-- AND se evalúa antes que OR: usa paréntesis.
SELECT name, price, category_id FROM products WHERE (category_id = 1 OR category_id = 2) AND price < 6000;

SELECT name FROM customers WHERE city NOT IN (N'Bogotá', N'Cali');
SELECT name FROM products WHERE category_id IN (2, 3);

SELECT order_id, order_date FROM orders WHERE order_date BETWEEN '2026-11-10' AND '2026-11-30';

-- LIKE: con la colación por defecto ya ignora mayúsculas (no existe ILIKE)
SELECT name FROM products WHERE name LIKE N'%co%';
SELECT email FROM customers WHERE email LIKE N'%@example.com';

SELECT name FROM products WHERE category_id IS NULL;
SELECT name FROM products WHERE category_id = NULL;   -- no devuelve nada: error típico

SELECT name, COALESCE(CAST(category_id AS NVARCHAR(10)), N'sin categoría') AS category FROM products;
GO
