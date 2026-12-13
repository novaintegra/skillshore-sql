-- Lección 12: CTE (WITH)
\c skillshore_shop

-- Una CTE es una consulta con nombre que haces antes de la consulta principal. Hace el SQL legible.
WITH order_totals AS (
    SELECT o.order_id, o.customer_id, SUM(i.quantity * i.unit_price) AS total
    FROM orders o
    JOIN order_items i ON i.order_id = o.order_id
    WHERE o.status = 'PAID'
    GROUP BY o.order_id, o.customer_id
)
SELECT c.name, COUNT(*) AS orders, SUM(t.total) AS spent, ROUND(AVG(t.total), 0) AS avg_ticket
FROM order_totals t
JOIN customers c ON c.customer_id = t.customer_id
GROUP BY c.name
ORDER BY spent DESC;

-- Varias CTE encadenadas: clientes que gastan más que el promedio
WITH spent AS (
    SELECT o.customer_id, SUM(i.quantity * i.unit_price) AS total
    FROM orders o JOIN order_items i ON i.order_id = o.order_id
    WHERE o.status = 'PAID'
    GROUP BY o.customer_id
),
avg_spent AS (SELECT AVG(total) AS avg_total FROM spent)
SELECT c.name, s.total
FROM spent s
JOIN customers c ON c.customer_id = s.customer_id
CROSS JOIN avg_spent a
WHERE s.total > a.avg_total
ORDER BY s.total DESC;

-- CTE recursiva: recorre una jerarquía (el organigrama) hacia abajo
WITH RECURSIVE org AS (
    SELECT employee_id, name, manager_id, 1 AS level, name::text AS path
    FROM employees WHERE manager_id IS NULL                    -- punto de partida
    UNION ALL
    SELECT e.employee_id, e.name, e.manager_id, o.level + 1, o.path || ' > ' || e.name
    FROM employees e
    JOIN org o ON e.manager_id = o.employee_id                 -- paso recursivo
)
SELECT level, path FROM org ORDER BY path;
