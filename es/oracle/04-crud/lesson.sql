-- Lección 4: CRUD (crear, leer, actualizar, borrar)
SET DEFINE OFF
SET SERVEROUTPUT ON
SET LINESIZE 200

-- CREATE: las tablas padre primero. Oracle inserta una fila por INSERT (o usa INSERT ALL).
INSERT INTO categories (name) VALUES ('Drinks');
INSERT INTO categories (name) VALUES ('Bakery');
INSERT INTO categories (name) VALUES ('Merch');
INSERT INTO categories (name) VALUES ('Gift Cards');

INSERT INTO products (name, price, stock, category_id) VALUES ('Espresso', 4500, 100, 1);
INSERT INTO products (name, price, stock, category_id) VALUES ('Latte', 6500, 80, 1);
INSERT INTO products (name, price, stock, category_id) VALUES ('Cold Brew', 7000, 50, 1);
INSERT INTO products (name, price, stock, category_id) VALUES ('Croissant', 5000, 40, 2);
INSERT INTO products (name, price, stock, category_id) VALUES ('Brownie', 5500, 30, 2);
INSERT INTO products (name, price, stock, category_id) VALUES ('Sandwich', 12000, 20, 2);
INSERT INTO products (name, price, stock, category_id) VALUES ('Mug', 25000, 15, 3);
INSERT INTO products (name, price, stock, category_id) VALUES ('Tote Bag', 18000, 0, 3);
INSERT INTO products (name, price, stock, category_id) VALUES ('Mystery Box', 9000, 10, NULL);

INSERT INTO customers (name, email, city, created_at) VALUES ('Ana', 'ana@example.com', 'Bogotá', DATE '2026-10-01');
INSERT INTO customers (name, email, city, created_at) VALUES ('Luis', 'luis@example.com', 'Medellín', DATE '2026-10-05');
INSERT INTO customers (name, email, city, created_at) VALUES ('Marta', 'marta@example.com', 'Cali', DATE '2026-10-09');
INSERT INTO customers (name, email, city, created_at) VALUES ('Pedro', 'pedro@example.com', 'Bogotá', DATE '2026-10-15');
INSERT INTO customers (name, email, city, created_at) VALUES ('Sofía', 'sofia@example.com', 'Medellín', DATE '2026-10-20');
INSERT INTO customers (name, email, city, created_at) VALUES ('Diego', 'diego@example.com', 'Cali', DATE '2026-11-01');

INSERT INTO orders (customer_id, order_date, status) VALUES (1, DATE '2026-11-02', 'PAID');
INSERT INTO orders (customer_id, order_date, status) VALUES (2, DATE '2026-11-03', 'PAID');
INSERT INTO orders (customer_id, order_date, status) VALUES (1, DATE '2026-11-10', 'PAID');
INSERT INTO orders (customer_id, order_date, status) VALUES (3, DATE '2026-11-12', 'CANCELLED');
INSERT INTO orders (customer_id, order_date, status) VALUES (4, DATE '2026-11-15', 'PAID');
INSERT INTO orders (customer_id, order_date, status) VALUES (5, DATE '2026-11-20', 'PAID');
INSERT INTO orders (customer_id, order_date, status) VALUES (2, DATE '2026-11-25', 'PENDING');
INSERT INTO orders (customer_id, order_date, status) VALUES (1, DATE '2026-12-01', 'PAID');

INSERT INTO order_items (order_id, product_id, quantity, unit_price) VALUES (1, 1, 2, 4500);
INSERT INTO order_items (order_id, product_id, quantity, unit_price) VALUES (1, 4, 1, 5000);
INSERT INTO order_items (order_id, product_id, quantity, unit_price) VALUES (2, 2, 1, 6500);
INSERT INTO order_items (order_id, product_id, quantity, unit_price) VALUES (2, 6, 1, 12000);
INSERT INTO order_items (order_id, product_id, quantity, unit_price) VALUES (3, 1, 1, 4500);
INSERT INTO order_items (order_id, product_id, quantity, unit_price) VALUES (3, 5, 2, 5500);
INSERT INTO order_items (order_id, product_id, quantity, unit_price) VALUES (4, 7, 1, 25000);
INSERT INTO order_items (order_id, product_id, quantity, unit_price) VALUES (5, 3, 2, 7000);
INSERT INTO order_items (order_id, product_id, quantity, unit_price) VALUES (5, 4, 2, 5000);
INSERT INTO order_items (order_id, product_id, quantity, unit_price) VALUES (6, 2, 2, 6500);
INSERT INTO order_items (order_id, product_id, quantity, unit_price) VALUES (6, 5, 1, 5500);
INSERT INTO order_items (order_id, product_id, quantity, unit_price) VALUES (6, 7, 1, 25000);
INSERT INTO order_items (order_id, product_id, quantity, unit_price) VALUES (7, 1, 3, 4500);
INSERT INTO order_items (order_id, product_id, quantity, unit_price) VALUES (8, 2, 1, 6500);
INSERT INTO order_items (order_id, product_id, quantity, unit_price) VALUES (8, 3, 1, 7000);
INSERT INTO order_items (order_id, product_id, quantity, unit_price) VALUES (8, 6, 2, 12000);

INSERT INTO employees (name, manager_id) VALUES ('Lucía', NULL);
INSERT INTO employees (name, manager_id) VALUES ('Carlos', 1);
INSERT INTO employees (name, manager_id) VALUES ('Elena', 1);
INSERT INTO employees (name, manager_id) VALUES ('Andrés', 2);
INSERT INTO employees (name, manager_id) VALUES ('Paula', 2);
INSERT INTO employees (name, manager_id) VALUES ('Tomás', 3);
COMMIT;

-- READ
SELECT * FROM products;

-- UPDATE: ¡siempre con WHERE! RETURNING INTO funciona dentro de PL/SQL.
UPDATE products SET price = 7500 WHERE name = 'Latte';
UPDATE products SET price = 6500 WHERE name = 'Latte';
DECLARE
    v_stock products.stock%TYPE;
BEGIN
    UPDATE products SET stock = stock + 20 WHERE name = 'Tote Bag' RETURNING stock INTO v_stock;
    DBMS_OUTPUT.PUT_LINE('Tote Bag stock: ' || v_stock);
END;
/

-- DELETE
INSERT INTO customers (name, email, city) VALUES ('Temporary', 'temp@example.com', 'Cali');
DELETE FROM customers WHERE email = 'temp@example.com';
COMMIT;

-- Las reglas protegen los datos (CHECK, ORA-02290)
BEGIN
    INSERT INTO products (name, price) VALUES ('Broken', -1);
EXCEPTION WHEN OTHERS THEN
    DBMS_OUTPUT.PUT_LINE('Rechazado: el precio no puede ser negativo (SQLCODE ' || SQLCODE || ')');
END;
/
