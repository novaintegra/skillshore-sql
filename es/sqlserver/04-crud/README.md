# Lección 4: CRUD

Cargas los datos de la tienda y practicas `INSERT`, `SELECT`, `UPDATE` y `DELETE`, con `OUTPUT` y reglas que protegen los datos.

**Ejecútala una sola vez:** los datos se cargan aquí y las lecciones siguientes los usan.

```bash
sqlcmd -S localhost -U sa -C -i 04-crud/lesson.sql
```

## Para practicar

1. Sube 10 % el precio de todos los productos de la categoría Bakery.
2. Intenta borrar al cliente 1. ¿Por qué falla?
