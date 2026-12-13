-- Lección 3: relaciones entre tablas (llaves foráneas)
USE skillshore_shop;
GO

-- Uno a muchos: una categoría tiene muchos productos.
ALTER TABLE products ADD CONSTRAINT fk_products_category FOREIGN KEY (category_id) REFERENCES categories (category_id);
-- Uno a muchos: un cliente tiene muchos pedidos.
ALTER TABLE orders ADD CONSTRAINT fk_orders_customer FOREIGN KEY (customer_id) REFERENCES customers (customer_id);
-- Muchos a muchos: tabla intermedia order_items.
ALTER TABLE order_items ADD CONSTRAINT fk_items_order   FOREIGN KEY (order_id)   REFERENCES orders (order_id) ON DELETE CASCADE;
ALTER TABLE order_items ADD CONSTRAINT fk_items_product FOREIGN KEY (product_id) REFERENCES products (product_id);
-- Autorrelación: el jefe de un empleado es otro empleado.
ALTER TABLE employees ADD CONSTRAINT fk_employees_manager FOREIGN KEY (manager_id) REFERENCES employees (employee_id);
GO

-- La base protege la integridad. TRY/CATCH captura el error 547 (violación de llave foránea).
BEGIN TRY
    INSERT INTO order_items (order_id, product_id, quantity, unit_price) VALUES (999, 1, 1, 1000);
END TRY
BEGIN CATCH
    PRINT N'Rechazado: el pedido 999 no existe (error ' + CAST(ERROR_NUMBER() AS NVARCHAR(10)) + N')';
END CATCH;
GO
