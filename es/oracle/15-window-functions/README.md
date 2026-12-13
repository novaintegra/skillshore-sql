# Lección 15: funciones de ventana

Numeras y clasificas filas con `ROW_NUMBER`, `RANK` y `DENSE_RANK`, reinicias el cálculo con `PARTITION BY`, calculas totales acumulados y comparas con la fila anterior con `LAG` y `LEAD`.

```bash
sqlplus skillshore_shop/skillshore@localhost/FREEPDB1 @15-window-functions/lesson.sql
```

Es el siguiente paso después de las CTE (lección 12) y de las agrupaciones (lección 9): `GROUP BY` resume filas; una función de ventana calcula sin resumirlas.

## Para practicar

1. Muestra el segundo pedido de cada cliente en vez del primero.
2. Calcula la diferencia entre el total de cada pedido y el del pedido anterior del mismo cliente.
3. Cambia `NTILE(4)` por `NTILE(2)` y explica qué grupos obtienes.
