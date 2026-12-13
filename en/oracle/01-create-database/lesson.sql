-- Lesson 1: create the "database" (in Oracle: a user = a schema)
-- Run as an administrator, inside the PDB (Oracle Free / XE):
--   sqlplus system/<password>@localhost/FREEPDB1 @lesson.sql
SET DEFINE OFF
SET SERVEROUTPUT ON

-- Repeatable: drops the user if it already exists
BEGIN
    EXECUTE IMMEDIATE 'DROP USER skillshore_shop CASCADE';
EXCEPTION WHEN OTHERS THEN
    IF SQLCODE != -1918 THEN RAISE; END IF;    -- ORA-01918: user does not exist
END;
/

-- Practice password only. Do not use it on a real server.
CREATE USER skillshore_shop IDENTIFIED BY skillshore QUOTA UNLIMITED ON USERS;
GRANT CREATE SESSION, CREATE TABLE, CREATE VIEW, CREATE MATERIALIZED VIEW,
      CREATE PROCEDURE, CREATE SEQUENCE TO skillshore_shop;
-- To see execution plans (lesson 5):
GRANT SELECT_CATALOG_ROLE TO skillshore_shop;

SELECT username, created FROM dba_users WHERE username = 'SKILLSHORE_SHOP';
