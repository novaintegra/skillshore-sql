-- Lesson 10: HAVING (filter groups)
\c skillshore_shop

-- WHERE filters ROWS before grouping; HAVING filters GROUPS after grouping.

-- Customers with more than one order
SELECT c.name, COUNT(*) AS orders
FROM customers c
JOIN orders o ON o.customer_id = c.customer_id
GROUP BY c.name
HAVING COUNT(*) > 1
ORDER BY orders DESC;

-- Combine both: only paid orders (WHERE) and customers who spent over 30,000 (HAVING)
SELECT c.name, SUM(i.quantity * i.unit_price) AS spent
FROM customers c
JOIN orders o      ON o.customer_id = c.customer_id
JOIN order_items i ON i.order_id    = o.order_id
WHERE o.status = 'PAID'
GROUP BY c.name
HAVING SUM(i.quantity * i.unit_price) > 30000
ORDER BY spent DESC;

-- Products sold in 3 or more orders
SELECT p.name, COUNT(DISTINCT i.order_id) AS orders
FROM products p
JOIN order_items i ON i.product_id = p.product_id
GROUP BY p.name
HAVING COUNT(DISTINCT i.order_id) >= 3;
