-- Lesson 1: create a database
-- Run:  psql -U postgres -f lesson.sql

-- If it exists from a previous practice, drop it to start clean.
DROP DATABASE IF EXISTS skillshore_shop;

-- A database is a container for tables, views and procedures.
CREATE DATABASE skillshore_shop;

-- \c switches the connection to the new database (a psql command, not SQL).
\c skillshore_shop

SELECT current_database() AS current_db, version();
