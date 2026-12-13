-- Lesson 13: views
SET DEFINE OFF
SET LINESIZE 200
SET PAGESIZE 100

CREATE OR REPLACE VIEW v_order_details AS
SELECT o.order_id, o.order_date, o.status, c.name AS customer, c.city,
       p.name AS product, i.quantity, i.quantity * i.unit_price AS subtotal
FROM orders o
JOIN customers   c ON c.customer_id = o.customer_id
JOIN order_items i ON i.order_id    = o.order_id
JOIN products    p ON p.product_id  = i.product_id;

SELECT customer, SUM(subtotal) AS total FROM v_order_details WHERE status = 'PAID' GROUP BY customer ORDER BY total DESC;

-- Materialized view: Oracle supports it natively.
CREATE MATERIALIZED VIEW mv_sales_by_month
    BUILD IMMEDIATE REFRESH COMPLETE ON DEMAND
AS
SELECT TO_CHAR(order_date, 'YYYY-MM') AS month, SUM(subtotal) AS total
FROM v_order_details WHERE status = 'PAID'
GROUP BY TO_CHAR(order_date, 'YYYY-MM');

SELECT * FROM mv_sales_by_month ORDER BY month;

-- Refresh when the data changes
EXEC DBMS_MVIEW.REFRESH('MV_SALES_BY_MONTH');

CREATE OR REPLACE VIEW v_customers_public AS SELECT customer_id, name, city FROM customers;
SELECT * FROM v_customers_public;
