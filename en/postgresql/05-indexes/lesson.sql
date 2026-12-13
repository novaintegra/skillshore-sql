-- Lesson 5: indexes
\c skillshore_shop

-- An index is like a book's index: it finds rows without reading the whole table.
-- Primary keys and UNIQUE columns already have an index. See them with:
SELECT indexname, indexdef FROM pg_indexes WHERE tablename IN ('customers', 'orders');

-- Foreign keys are NOT indexed automatically. Index them because joins use them.
CREATE INDEX idx_orders_customer ON orders (customer_id);
CREATE INDEX idx_items_product   ON order_items (product_id);
CREATE INDEX idx_orders_date     ON orders (order_date);

-- Demo with a big table (200,000 generated rows)
CREATE TABLE demo_events AS
SELECT g AS event_id, (g % 5000) AS user_id, now() - (g || ' minutes')::interval AS created_at
FROM generate_series(1, 200000) AS g;
ANALYZE demo_events;

-- Without an index: the engine reads the whole table (Seq Scan).
EXPLAIN ANALYZE SELECT * FROM demo_events WHERE user_id = 1234;

CREATE INDEX idx_demo_user ON demo_events (user_id);
ANALYZE demo_events;

-- With an index: it goes straight to the rows (Index Scan or Bitmap Index Scan).
EXPLAIN ANALYZE SELECT * FROM demo_events WHERE user_id = 1234;

-- Clean up: the demo table is not used again.
DROP TABLE demo_events;

-- An index speeds up reads but slows writes and uses space: do not index everything.
