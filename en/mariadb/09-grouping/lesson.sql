-- Lesson 9: grouping (GROUP BY and aggregate functions)
USE skillshore_shop;

SELECT COUNT(*) AS products, MIN(price) AS cheapest, MAX(price) AS priciest, ROUND(AVG(price), 2) AS average FROM products;

SELECT city, COUNT(*) AS customers FROM customers GROUP BY city ORDER BY customers DESC, city;

SELECT p.name, SUM(i.quantity) AS units, SUM(i.quantity * i.unit_price) AS revenue
FROM order_items i
JOIN products p ON p.product_id = i.product_id
GROUP BY p.name
ORDER BY revenue DESC;

-- Sales per month and status. DATE_FORMAT replaces to_char.
SELECT DATE_FORMAT(o.order_date, '%Y-%m') AS month, o.status, COUNT(*) AS orders
FROM orders o
GROUP BY month, o.status
ORDER BY month, o.status;

-- COUNT(*) counts rows; COUNT(column) ignores NULLs
SELECT COUNT(*) AS all_products, COUNT(category_id) AS with_category FROM products;
