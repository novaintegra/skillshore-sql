-- Lesson 2: create tables
USE skillshore_shop;
GO

-- NVARCHAR: stores accents correctly (Unicode)
CREATE TABLE categories (
    category_id INT IDENTITY(1,1) PRIMARY KEY,
    name        NVARCHAR(50) NOT NULL UNIQUE
);

CREATE TABLE products (
    product_id  INT IDENTITY(1,1) PRIMARY KEY,
    name        NVARCHAR(80)  NOT NULL,
    price       DECIMAL(10,2) NOT NULL CHECK (price >= 0),   -- rule: no negative prices
    stock       INT           NOT NULL DEFAULT 0,
    category_id INT NULL                                     -- the relationship is added in lesson 3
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
    PRIMARY KEY (order_id, product_id)                       -- composite key
);

CREATE TABLE employees (
    employee_id INT IDENTITY(1,1) PRIMARY KEY,
    name        NVARCHAR(80) NOT NULL,
    manager_id  INT NULL
);
GO

-- List the tables and show a table's structure
SELECT name FROM sys.tables ORDER BY name;
EXEC sp_help 'products';

-- Change an existing table
ALTER TABLE customers ADD phone NVARCHAR(20) NULL;
ALTER TABLE customers DROP COLUMN phone;
GO
