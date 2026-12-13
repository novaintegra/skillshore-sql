-- Lesson 7: operators (AND, OR, NOT, IN, BETWEEN, LIKE, IS NULL)
\c skillshore_shop

-- AND: both conditions are true
SELECT name, price, stock FROM products WHERE price > 5000 AND stock > 20;

-- OR: at least one is true
SELECT name, city FROM customers WHERE city = 'Cali' OR city = 'Medellín';

-- Mind the precedence: AND is evaluated before OR. Use parentheses.
SELECT name, price, category_id FROM products
WHERE (category_id = 1 OR category_id = 2) AND price < 6000;

-- NOT, IN
SELECT name FROM customers WHERE city NOT IN ('Bogotá', 'Cali');
SELECT name FROM products WHERE category_id IN (2, 3);

-- BETWEEN (includes both ends)
SELECT order_id, order_date FROM orders WHERE order_date BETWEEN '2026-11-10' AND '2026-11-30';

-- LIKE / ILIKE: patterns; % is any text, _ one character; ILIKE ignores case
SELECT name FROM products WHERE name ILIKE '%co%';
SELECT email FROM customers WHERE email LIKE '%@example.com';

-- IS NULL: NULL is not compared with =
SELECT name FROM products WHERE category_id IS NULL;
SELECT name FROM products WHERE category_id = NULL;   -- returns nothing: a classic mistake

-- Arithmetic operators and COALESCE to replace NULL
SELECT name, COALESCE(category_id::text, 'no category') AS category FROM products;
