-- Lección 14: funciones y procedimientos almacenados (PL/SQL)
SET DEFINE OFF
SET SERVEROUTPUT ON
SET LINESIZE 200
SET PAGESIZE 100

-- Función. En sqlplus, el bloque termina con una línea que solo tiene /
CREATE OR REPLACE FUNCTION customer_total (p_customer_id IN NUMBER) RETURN NUMBER IS
    v_total NUMBER;
BEGIN
    SELECT COALESCE(SUM(i.quantity * i.unit_price), 0) INTO v_total
    FROM orders o JOIN order_items i ON i.order_id = o.order_id
    WHERE o.customer_id = p_customer_id AND o.status = 'PAID';
    RETURN v_total;
END;
/

SELECT name, customer_total(customer_id) AS total FROM customers ORDER BY total DESC;

-- Procedimiento: varias acciones en una transacción. Si algo falla, ROLLBACK y se relanza el error.
CREATE OR REPLACE PROCEDURE place_order (
    p_customer_id IN NUMBER, p_product_id IN NUMBER, p_quantity IN NUMBER, p_order_id OUT NUMBER
) IS
    v_price products.price%TYPE;
    v_stock products.stock%TYPE;
BEGIN
    BEGIN
        SELECT price, stock INTO v_price, v_stock FROM products WHERE product_id = p_product_id FOR UPDATE;
    EXCEPTION WHEN NO_DATA_FOUND THEN
        RAISE_APPLICATION_ERROR(-20001, 'El producto no existe');
    END;
    IF v_stock < p_quantity THEN
        RAISE_APPLICATION_ERROR(-20002, 'Stock insuficiente');
    END IF;

    INSERT INTO orders (customer_id, order_date, status) VALUES (p_customer_id, TRUNC(SYSDATE), 'PAID')
    RETURNING order_id INTO p_order_id;
    INSERT INTO order_items (order_id, product_id, quantity, unit_price) VALUES (p_order_id, p_product_id, p_quantity, v_price);
    UPDATE products SET stock = stock - p_quantity WHERE product_id = p_product_id;
    COMMIT;
EXCEPTION WHEN OTHERS THEN
    ROLLBACK;
    RAISE;
END;
/

-- Uso correcto
DECLARE
    v_id NUMBER;
BEGIN
    place_order(6, 1, 2, v_id);
    DBMS_OUTPUT.PUT_LINE('pedido_creado: ' || v_id);
END;
/
SELECT name, stock FROM products WHERE product_id = 1;

-- Error: se piden 100 tazas y solo hay 15. Nada se guarda.
DECLARE
    v_id NUMBER;
BEGIN
    place_order(6, 7, 100, v_id);
EXCEPTION WHEN OTHERS THEN
    DBMS_OUTPUT.PUT_LINE('Rechazado: ' || SQLERRM);
END;
/
