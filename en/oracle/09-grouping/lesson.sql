-- Lesson 9: grouping (GROUP BY and aggregate functions)
SET DEFINE OFF
SET LINESIZE 200
SET PAGESIZE 100

SELECT COUNT(*) AS products, MIN(price) AS cheapest, MAX(price) AS priciest, ROUND(AVG(price), 2) AS average FROM products;

SELECT city, COUNT(*) AS customers FROM customers GROUP BY city ORDER BY customers DESC, city;

SELECT p.name, SUM(i.quantity) AS units, SUM(i.quantity * i.unit_price) AS revenue
FROM order_items i
JOIN products p ON p.product_id = i.product_id
GROUP BY p.name
ORDER BY revenue DESC;

-- Oracle does not allow the alias in GROUP BY: repeat the expression.
SELECT TO_CHAR(o.order_date, 'YYYY-MM') AS month, o.status, COUNT(*) AS orders
FROM orders o
GROUP BY TO_CHAR(o.order_date, 'YYYY-MM'), o.status
ORDER BY month, o.status;

-- COUNT(*) counts rows; COUNT(column) ignores NULLs
SELECT COUNT(*) AS all_products, COUNT(category_id) AS with_category FROM products;
