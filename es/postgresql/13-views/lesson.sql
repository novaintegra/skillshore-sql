-- Lección 13: vistas
\c skillshore_shop

-- Una vista guarda una consulta con nombre. No guarda datos: se calcula cada vez.
CREATE OR REPLACE VIEW v_order_details AS
SELECT o.order_id, o.order_date, o.status, c.name AS customer, c.city,
       p.name AS product, i.quantity, i.quantity * i.unit_price AS subtotal
FROM orders o
JOIN customers   c ON c.customer_id = o.customer_id
JOIN order_items i ON i.order_id    = o.order_id
JOIN products    p ON p.product_id  = i.product_id;

-- Se consulta como si fuera una tabla
SELECT customer, SUM(subtotal) AS total FROM v_order_details WHERE status = 'PAID' GROUP BY customer ORDER BY total DESC;

-- Vista materializada: guarda el resultado (rápida) y hay que refrescarla
CREATE MATERIALIZED VIEW mv_sales_by_month AS
SELECT to_char(order_date, 'YYYY-MM') AS month, SUM(subtotal) AS total
FROM v_order_details WHERE status = 'PAID' GROUP BY 1;

SELECT * FROM mv_sales_by_month ORDER BY month;

-- Después de cambiar los datos, se refresca
REFRESH MATERIALIZED VIEW mv_sales_by_month;

-- Las vistas también sirven para dar permisos limitados (ocultar columnas sensibles)
CREATE OR REPLACE VIEW v_customers_public AS SELECT customer_id, name, city FROM customers;
SELECT * FROM v_customers_public;
