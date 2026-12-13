-- Lesson 2: create tables
-- Run:  sqlplus skillshore_shop/skillshore@localhost/FREEPDB1 @lesson.sql
SET DEFINE OFF
SET SERVEROUTPUT ON
SET LINESIZE 200

-- IDENTITY exists since Oracle 12c. VARCHAR2 is Oracle's standard text type.
CREATE TABLE categories (
    category_id NUMBER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    name        VARCHAR2(50) NOT NULL UNIQUE
);

CREATE TABLE products (
    product_id  NUMBER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    name        VARCHAR2(80)  NOT NULL,
    price       NUMBER(10,2)  NOT NULL CHECK (price >= 0),   -- rule: no negative prices
    stock       NUMBER(10)    DEFAULT 0 NOT NULL,            -- in Oracle DEFAULT goes before NOT NULL
    category_id NUMBER                                       -- the relationship is added in lesson 3
);

CREATE TABLE customers (
    customer_id NUMBER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    name        VARCHAR2(80)  NOT NULL,
    email       VARCHAR2(120) NOT NULL UNIQUE,
    city        VARCHAR2(50),
    created_at  DATE DEFAULT TRUNC(SYSDATE) NOT NULL
);

CREATE TABLE orders (
    order_id    NUMBER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    customer_id NUMBER NOT NULL,
    order_date  DATE NOT NULL,
    status      VARCHAR2(12) DEFAULT 'PENDING' NOT NULL
                CHECK (status IN ('PENDING', 'PAID', 'CANCELLED'))
);

CREATE TABLE order_items (
    order_id   NUMBER NOT NULL,
    product_id NUMBER NOT NULL,
    quantity   NUMBER(10) NOT NULL CHECK (quantity > 0),
    unit_price NUMBER(10,2) NOT NULL,
    PRIMARY KEY (order_id, product_id)                       -- composite key
);

CREATE TABLE employees (
    employee_id NUMBER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    name        VARCHAR2(80) NOT NULL,
    manager_id  NUMBER
);

-- List the tables and show a table's structure
SELECT table_name FROM user_tables ORDER BY table_name;
DESCRIBE products

-- Change an existing table
ALTER TABLE customers ADD (phone VARCHAR2(20));
ALTER TABLE customers DROP COLUMN phone;
