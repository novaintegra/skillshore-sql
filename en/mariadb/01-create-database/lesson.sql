-- Lesson 1: create a database (MariaDB 10.11)
-- Run:  mariadb -u root -p < lesson.sql

DROP DATABASE IF EXISTS skillshore_shop;
-- utf8mb4 stores accents and emojis correctly.
CREATE DATABASE skillshore_shop CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
USE skillshore_shop;

SELECT DATABASE() AS current_db, VERSION() AS version;
