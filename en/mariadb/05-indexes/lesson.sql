-- Lesson 5: indexes
USE skillshore_shop;

-- Primary, foreign and UNIQUE keys already have an index in MariaDB (InnoDB).
SHOW INDEX FROM orders;

-- Extra indexes for columns you filter or sort on
CREATE INDEX idx_orders_date ON orders (order_date);
CREATE INDEX idx_products_name ON products (name);

-- Demo with a big table (200,000 rows built with a recursive CTE)
CREATE TABLE demo_events (event_id INT PRIMARY KEY, user_id INT NOT NULL, created_at DATETIME NOT NULL);
SET SESSION max_recursive_iterations = 250000;   -- in MySQL 8 this variable is called cte_max_recursion_depth
INSERT INTO demo_events
WITH RECURSIVE seq (n) AS (SELECT 1 UNION ALL SELECT n + 1 FROM seq WHERE n < 200000)
SELECT n, n % 5000, NOW() - INTERVAL n MINUTE FROM seq;
ANALYZE TABLE demo_events;

-- Without an index: type = ALL means a full table scan.
EXPLAIN SELECT * FROM demo_events WHERE user_id = 1234;

CREATE INDEX idx_demo_user ON demo_events (user_id);

-- With an index: type = ref and few rows read.
EXPLAIN SELECT * FROM demo_events WHERE user_id = 1234;

DROP TABLE demo_events;
-- An index speeds up reads but slows writes and uses space.
