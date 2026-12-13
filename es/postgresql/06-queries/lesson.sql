-- Lección 6: consultas con SELECT
\c skillshore_shop

-- Columnas específicas y alias
SELECT name AS producto, price AS precio FROM products;

-- Filtrar con WHERE
SELECT name, price FROM products WHERE price > 6000;

-- Ordenar y limitar: los 3 productos más caros
SELECT name, price FROM products ORDER BY price DESC LIMIT 3;

-- Valores distintos
SELECT DISTINCT city FROM customers ORDER BY city;

-- Expresiones calculadas
SELECT name, price, price * 1.19 AS precio_con_iva FROM products;

-- CASE: lógica condicional dentro de la consulta
SELECT name, stock,
       CASE WHEN stock = 0   THEN 'agotado'
            WHEN stock < 20  THEN 'poco'
            ELSE 'suficiente' END AS estado
FROM products
ORDER BY stock;

-- Paginación: saltar 3 filas y traer las 3 siguientes
SELECT product_id, name FROM products ORDER BY product_id LIMIT 3 OFFSET 3;
