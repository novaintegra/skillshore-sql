-- Lección 13: vistas
USE skillshore_shop;

CREATE OR REPLACE VIEW v_order_details AS
SELECT o.order_id, o.order_date, o.status, c.name AS customer, c.city,
       p.name AS product, i.quantity, i.quantity * i.unit_price AS subtotal
FROM orders o
JOIN customers   c ON c.customer_id = o.customer_id
JOIN order_items i ON i.order_id    = o.order_id
JOIN products    p ON p.product_id  = i.product_id;

SELECT customer, SUM(subtotal) AS total FROM v_order_details WHERE status = 'PAID' GROUP BY customer ORDER BY total DESC;

-- MariaDB no tiene vistas materializadas. Se simulan con una tabla que se recarga.
DROP TABLE IF EXISTS mv_sales_by_month;
CREATE TABLE mv_sales_by_month AS
SELECT DATE_FORMAT(order_date, '%Y-%m') AS month, SUM(subtotal) AS total
FROM v_order_details WHERE status = 'PAID' GROUP BY 1;

SELECT * FROM mv_sales_by_month ORDER BY month;

-- Para refrescarla: TRUNCATE + INSERT ... SELECT, o un evento programado (CREATE EVENT).
TRUNCATE TABLE mv_sales_by_month;
INSERT INTO mv_sales_by_month SELECT DATE_FORMAT(order_date, '%Y-%m'), SUM(subtotal) FROM v_order_details WHERE status = 'PAID' GROUP BY 1;

CREATE OR REPLACE VIEW v_customers_public AS SELECT customer_id, name, city FROM customers;
SELECT * FROM v_customers_public;
