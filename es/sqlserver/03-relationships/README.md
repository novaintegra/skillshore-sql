# Lección 3: relaciones

Conectas las tablas con llaves foráneas: uno a muchos, muchos a muchos (tabla intermedia) y autorrelación.

```bash
sqlcmd -S localhost -U sa -C -i 03-relationships/lesson.sql
```

```text
categories 1 ──< products >──< order_items >── orders >── 1 customers
employees (manager_id → employees)
```

## Para practicar

1. Dibuja el diagrama de las seis tablas en papel antes de seguir.
2. Cambia `ON DELETE CASCADE` por el comportamiento por defecto y piensa qué ocurriría al borrar un pedido.
