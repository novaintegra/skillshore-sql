-- Lección 5: índices
USE skillshore_shop;

-- Las llaves primarias, foráneas y UNIQUE ya tienen índice en MariaDB (InnoDB).
SHOW INDEX FROM orders;

-- Índices adicionales para columnas que filtras u ordenas
CREATE INDEX idx_orders_date ON orders (order_date);
CREATE INDEX idx_products_name ON products (name);

-- Demostración con una tabla grande (200 000 filas generadas con una CTE recursiva)
CREATE TABLE demo_events (event_id INT PRIMARY KEY, user_id INT NOT NULL, created_at DATETIME NOT NULL);
SET SESSION max_recursive_iterations = 250000;   -- en MySQL 8 esta variable se llama cte_max_recursion_depth
INSERT INTO demo_events
WITH RECURSIVE seq (n) AS (SELECT 1 UNION ALL SELECT n + 1 FROM seq WHERE n < 200000)
SELECT n, n % 5000, NOW() - INTERVAL n MINUTE FROM seq;
ANALYZE TABLE demo_events;

-- Sin índice: type = ALL significa que lee toda la tabla.
EXPLAIN SELECT * FROM demo_events WHERE user_id = 1234;

CREATE INDEX idx_demo_user ON demo_events (user_id);

-- Con índice: type = ref y pocas filas leídas.
EXPLAIN SELECT * FROM demo_events WHERE user_id = 1234;

DROP TABLE demo_events;
-- Un índice acelera lecturas pero hace más lentas las escrituras y ocupa espacio.
