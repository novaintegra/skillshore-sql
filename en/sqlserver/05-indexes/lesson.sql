-- Lesson 5: indexes
USE skillshore_shop;
GO

-- Primary and UNIQUE keys already have an index. Foreign keys do NOT: index the ones you use in joins.
SELECT i.name AS index_name, OBJECT_NAME(i.object_id) AS table_name
FROM sys.indexes i WHERE OBJECT_NAME(i.object_id) IN ('customers', 'orders') AND i.name IS NOT NULL;

CREATE INDEX idx_orders_customer ON orders (customer_id);
CREATE INDEX idx_items_product   ON order_items (product_id);
CREATE INDEX idx_orders_date     ON orders (order_date);
GO

-- Demo with 200,000 generated rows
SELECT TOP (200000)
       ROW_NUMBER() OVER (ORDER BY (SELECT NULL)) AS event_id,
       ABS(CHECKSUM(NEWID())) % 5000 AS user_id,
       DATEADD(MINUTE, -ROW_NUMBER() OVER (ORDER BY (SELECT NULL)), SYSDATETIME()) AS created_at
INTO demo_events
FROM sys.all_objects a CROSS JOIN sys.all_objects b;
GO

-- STATISTICS IO shows how many pages the query reads. In SSMS you can also see the plan (Ctrl+M).
SET STATISTICS IO ON;
SELECT * FROM demo_events WHERE user_id = 1234;     -- without an index: reads the whole table (table scan)
GO
CREATE INDEX idx_demo_user ON demo_events (user_id);
GO
SELECT * FROM demo_events WHERE user_id = 1234;     -- with an index: direct lookup (index seek)
SET STATISTICS IO OFF;
GO

DROP TABLE demo_events;
GO
