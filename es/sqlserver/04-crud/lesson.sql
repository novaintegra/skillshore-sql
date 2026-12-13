-- Lección 4: CRUD (crear, leer, actualizar, borrar)
USE skillshore_shop;
GO

-- CREATE: las tablas padre primero. N'...' marca texto Unicode.
INSERT INTO categories (name) VALUES (N'Drinks'), (N'Bakery'), (N'Merch'), (N'Gift Cards');

INSERT INTO products (name, price, stock, category_id) VALUES
    (N'Espresso',   4500, 100, 1), (N'Latte',     6500, 80, 1), (N'Cold Brew', 7000, 50, 1),
    (N'Croissant',  5000,  40, 2), (N'Brownie',   5500, 30, 2), (N'Sandwich', 12000, 20, 2),
    (N'Mug',       25000,  15, 3), (N'Tote Bag', 18000,  0, 3),
    (N'Mystery Box', 9000, 10, NULL);

INSERT INTO customers (name, email, city, created_at) VALUES
    (N'Ana',    N'ana@example.com',    N'Bogotá',   '2026-10-01'),
    (N'Luis',   N'luis@example.com',   N'Medellín', '2026-10-05'),
    (N'Marta',  N'marta@example.com',  N'Cali',     '2026-10-09'),
    (N'Pedro',  N'pedro@example.com',  N'Bogotá',   '2026-10-15'),
    (N'Sofía',  N'sofia@example.com',  N'Medellín', '2026-10-20'),
    (N'Diego',  N'diego@example.com',  N'Cali',     '2026-11-01');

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
    (N'Lucía', NULL), (N'Carlos', 1), (N'Elena', 1), (N'Andrés', 2), (N'Paula', 2), (N'Tomás', 3);
GO

-- READ
SELECT * FROM products;

-- UPDATE: ¡siempre con WHERE! OUTPUT es el RETURNING de SQL Server.
UPDATE products SET price = 7500 WHERE name = N'Latte';
UPDATE products SET stock = stock + 20 OUTPUT inserted.name, inserted.stock WHERE name = N'Tote Bag';
UPDATE products SET price = 6500 WHERE name = N'Latte';

-- DELETE
INSERT INTO customers (name, email, city) VALUES (N'Temporary', N'temp@example.com', N'Cali');
DELETE FROM customers OUTPUT deleted.name, deleted.email WHERE email = N'temp@example.com';
GO

-- Las reglas protegen los datos (CHECK, error 547)
BEGIN TRY
    INSERT INTO products (name, price) VALUES (N'Broken', -1);
END TRY
BEGIN CATCH
    PRINT N'Rechazado: el precio no puede ser negativo';
END CATCH;
GO
