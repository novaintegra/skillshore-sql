-- Lección 13: vistas
USE skillshore_shop;
GO

CREATE OR ALTER VIEW v_order_details AS
SELECT o.order_id, o.order_date, o.status, c.name AS customer, c.city,
       p.name AS product, i.quantity, i.quantity * i.unit_price AS subtotal
FROM orders o
JOIN customers   c ON c.customer_id = o.customer_id
JOIN order_items i ON i.order_id    = o.order_id
JOIN products    p ON p.product_id  = i.product_id;
GO

SELECT customer, SUM(subtotal) AS total FROM v_order_details WHERE status = 'PAID' GROUP BY customer ORDER BY total DESC;

-- SQL Server no tiene vistas materializadas simples (existen las vistas indexadas con muchas restricciones).
-- Aquí se simula con una tabla que se recarga.
IF OBJECT_ID('mv_sales_by_month') IS NOT NULL DROP TABLE mv_sales_by_month;
SELECT FORMAT(order_date, 'yyyy-MM') AS month, SUM(subtotal) AS total
INTO mv_sales_by_month
FROM v_order_details WHERE status = 'PAID' GROUP BY FORMAT(order_date, 'yyyy-MM');

SELECT * FROM mv_sales_by_month ORDER BY month;

-- Refrescar: vaciar y volver a cargar (o un trabajo programado de SQL Server Agent)
TRUNCATE TABLE mv_sales_by_month;
INSERT INTO mv_sales_by_month SELECT FORMAT(order_date, 'yyyy-MM'), SUM(subtotal) FROM v_order_details WHERE status = 'PAID' GROUP BY FORMAT(order_date, 'yyyy-MM');
GO

CREATE OR ALTER VIEW v_customers_public AS SELECT customer_id, name, city FROM customers;
GO
SELECT * FROM v_customers_public;
GO
