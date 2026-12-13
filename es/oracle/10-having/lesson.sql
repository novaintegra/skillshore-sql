-- Lección 10: HAVING (filtrar grupos)
SET DEFINE OFF
SET LINESIZE 200
SET PAGESIZE 100

SELECT c.name, COUNT(*) AS orders
FROM customers c
JOIN orders o ON o.customer_id = c.customer_id
GROUP BY c.name
HAVING COUNT(*) > 1
ORDER BY orders DESC;

SELECT c.name, SUM(i.quantity * i.unit_price) AS spent
FROM customers c
JOIN orders o      ON o.customer_id = c.customer_id
JOIN order_items i ON i.order_id    = o.order_id
WHERE o.status = 'PAID'
GROUP BY c.name
HAVING SUM(i.quantity * i.unit_price) > 30000
ORDER BY spent DESC;

SELECT p.name, COUNT(DISTINCT i.order_id) AS orders
FROM products p
JOIN order_items i ON i.product_id = p.product_id
GROUP BY p.name
HAVING COUNT(DISTINCT i.order_id) >= 3;
