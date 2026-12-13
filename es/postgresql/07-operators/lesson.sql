-- Lección 7: operadores (AND, OR, NOT, IN, BETWEEN, LIKE, IS NULL)
\c skillshore_shop

-- AND: se cumplen las dos condiciones
SELECT name, price, stock FROM products WHERE price > 5000 AND stock > 20;

-- OR: se cumple al menos una
SELECT name, city FROM customers WHERE city = 'Cali' OR city = 'Medellín';

-- Cuidado con la precedencia: AND se evalúa antes que OR. Usa paréntesis.
SELECT name, price, category_id FROM products
WHERE (category_id = 1 OR category_id = 2) AND price < 6000;

-- NOT, IN
SELECT name FROM customers WHERE city NOT IN ('Bogotá', 'Cali');
SELECT name FROM products WHERE category_id IN (2, 3);

-- BETWEEN (incluye los extremos)
SELECT order_id, order_date FROM orders WHERE order_date BETWEEN '2026-11-10' AND '2026-11-30';

-- LIKE / ILIKE: patrones; % es cualquier texto, _ un carácter; ILIKE ignora mayúsculas
SELECT name FROM products WHERE name ILIKE '%co%';
SELECT email FROM customers WHERE email LIKE '%@example.com';

-- IS NULL: NULL no se compara con =
SELECT name FROM products WHERE category_id IS NULL;
SELECT name FROM products WHERE category_id = NULL;   -- no devuelve nada: error típico

-- Operadores aritméticos y COALESCE para reemplazar NULL
SELECT name, COALESCE(category_id::text, 'sin categoría') AS category FROM products;
