-- Lección 1: crear una base de datos (SQL Server)
-- Ejecutar:  sqlcmd -S localhost -U sa -C -i lesson.sql
-- GO separa lotes: es un comando de sqlcmd y SSMS, no de T-SQL.

USE master;
GO
IF DB_ID('skillshore_shop') IS NOT NULL
BEGIN
    ALTER DATABASE skillshore_shop SET SINGLE_USER WITH ROLLBACK IMMEDIATE;
    DROP DATABASE skillshore_shop;
END
GO
CREATE DATABASE skillshore_shop;
GO
USE skillshore_shop;
GO
SELECT DB_NAME() AS base_actual, @@VERSION AS version;
GO
