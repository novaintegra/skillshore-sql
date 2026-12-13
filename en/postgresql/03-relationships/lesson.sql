-- Lesson 3: relationships between tables (foreign keys)
\c skillshore_shop

-- One to many: one category has many products.
ALTER TABLE products
    ADD CONSTRAINT fk_products_category
    FOREIGN KEY (category_id) REFERENCES categories (category_id);

-- One to many: one customer has many orders.
ALTER TABLE orders
    ADD CONSTRAINT fk_orders_customer
    FOREIGN KEY (customer_id) REFERENCES customers (customer_id);

-- Many to many: an order has many products and a product is in many orders.
-- It is solved with a junction table (order_items) holding two foreign keys.
ALTER TABLE order_items
    ADD CONSTRAINT fk_items_order   FOREIGN KEY (order_id)   REFERENCES orders (order_id) ON DELETE CASCADE,
    ADD CONSTRAINT fk_items_product FOREIGN KEY (product_id) REFERENCES products (product_id);

-- Self reference: an employee's manager is another employee.
ALTER TABLE employees
    ADD CONSTRAINT fk_employees_manager FOREIGN KEY (manager_id) REFERENCES employees (employee_id);

-- The database protects integrity: a line for an order that does not exist is rejected.
DO $$
BEGIN
    INSERT INTO order_items (order_id, product_id, quantity, unit_price) VALUES (999, 1, 1, 1000);
EXCEPTION WHEN foreign_key_violation THEN
    RAISE NOTICE 'Rejected: order 999 does not exist';
END $$;
