-- Lesson 1: create a database (SQL Server)
-- Run:  sqlcmd -S localhost -U sa -C -i lesson.sql
-- GO separates batches: it is a sqlcmd and SSMS command, not T-SQL.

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
SELECT DB_NAME() AS current_db, @@VERSION AS version;
GO
