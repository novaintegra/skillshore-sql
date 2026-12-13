-- Lección 3: relaciones entre tablas (llaves foráneas)
SET DEFINE OFF
SET SERVEROUTPUT ON

-- Uno a muchos: una categoría tiene muchos productos.
ALTER TABLE products ADD CONSTRAINT fk_products_category FOREIGN KEY (category_id) REFERENCES categories (category_id);
-- Uno a muchos: un cliente tiene muchos pedidos.
ALTER TABLE orders ADD CONSTRAINT fk_orders_customer FOREIGN KEY (customer_id) REFERENCES customers (customer_id);
-- Muchos a muchos: tabla intermedia order_items.
ALTER TABLE order_items ADD CONSTRAINT fk_items_order   FOREIGN KEY (order_id)   REFERENCES orders (order_id) ON DELETE CASCADE;
ALTER TABLE order_items ADD CONSTRAINT fk_items_product FOREIGN KEY (product_id) REFERENCES products (product_id);
-- Autorrelación: el jefe de un empleado es otro empleado.
ALTER TABLE employees ADD CONSTRAINT fk_employees_manager FOREIGN KEY (manager_id) REFERENCES employees (employee_id);

-- La base protege la integridad. ORA-02291 = no existe la llave padre.
BEGIN
    INSERT INTO order_items (order_id, product_id, quantity, unit_price) VALUES (999, 1, 1, 1000);
EXCEPTION WHEN OTHERS THEN
    DBMS_OUTPUT.PUT_LINE('Rechazado: el pedido 999 no existe (SQLCODE ' || SQLCODE || ')');
END;
/
