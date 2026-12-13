-- Lección 8: JOIN (inner, left, right, full outer)
\c skillshore_shop

-- INNER JOIN: solo las filas que coinciden en ambas tablas
SELECT o.order_id, c.name AS customer, o.order_date, o.status
FROM orders o
INNER JOIN customers c ON c.customer_id = o.customer_id
ORDER BY o.order_id;

-- LEFT JOIN: todos los de la izquierda; si no hay pareja, NULL. Clientes sin pedidos:
SELECT c.name, o.order_id
FROM customers c
LEFT JOIN orders o ON o.customer_id = c.customer_id
WHERE o.order_id IS NULL;

-- RIGHT JOIN: lo contrario. Categorías sin productos (las categorías quedan a la derecha):
SELECT p.name AS product, c.name AS category
FROM products p
RIGHT JOIN categories c ON c.category_id = p.category_id
WHERE p.product_id IS NULL;

-- FULL OUTER JOIN: todo de ambos lados, con NULL donde no hay pareja
SELECT p.name AS product, c.name AS category
FROM products p
FULL OUTER JOIN categories c ON c.category_id = p.category_id
WHERE p.product_id IS NULL OR c.category_id IS NULL;

-- Varios joins: detalle de cada pedido (cliente, producto, subtotal)
SELECT o.order_id, c.name AS customer, p.name AS product,
       i.quantity, i.quantity * i.unit_price AS subtotal
FROM orders o
JOIN customers   c ON c.customer_id = o.customer_id
JOIN order_items i ON i.order_id    = o.order_id
JOIN products    p ON p.product_id  = i.product_id
ORDER BY o.order_id, p.name;

-- SELF JOIN: una tabla contra sí misma; cada empleado con su jefe
SELECT e.name AS employee, m.name AS manager
FROM employees e
LEFT JOIN employees m ON m.employee_id = e.manager_id;

-- CROSS JOIN: todas las combinaciones (úsalo con cuidado)
SELECT c.name AS category, s.size FROM categories c CROSS JOIN (VALUES ('S'), ('M'), ('L')) AS s(size) LIMIT 6;
