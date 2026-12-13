-- Lesson 13: views
\c skillshore_shop

-- A view stores a named query. It stores no data: it is computed each time.
CREATE OR REPLACE VIEW v_order_details AS
SELECT o.order_id, o.order_date, o.status, c.name AS customer, c.city,
       p.name AS product, i.quantity, i.quantity * i.unit_price AS subtotal
FROM orders o
JOIN customers   c ON c.customer_id = o.customer_id
JOIN order_items i ON i.order_id    = o.order_id
JOIN products    p ON p.product_id  = i.product_id;

-- Query it as if it were a table
SELECT customer, SUM(subtotal) AS total FROM v_order_details WHERE status = 'PAID' GROUP BY customer ORDER BY total DESC;

-- Materialized view: stores the result (fast) and must be refreshed
CREATE MATERIALIZED VIEW mv_sales_by_month AS
SELECT to_char(order_date, 'YYYY-MM') AS month, SUM(subtotal) AS total
FROM v_order_details WHERE status = 'PAID' GROUP BY 1;

SELECT * FROM mv_sales_by_month ORDER BY month;

-- After the data changes, refresh it
REFRESH MATERIALIZED VIEW mv_sales_by_month;

-- Views also give limited access (hide sensitive columns)
CREATE OR REPLACE VIEW v_customers_public AS SELECT customer_id, name, city FROM customers;
SELECT * FROM v_customers_public;
