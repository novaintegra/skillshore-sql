-- Lección 1: crear la "base de datos" (en Oracle: un usuario = un esquema)
-- Ejecutar como administrador, dentro de la PDB (Oracle Free / XE):
--   sqlplus system/<password>@localhost/FREEPDB1 @lesson.sql
SET DEFINE OFF
SET SERVEROUTPUT ON

-- Repetible: borra el usuario si ya existe
BEGIN
    EXECUTE IMMEDIATE 'DROP USER skillshore_shop CASCADE';
EXCEPTION WHEN OTHERS THEN
    IF SQLCODE != -1918 THEN RAISE; END IF;    -- ORA-01918: el usuario no existe
END;
/

-- Contraseña solo para practicar. No uses esta en un servidor real.
CREATE USER skillshore_shop IDENTIFIED BY skillshore QUOTA UNLIMITED ON USERS;
GRANT CREATE SESSION, CREATE TABLE, CREATE VIEW, CREATE MATERIALIZED VIEW,
      CREATE PROCEDURE, CREATE SEQUENCE TO skillshore_shop;
-- Para ver los planes de ejecución (lección 5):
GRANT SELECT_CATALOG_ROLE TO skillshore_shop;

SELECT username, created FROM dba_users WHERE username = 'SKILLSHORE_SHOP';
