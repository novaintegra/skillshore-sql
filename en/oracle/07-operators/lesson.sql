-- Lesson 7: operators (AND, OR, NOT, IN, BETWEEN, LIKE, IS NULL)
SET DEFINE OFF
SET LINESIZE 200
SET PAGESIZE 100

SELECT name, price, stock FROM products WHERE price > 5000 AND stock > 20;
SELECT name, city FROM customers WHERE city = 'Cali' OR city = 'Medellín';

-- AND is evaluated before OR: use parentheses.
SELECT name, price, category_id FROM products WHERE (category_id = 1 OR category_id = 2) AND price < 6000;

SELECT name FROM customers WHERE city NOT IN ('Bogotá', 'Cali');
SELECT name FROM products WHERE category_id IN (2, 3);

SELECT order_id, order_date FROM orders WHERE order_date BETWEEN DATE '2026-11-10' AND DATE '2026-11-30';

-- LIKE: in Oracle it is case sensitive; use LOWER() (there is no ILIKE)
SELECT name FROM products WHERE LOWER(name) LIKE '%co%';
SELECT email FROM customers WHERE email LIKE '%@example.com';

SELECT name FROM products WHERE category_id IS NULL;
SELECT name FROM products WHERE category_id = NULL;   -- returns nothing: a classic mistake

SELECT name, COALESCE(TO_CHAR(category_id), 'no category') AS category FROM products;
