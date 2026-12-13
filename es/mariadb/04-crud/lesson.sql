-- Lección 4: CRUD (crear, leer, actualizar, borrar)
USE skillshore_shop;

-- CREATE: las tablas padre primero
INSERT INTO categories (name) VALUES ('Drinks'), ('Bakery'), ('Merch'), ('Gift Cards');

INSERT INTO products (name, price, stock, category_id) VALUES
    ('Espresso',   4500, 100, 1), ('Latte',     6500, 80, 1), ('Cold Brew', 7000, 50, 1),
    ('Croissant',  5000,  40, 2), ('Brownie',   5500, 30, 2), ('Sandwich', 12000, 20, 2),
    ('Mug',       25000,  15, 3), ('Tote Bag', 18000,  0, 3),
    ('Mystery Box', 9000, 10, NULL);

INSERT INTO customers (name, email, city, created_at) VALUES
    ('Ana',    'ana@example.com',    'Bogotá',   '2026-10-01'),
    ('Luis',   'luis@example.com',   'Medellín', '2026-10-05'),
    ('Marta',  'marta@example.com',  'Cali',     '2026-10-09'),
    ('Pedro',  'pedro@example.com',  'Bogotá',   '2026-10-15'),
    ('Sofía',  'sofia@example.com',  'Medellín', '2026-10-20'),
    ('Diego',  'diego@example.com',  'Cali',     '2026-11-01');

INSERT INTO orders (customer_id, order_date, status) VALUES
    (1, '2026-11-02', 'PAID'),      (2, '2026-11-03', 'PAID'),
    (1, '2026-11-10', 'PAID'),      (3, '2026-11-12', 'CANCELLED'),
    (4, '2026-11-15', 'PAID'),      (5, '2026-11-20', 'PAID'),
    (2, '2026-11-25', 'PENDING'),   (1, '2026-12-01', 'PAID');

INSERT INTO order_items (order_id, product_id, quantity, unit_price) VALUES
    (1,1,2,4500), (1,4,1,5000),
    (2,2,1,6500), (2,6,1,12000),
    (3,1,1,4500), (3,5,2,5500),
    (4,7,1,25000),
    (5,3,2,7000), (5,4,2,5000),
    (6,2,2,6500), (6,5,1,5500), (6,7,1,25000),
    (7,1,3,4500),
    (8,2,1,6500), (8,3,1,7000), (8,6,2,12000);

INSERT INTO employees (name, manager_id) VALUES
    ('Lucía', NULL), ('Carlos', 1), ('Elena', 1), ('Andrés', 2), ('Paula', 2), ('Tomás', 3);

-- READ
SELECT * FROM products;

-- UPDATE: ¡siempre con WHERE!
UPDATE products SET price = 7500 WHERE name = 'Latte';
UPDATE products SET stock = stock + 20 WHERE name = 'Tote Bag';
SELECT name, stock FROM products WHERE name = 'Tote Bag';   -- MariaDB no tiene RETURNING en UPDATE: se consulta después
UPDATE products SET price = 6500 WHERE name = 'Latte';

-- DELETE
INSERT INTO customers (name, email, city) VALUES ('Temporary', 'temp@example.com', 'Cali');
SELECT LAST_INSERT_ID() AS nuevo_id;
DELETE FROM customers WHERE email = 'temp@example.com';

-- Las reglas protegen los datos (CHECK)
DROP PROCEDURE IF EXISTS demo_check;
DELIMITER //
CREATE PROCEDURE demo_check()
BEGIN
    DECLARE EXIT HANDLER FOR SQLEXCEPTION SELECT 'Rechazado: el precio no puede ser negativo' AS message;
    INSERT INTO products (name, price) VALUES ('Broken', -1);
END //
DELIMITER ;
CALL demo_check();
DROP PROCEDURE demo_check;
