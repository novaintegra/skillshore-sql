# Lección 14: funciones y procedimientos almacenados

Creas una función y un procedimiento `place_order` que valida el stock, registra el pedido y descuenta el inventario en una sola transacción.

```bash
sqlcmd -S localhost -U sa -C -i 14-stored-procedures/lesson.sql
```

## Para practicar

1. Escribe una función que devuelva el stock total de una categoría.
2. Agrega al procedimiento una validación: el cliente debe existir.
