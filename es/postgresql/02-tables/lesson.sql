-- Lección 2: crear tablas
\c skillshore_shop

-- Cada tabla tiene una llave primaria (PRIMARY KEY) que identifica cada fila.
CREATE TABLE categories (
    category_id INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    name        VARCHAR(50) NOT NULL UNIQUE
);

CREATE TABLE products (
    product_id  INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    name        VARCHAR(80)   NOT NULL,
    price       NUMERIC(10,2) NOT NULL CHECK (price >= 0),   -- regla: sin precios negativos
    stock       INTEGER       NOT NULL DEFAULT 0,            -- valor por defecto
    category_id INTEGER                                      -- la relación se agrega en la lección 3
);

CREATE TABLE customers (
    customer_id INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    name        VARCHAR(80)  NOT NULL,
    email       VARCHAR(120) NOT NULL UNIQUE,
    city        VARCHAR(50),
    created_at  DATE NOT NULL DEFAULT CURRENT_DATE
);

CREATE TABLE orders (
    order_id    INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    customer_id INTEGER NOT NULL,
    order_date  DATE    NOT NULL,
    status      VARCHAR(12) NOT NULL DEFAULT 'PENDING'
                CHECK (status IN ('PENDING', 'PAID', 'CANCELLED'))
);

CREATE TABLE order_items (
    order_id   INTEGER NOT NULL,
    product_id INTEGER NOT NULL,
    quantity   INTEGER NOT NULL CHECK (quantity > 0),
    unit_price NUMERIC(10,2) NOT NULL,
    PRIMARY KEY (order_id, product_id)                       -- llave compuesta
);

CREATE TABLE employees (
    employee_id INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    name        VARCHAR(80) NOT NULL,
    manager_id  INTEGER
);

-- Ver las tablas creadas
\dt
-- Ver la estructura de una tabla
\d products

-- Modificar una tabla ya creada
ALTER TABLE customers ADD COLUMN phone VARCHAR(20);
ALTER TABLE customers DROP COLUMN phone;
