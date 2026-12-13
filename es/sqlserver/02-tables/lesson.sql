-- Lección 2: crear tablas
USE skillshore_shop;
GO

-- NVARCHAR: guarda tildes y ñ correctamente (Unicode)
CREATE TABLE categories (
    category_id INT IDENTITY(1,1) PRIMARY KEY,
    name        NVARCHAR(50) NOT NULL UNIQUE
);

CREATE TABLE products (
    product_id  INT IDENTITY(1,1) PRIMARY KEY,
    name        NVARCHAR(80)  NOT NULL,
    price       DECIMAL(10,2) NOT NULL CHECK (price >= 0),   -- regla: sin precios negativos
    stock       INT           NOT NULL DEFAULT 0,
    category_id INT NULL                                     -- la relación se agrega en la lección 3
);

CREATE TABLE customers (
    customer_id INT IDENTITY(1,1) PRIMARY KEY,
    name        NVARCHAR(80)  NOT NULL,
    email       NVARCHAR(120) NOT NULL UNIQUE,
    city        NVARCHAR(50)  NULL,
    created_at  DATE NOT NULL DEFAULT CAST(GETDATE() AS DATE)
);

CREATE TABLE orders (
    order_id    INT IDENTITY(1,1) PRIMARY KEY,
    customer_id INT  NOT NULL,
    order_date  DATE NOT NULL,
    status      NVARCHAR(12) NOT NULL DEFAULT 'PENDING'
                CHECK (status IN ('PENDING', 'PAID', 'CANCELLED'))
);

CREATE TABLE order_items (
    order_id   INT NOT NULL,
    product_id INT NOT NULL,
    quantity   INT NOT NULL CHECK (quantity > 0),
    unit_price DECIMAL(10,2) NOT NULL,
    PRIMARY KEY (order_id, product_id)                       -- llave compuesta
);

CREATE TABLE employees (
    employee_id INT IDENTITY(1,1) PRIMARY KEY,
    name        NVARCHAR(80) NOT NULL,
    manager_id  INT NULL
);
GO

-- Ver las tablas y la estructura de una tabla
SELECT name FROM sys.tables ORDER BY name;
EXEC sp_help 'products';

-- Modificar una tabla ya creada
ALTER TABLE customers ADD phone NVARCHAR(20) NULL;
ALTER TABLE customers DROP COLUMN phone;
GO
