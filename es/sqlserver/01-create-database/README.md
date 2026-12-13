# Lección 1: crear la base de datos

Creas `skillshore_shop`, la base de datos de una cafetería online que usamos en todas las lecciones.

**Motor:** SQL Server. Cada lección es un archivo `.sql` que se ejecuta en orden.

```bash
sqlcmd -S localhost -U sa -C -i 01-create-database/lesson.sql
```

## Para practicar

1. Cambia el nombre de la base por otro y vuelve a ejecutar.
2. Consulta `SELECT name FROM sys.databases;` para ver todas las bases.
