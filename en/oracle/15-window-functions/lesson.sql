-- Lesson 15: window functions
SET DEFINE OFF
SET LINESIZE 200
SET PAGESIZE 100

-- A window function calculates over a group of rows without collapsing them: each row keeps its detail and also gets the result.
-- First, the total of each paid order in a CTE we reuse.

-- 1) Number and rank products by units sold: ROW_NUMBER, RANK and DENSE_RANK. With ties, RANK skips positions and DENSE_RANK does not.
WITH product_units AS (
    SELECT p.product_id, p.name, SUM(i.quantity) AS units
    FROM products p
    JOIN order_items i ON i.product_id = p.product_id
    JOIN orders o ON o.order_id = i.order_id
    WHERE o.status = 'PAID'
    GROUP BY p.product_id, p.name
)
SELECT name, units,
       ROW_NUMBER() OVER (ORDER BY units DESC, name) AS row_num,
       RANK()       OVER (ORDER BY units DESC)       AS rnk,
       DENSE_RANK() OVER (ORDER BY units DESC)       AS dense_rnk
FROM product_units
ORDER BY units DESC, name;

-- 2) PARTITION BY restarts the calculation per group: each customer's first order.
WITH order_totals AS (
    SELECT o.order_id, o.customer_id, o.order_date, SUM(i.quantity * i.unit_price) AS total
    FROM orders o
    JOIN order_items i ON i.order_id = o.order_id
    WHERE o.status = 'PAID'
    GROUP BY o.order_id, o.customer_id, o.order_date
), numbered AS (
    SELECT order_id, customer_id, order_date, total,
           ROW_NUMBER() OVER (PARTITION BY customer_id ORDER BY order_date, order_id) rn
    FROM order_totals
)
SELECT c.name, n.order_id, n.order_date, n.total
FROM numbered n
JOIN customers c ON c.customer_id = n.customer_id
WHERE n.rn = 1
ORDER BY n.customer_id;

-- 3) Running total: SUM() OVER with an order and a row frame.
WITH order_totals AS (
    SELECT o.order_id, o.customer_id, o.order_date, SUM(i.quantity * i.unit_price) AS total
    FROM orders o
    JOIN order_items i ON i.order_id = o.order_id
    WHERE o.status = 'PAID'
    GROUP BY o.order_id, o.customer_id, o.order_date
)
SELECT order_id, order_date, total,
       SUM(total) OVER (ORDER BY order_date, order_id
                        ROWS BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW) AS running_total
FROM order_totals
ORDER BY order_date, order_id;

-- 4) LAG and LEAD look at the previous and next row within the group.
WITH order_totals AS (
    SELECT o.order_id, o.customer_id, o.order_date, SUM(i.quantity * i.unit_price) AS total
    FROM orders o
    JOIN order_items i ON i.order_id = o.order_id
    WHERE o.status = 'PAID'
    GROUP BY o.order_id, o.customer_id, o.order_date
)
SELECT customer_id, order_id, order_date, total,
       LAG(total)  OVER (PARTITION BY customer_id ORDER BY order_date, order_id) AS previous_total,
       LEAD(total) OVER (PARTITION BY customer_id ORDER BY order_date, order_id) AS next_total
FROM order_totals
ORDER BY customer_id, order_date, order_id;

-- 5) Share of the total and quartiles: SUM() OVER () without an order adds up all rows; NTILE splits rows into equal groups.
WITH order_totals AS (
    SELECT o.order_id, o.customer_id, o.order_date, SUM(i.quantity * i.unit_price) AS total
    FROM orders o
    JOIN order_items i ON i.order_id = o.order_id
    WHERE o.status = 'PAID'
    GROUP BY o.order_id, o.customer_id, o.order_date
)
SELECT order_id, total,
       ROUND(total * 100.0 / SUM(total) OVER (), 1) AS pct_of_total,
       NTILE(4) OVER (ORDER BY total DESC) AS quartile
FROM order_totals
ORDER BY total DESC, order_id;
