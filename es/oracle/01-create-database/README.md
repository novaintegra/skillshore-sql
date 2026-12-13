# Lección 1: crear la base de datos

Creas el usuario (esquema) `skillshore_shop`, la "base de datos" de una cafetería online que usamos en todas las lecciones.

**Motor:** Oracle. Cada lección es un archivo `.sql` que se ejecuta en orden.

```bash
sqlplus system/<password>@localhost/FREEPDB1 @01-create-database/lesson.sql
```

## Para practicar

1. Cambia el nombre de la base por otro y vuelve a ejecutar.
2. Consulta `SELECT username FROM dba_users;` para ver todos los usuarios.
