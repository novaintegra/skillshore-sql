-- Lección 12: CTE (WITH)
USE skillshore_shop;
GO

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

-- CTE recursiva: en T-SQL se escribe solo WITH (sin la palabra RECURSIVE).
WITH org AS (
    SELECT employee_id, name, manager_id, 1 AS level, CAST(name AS NVARCHAR(400)) AS path
    FROM employees WHERE manager_id IS NULL
    UNION ALL
    SELECT e.employee_id, e.name, e.manager_id, o.level + 1, CAST(o.path + N' > ' + e.name AS NVARCHAR(400))
    FROM employees e
    JOIN org o ON e.manager_id = o.employee_id
)
SELECT level, path FROM org ORDER BY path;
GO
