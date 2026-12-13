-- Lección 6: consultas con SELECT
SET DEFINE OFF
SET LINESIZE 200
SET PAGESIZE 100

SELECT name AS "producto", price AS "precio" FROM products;

SELECT name, price FROM products WHERE price > 6000;

-- FETCH FIRST: los 3 productos más caros (Oracle 12c+, no existe LIMIT)
SELECT name, price FROM products ORDER BY price DESC FETCH FIRST 3 ROWS ONLY;

SELECT DISTINCT city FROM customers ORDER BY city;

SELECT name, price, price * 1.19 AS "precio_con_iva" FROM products;

SELECT name, stock,
       CASE WHEN stock = 0  THEN 'agotado'
            WHEN stock < 20 THEN 'poco'
            ELSE 'suficiente' END AS "estado"
FROM products
ORDER BY stock;

-- Paginación
SELECT product_id, name FROM products ORDER BY product_id OFFSET 3 ROWS FETCH NEXT 3 ROWS ONLY;

-- DUAL: tabla de una fila para calcular sin tabla
SELECT 2 + 3 AS result, SYSDATE AS today FROM dual;
