-- Lesson 8: JOIN (inner, left, right, full outer)
\c skillshore_shop

-- INNER JOIN: only rows that match in both tables
SELECT o.order_id, c.name AS customer, o.order_date, o.status
FROM orders o
INNER JOIN customers c ON c.customer_id = o.customer_id
ORDER BY o.order_id;

-- LEFT JOIN: everything from the left; NULL when there is no match. Customers without orders:
SELECT c.name, o.order_id
FROM customers c
LEFT JOIN orders o ON o.customer_id = c.customer_id
WHERE o.order_id IS NULL;

-- RIGHT JOIN: the opposite. Categories without products (categories sit on the right):
SELECT p.name AS product, c.name AS category
FROM products p
RIGHT JOIN categories c ON c.category_id = p.category_id
WHERE p.product_id IS NULL;

-- FULL OUTER JOIN: everything from both sides, with NULL where nothing matches
SELECT p.name AS product, c.name AS category
FROM products p
FULL OUTER JOIN categories c ON c.category_id = p.category_id
WHERE p.product_id IS NULL OR c.category_id IS NULL;

-- Several joins: the detail of each order (customer, product, subtotal)
SELECT o.order_id, c.name AS customer, p.name AS product,
       i.quantity, i.quantity * i.unit_price AS subtotal
FROM orders o
JOIN customers   c ON c.customer_id = o.customer_id
JOIN order_items i ON i.order_id    = o.order_id
JOIN products    p ON p.product_id  = i.product_id
ORDER BY o.order_id, p.name;

-- SELF JOIN: a table against itself; each employee with their manager
SELECT e.name AS employee, m.name AS manager
FROM employees e
LEFT JOIN employees m ON m.employee_id = e.manager_id;

-- CROSS JOIN: all combinations (use with care)
SELECT c.name AS category, s.size FROM categories c CROSS JOIN (VALUES ('S'), ('M'), ('L')) AS s(size) LIMIT 6;
