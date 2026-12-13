-- Lesson 9: grouping (GROUP BY and aggregate functions)
\c skillshore_shop

-- Aggregates over the whole table
SELECT COUNT(*) AS products, MIN(price) AS cheapest, MAX(price) AS priciest, ROUND(AVG(price), 2) AS average
FROM products;

-- GROUP BY: one row per group. Customers per city:
SELECT city, COUNT(*) AS customers FROM customers GROUP BY city ORDER BY customers DESC, city;

-- Total sales per product (join + group by)
SELECT p.name, SUM(i.quantity) AS units, SUM(i.quantity * i.unit_price) AS revenue
FROM order_items i
JOIN products p ON p.product_id = i.product_id
GROUP BY p.name
ORDER BY revenue DESC;

-- Group by two columns: sales per month and status
SELECT to_char(o.order_date, 'YYYY-MM') AS month, o.status, COUNT(*) AS orders
FROM orders o
GROUP BY month, o.status
ORDER BY month, o.status;

-- Rule: every SELECT column that is not an aggregate must appear in GROUP BY.
-- COUNT(*) counts rows; COUNT(column) ignores NULLs
SELECT COUNT(*) AS all_products, COUNT(category_id) AS with_category FROM products;
