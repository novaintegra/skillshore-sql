-- Ejecuta todas las lecciones en orden. Uso (desde esta carpeta):
--   sqlplus /nolog @run-all.sql system <password> FREEPDB1
WHENEVER SQLERROR EXIT SQL.SQLCODE
CONNECT &1/&2@localhost/&3
@01-create-database/lesson.sql
CONNECT skillshore_shop/skillshore@localhost/&3
@02-tables/lesson.sql
@03-relationships/lesson.sql
@04-crud/lesson.sql
@05-indexes/lesson.sql
@06-queries/lesson.sql
@07-operators/lesson.sql
@08-joins/lesson.sql
@09-grouping/lesson.sql
@10-having/lesson.sql
@11-cube/lesson.sql
@12-cte/lesson.sql
@13-views/lesson.sql
@14-stored-procedures/lesson.sql
@15-window-functions/lesson.sql
EXIT
