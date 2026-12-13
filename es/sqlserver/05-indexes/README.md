# Lección 5: índices

Creas índices, ves el plan de ejecución con `SET STATISTICS IO` y comparas una consulta con y sin índice sobre 200 000 filas.

```bash
sqlcmd -S localhost -U sa -C -i 05-indexes/lesson.sql
```

## Para practicar

1. Compara los tiempos `Execution Time` antes y después del índice.
2. Crea un índice sobre `products (name)` y busca un producto por nombre.
