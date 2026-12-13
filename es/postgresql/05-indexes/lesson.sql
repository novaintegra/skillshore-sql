-- Lección 5: índices
\c skillshore_shop

-- Un índice es como el índice de un libro: encuentra filas sin leer toda la tabla.
-- Las llaves primarias y las columnas UNIQUE ya tienen índice. Lo vemos así:
SELECT indexname, indexdef FROM pg_indexes WHERE tablename IN ('customers', 'orders');

-- Las llaves foráneas NO se indexan solas. Se indexan porque se usan en joins.
CREATE INDEX idx_orders_customer ON orders (customer_id);
CREATE INDEX idx_items_product   ON order_items (product_id);
CREATE INDEX idx_orders_date     ON orders (order_date);

-- Demostración con una tabla grande (200 000 filas generadas)
CREATE TABLE demo_events AS
SELECT g AS event_id, (g % 5000) AS user_id, now() - (g || ' minutes')::interval AS created_at
FROM generate_series(1, 200000) AS g;
ANALYZE demo_events;

-- Sin índice: el motor lee toda la tabla (Seq Scan).
EXPLAIN ANALYZE SELECT * FROM demo_events WHERE user_id = 1234;

CREATE INDEX idx_demo_user ON demo_events (user_id);
ANALYZE demo_events;

-- Con índice: va directo a las filas (Index Scan o Bitmap Index Scan).
EXPLAIN ANALYZE SELECT * FROM demo_events WHERE user_id = 1234;

-- Limpieza: la tabla de demostración no se usa más.
DROP TABLE demo_events;

-- Un índice acelera lecturas pero hace más lentas las escrituras y ocupa espacio: no indexes todo.
