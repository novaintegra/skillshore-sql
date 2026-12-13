-- Lesson 14: functions and stored procedures
USE skillshore_shop;

DROP FUNCTION IF EXISTS customer_total;
DROP PROCEDURE IF EXISTS place_order;
DROP PROCEDURE IF EXISTS try_place_order;

DELIMITER //

-- Function: takes parameters and returns a value
CREATE FUNCTION customer_total(p_customer_id INT) RETURNS DECIMAL(12,2)
READS SQL DATA
BEGIN
    DECLARE v_total DECIMAL(12,2);
    SELECT COALESCE(SUM(i.quantity * i.unit_price), 0) INTO v_total
    FROM orders o JOIN order_items i ON i.order_id = o.order_id
    WHERE o.customer_id = p_customer_id AND o.status = 'PAID';
    RETURN v_total;
END //

-- Procedure: several actions in one transaction. If anything fails, ROLLBACK.
CREATE PROCEDURE place_order(IN p_customer_id INT, IN p_product_id INT, IN p_quantity INT)
BEGIN
    DECLARE v_price DECIMAL(10,2);
    DECLARE v_stock INT;
    DECLARE v_order_id INT;
    DECLARE EXIT HANDLER FOR SQLEXCEPTION
    BEGIN
        ROLLBACK;
        RESIGNAL;
    END;

    START TRANSACTION;
    SELECT price, stock INTO v_price, v_stock FROM products WHERE product_id = p_product_id FOR UPDATE;
    IF v_price IS NULL THEN
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Product does not exist';
    END IF;
    IF v_stock < p_quantity THEN
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Not enough stock';
    END IF;

    INSERT INTO orders (customer_id, order_date, status) VALUES (p_customer_id, CURRENT_DATE, 'PAID');
    SET v_order_id = LAST_INSERT_ID();
    INSERT INTO order_items (order_id, product_id, quantity, unit_price) VALUES (v_order_id, p_product_id, p_quantity, v_price);
    UPDATE products SET stock = stock - p_quantity WHERE product_id = p_product_id;
    COMMIT;
    SELECT v_order_id AS order_created;
END //

-- Wrapper to show the error without stopping the script
CREATE PROCEDURE try_place_order(IN p_customer_id INT, IN p_product_id INT, IN p_quantity INT)
BEGIN
    DECLARE v_msg TEXT;
    DECLARE EXIT HANDLER FOR SQLEXCEPTION
    BEGIN
        GET DIAGNOSTICS CONDITION 1 v_msg = MESSAGE_TEXT;
        SELECT CONCAT('Rejected: ', v_msg) AS message;
    END;
    CALL place_order(p_customer_id, p_product_id, p_quantity);
END //

DELIMITER ;

SELECT name, customer_total(customer_id) AS total FROM customers ORDER BY total DESC;

CALL place_order(6, 1, 2);
SELECT name, stock FROM products WHERE product_id = 1;

-- Failing call: 100 mugs requested but only 15 in stock. Nothing is saved.
CALL try_place_order(6, 7, 100);
