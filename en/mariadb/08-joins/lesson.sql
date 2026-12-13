-- Lesson 8: JOIN (inner, left, right, full outer)
USE skillshore_shop;

SELECT o.order_id, c.name AS customer, o.order_date, o.status
FROM orders o
INNER JOIN customers c ON c.customer_id = o.customer_id
ORDER BY o.order_id;

-- LEFT JOIN: customers without orders
SELECT c.name, o.order_id
FROM customers c
LEFT JOIN orders o ON o.customer_id = c.customer_id
WHERE o.order_id IS NULL;

-- RIGHT JOIN: categories without products
SELECT p.name AS product, c.name AS category
FROM products p
RIGHT JOIN categories c ON c.category_id = p.category_id
WHERE p.product_id IS NULL;

-- FULL OUTER JOIN: MariaDB does NOT have it. Emulate it with LEFT JOIN + UNION + RIGHT JOIN.
SELECT p.name AS product, c.name AS category
FROM products p LEFT JOIN categories c ON c.category_id = p.category_id
WHERE c.category_id IS NULL
UNION
SELECT p.name AS product, c.name AS category
FROM products p RIGHT JOIN categories c ON c.category_id = p.category_id
WHERE p.product_id IS NULL;

SELECT o.order_id, c.name AS customer, p.name AS product,
       i.quantity, i.quantity * i.unit_price AS subtotal
FROM orders o
JOIN customers   c ON c.customer_id = o.customer_id
JOIN order_items i ON i.order_id    = o.order_id
JOIN products    p ON p.product_id  = i.product_id
ORDER BY o.order_id, p.name;

-- SELF JOIN
SELECT e.name AS employee, m.name AS manager
FROM employees e
LEFT JOIN employees m ON m.employee_id = e.manager_id;

-- CROSS JOIN
SELECT c.name AS category, s.tshirt FROM categories c CROSS JOIN (SELECT 'S' AS tshirt UNION ALL SELECT 'M' UNION ALL SELECT 'L') s LIMIT 6;
