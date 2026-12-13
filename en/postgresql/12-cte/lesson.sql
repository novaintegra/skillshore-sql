-- Lesson 12: CTE (WITH)
\c skillshore_shop

-- A CTE is a named query you define before the main query. It makes SQL readable.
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

-- Chained CTEs: customers who spend more than average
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

-- Recursive CTE: walks a hierarchy (the org chart) downward
WITH RECURSIVE org AS (
    SELECT employee_id, name, manager_id, 1 AS level, name::text AS path
    FROM employees WHERE manager_id IS NULL                    -- starting point
    UNION ALL
    SELECT e.employee_id, e.name, e.manager_id, o.level + 1, o.path || ' > ' || e.name
    FROM employees e
    JOIN org o ON e.manager_id = o.employee_id                 -- recursive step
)
SELECT level, path FROM org ORDER BY path;
