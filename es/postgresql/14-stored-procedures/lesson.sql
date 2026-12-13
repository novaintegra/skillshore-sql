-- Lección 14: funciones y procedimientos almacenados
\c skillshore_shop

-- Función: recibe parámetros y devuelve un valor o una tabla
CREATE OR REPLACE FUNCTION customer_total(p_customer_id INTEGER)
RETURNS NUMERIC AS $$
    SELECT COALESCE(SUM(i.quantity * i.unit_price), 0)
    FROM orders o JOIN order_items i ON i.order_id = o.order_id
    WHERE o.customer_id = p_customer_id AND o.status = 'PAID';
$$ LANGUAGE sql STABLE;

SELECT name, customer_total(customer_id) AS total FROM customers ORDER BY total DESC;

-- Procedimiento: ejecuta varias acciones juntas con CALL. Si algo falla, no se guarda nada.
CREATE OR REPLACE PROCEDURE place_order(p_customer_id INTEGER, p_product_id INTEGER, p_quantity INTEGER)
LANGUAGE plpgsql AS $$
DECLARE
    v_order_id INTEGER;
    v_price    NUMERIC;
    v_stock    INTEGER;
BEGIN
    SELECT price, stock INTO v_price, v_stock FROM products WHERE product_id = p_product_id FOR UPDATE;
    IF NOT FOUND THEN
        RAISE EXCEPTION 'El producto % no existe', p_product_id;
    END IF;
    IF v_stock < p_quantity THEN
        RAISE EXCEPTION 'Stock insuficiente: hay %, se pidieron %', v_stock, p_quantity;
    END IF;

    INSERT INTO orders (customer_id, order_date, status) VALUES (p_customer_id, CURRENT_DATE, 'PAID')
    RETURNING order_id INTO v_order_id;
    INSERT INTO order_items (order_id, product_id, quantity, unit_price) VALUES (v_order_id, p_product_id, p_quantity, v_price);
    UPDATE products SET stock = stock - p_quantity WHERE product_id = p_product_id;

    RAISE NOTICE 'Pedido % creado', v_order_id;
END $$;

-- Uso correcto
CALL place_order(6, 1, 2);
SELECT name, stock FROM products WHERE product_id = 1;

-- Uso con error: se piden 100 tazas y solo hay 15. Nada se guarda.
DO $$
BEGIN
    CALL place_order(6, 7, 100);
EXCEPTION WHEN raise_exception THEN
    RAISE NOTICE 'Rechazado: %', SQLERRM;
END $$;
