-- Lesson 14: functions and stored procedures
USE skillshore_shop;
GO

-- Scalar function
CREATE OR ALTER FUNCTION dbo.customer_total (@customer_id INT)
RETURNS DECIMAL(12,2)
AS
BEGIN
    RETURN (SELECT COALESCE(SUM(i.quantity * i.unit_price), 0)
            FROM orders o JOIN order_items i ON i.order_id = o.order_id
            WHERE o.customer_id = @customer_id AND o.status = 'PAID');
END;
GO

SELECT name, dbo.customer_total(customer_id) AS total FROM customers ORDER BY total DESC;
GO

-- Procedure: several actions in one transaction. If anything fails, ROLLBACK and THROW.
CREATE OR ALTER PROCEDURE dbo.place_order
    @customer_id INT, @product_id INT, @quantity INT
AS
BEGIN
    SET NOCOUNT ON;
    BEGIN TRY
        BEGIN TRANSACTION;
        DECLARE @price DECIMAL(10,2), @stock INT, @order_id INT;

        SELECT @price = price, @stock = stock FROM products WITH (UPDLOCK) WHERE product_id = @product_id;
        IF @price IS NULL THROW 50001, N'Product does not exist', 1;
        IF @stock < @quantity
            THROW 50002, N'Not enough stock', 1;

        INSERT INTO orders (customer_id, order_date, status) VALUES (@customer_id, CAST(GETDATE() AS DATE), 'PAID');
        SET @order_id = SCOPE_IDENTITY();
        INSERT INTO order_items (order_id, product_id, quantity, unit_price) VALUES (@order_id, @product_id, @quantity, @price);
        UPDATE products SET stock = stock - @quantity WHERE product_id = @product_id;

        COMMIT TRANSACTION;
        SELECT @order_id AS order_created;
    END TRY
    BEGIN CATCH
        IF @@TRANCOUNT > 0 ROLLBACK TRANSACTION;
        THROW;
    END CATCH
END;
GO

-- Successful call
EXEC dbo.place_order @customer_id = 6, @product_id = 1, @quantity = 2;
SELECT name, stock FROM products WHERE product_id = 1;
GO

-- Failing call: 100 mugs requested but only 15 in stock. Nothing is saved.
BEGIN TRY
    EXEC dbo.place_order @customer_id = 6, @product_id = 7, @quantity = 100;
END TRY
BEGIN CATCH
    PRINT N'Rejected: ' + ERROR_MESSAGE();
END CATCH;
GO
