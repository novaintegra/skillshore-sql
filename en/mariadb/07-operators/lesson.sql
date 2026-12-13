-- Lesson 7: operators (AND, OR, NOT, IN, BETWEEN, LIKE, IS NULL)
USE skillshore_shop;

SELECT name, price, stock FROM products WHERE price > 5000 AND stock > 20;
SELECT name, city FROM customers WHERE city = 'Cali' OR city = 'Medellín';

-- AND is evaluated before OR: use parentheses.
SELECT name, price, category_id FROM products WHERE (category_id = 1 OR category_id = 2) AND price < 6000;

SELECT name FROM customers WHERE city NOT IN ('Bogotá', 'Cali');
SELECT name FROM products WHERE category_id IN (2, 3);

SELECT order_id, order_date FROM orders WHERE order_date BETWEEN '2026-11-10' AND '2026-11-30';

-- LIKE: in MariaDB it already ignores case with the default collation (there is no ILIKE)
SELECT name FROM products WHERE name LIKE '%co%';
SELECT email FROM customers WHERE email LIKE '%@example.com';

SELECT name FROM products WHERE category_id IS NULL;
SELECT name FROM products WHERE category_id = NULL;   -- returns nothing: a classic mistake

SELECT name, COALESCE(CAST(category_id AS CHAR), 'no category') AS category FROM products;
