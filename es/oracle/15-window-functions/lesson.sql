-- Lección 15: funciones de ventana
SET DEFINE OFF
SET LINESIZE 200
SET PAGESIZE 100

-- Una función de ventana calcula sobre un grupo de filas sin colapsarlas: cada fila conserva su detalle y además recibe el cálculo.
-- Primero, el total de cada pedido pagado, en una CTE que reutilizamos.

-- 1) Numerar y clasificar productos por unidades vendidas: ROW_NUMBER, RANK y DENSE_RANK. Con empates, RANK salta posiciones y DENSE_RANK no.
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

-- 2) PARTITION BY reinicia el cálculo por grupo: el primer pedido de cada cliente.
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

-- 3) Total acumulado: SUM() OVER con un orden y un marco de filas.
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

-- 4) LAG y LEAD miran la fila anterior y la siguiente dentro del grupo.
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

-- 5) Porcentaje del total y cuartiles: SUM() OVER () sin orden suma todas las filas; NTILE reparte en grupos iguales.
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
