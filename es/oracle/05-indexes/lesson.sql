-- Lección 5: índices
SET DEFINE OFF
SET SERVEROUTPUT ON
SET LINESIZE 200
SET PAGESIZE 100

-- Las llaves primarias y UNIQUE ya tienen índice. Las llaves foráneas NO: indexa las que uses en joins.
SELECT index_name, table_name FROM user_indexes WHERE table_name IN ('CUSTOMERS', 'ORDERS') ORDER BY table_name;

CREATE INDEX idx_orders_customer ON orders (customer_id);
CREATE INDEX idx_items_product   ON order_items (product_id);
CREATE INDEX idx_orders_date     ON orders (order_date);

-- Demostración con 200 000 filas generadas
CREATE TABLE demo_events (event_id NUMBER, user_id NUMBER, created_at DATE);
INSERT INTO demo_events
SELECT LEVEL, TRUNC(DBMS_RANDOM.VALUE(0, 5000)), SYSDATE - LEVEL / 1440
FROM dual CONNECT BY LEVEL <= 200000;
COMMIT;
EXEC DBMS_STATS.GATHER_TABLE_STATS(USER, 'DEMO_EVENTS');

-- Sin índice: busca en toda la tabla (TABLE ACCESS FULL)
EXPLAIN PLAN FOR SELECT * FROM demo_events WHERE user_id = 1234;
SELECT * FROM TABLE(DBMS_XPLAN.DISPLAY);

CREATE INDEX idx_demo_user ON demo_events (user_id);
EXEC DBMS_STATS.GATHER_TABLE_STATS(USER, 'DEMO_EVENTS');

-- Con índice: INDEX RANGE SCAN
EXPLAIN PLAN FOR SELECT * FROM demo_events WHERE user_id = 1234;
SELECT * FROM TABLE(DBMS_XPLAN.DISPLAY);

DROP TABLE demo_events PURGE;
