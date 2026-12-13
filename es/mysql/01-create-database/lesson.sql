-- Lección 1: crear una base de datos (MySQL 8)
-- Ejecutar:  mysql -u root -p < lesson.sql

DROP DATABASE IF EXISTS skillshore_shop;
-- utf8mb4 guarda tildes, ñ y emojis correctamente.
CREATE DATABASE skillshore_shop CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
USE skillshore_shop;

SELECT DATABASE() AS base_actual, VERSION() AS version;
