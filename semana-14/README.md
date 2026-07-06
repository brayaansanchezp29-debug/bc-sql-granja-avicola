# Semana 14 — Ranking con Window Functions
## Dominio: Granja Avícola (PostgreSQL 16)

## Diseño de datos para esta semana

La tabla principal `sales` tiene **200 filas**, con dos características
intencionales para que las window functions tengan sentido real:

1. **15 filas duplicadas** — mismo `invoice_number` que otra fila (simula
   un vendedor que capturó la misma venta dos veces por error). Sirve
   para el ejercicio de `ROW_NUMBER()` + deduplicación.
2. **Empates reales en `total_amount`** — se reutilizan montos exactos
   dentro de cada `product_type` (75% de las ventas), para que `RANK()`
   y `DENSE_RANK()` muestren comportamientos distintos.

## Archivos

| Archivo | Contenido |
|---|---|
| `schema.sql` | Esquema con la nueva columna `sales.invoice_number` |
| `seed.sql` | coops=20, flocks=25, production=64, **sales=200** (185 únicas + 15 duplicadas) |
| `starter/proyecto.sql` | Los 3 TODOs resueltos |

## Cómo ejecutar (Neon)

Pega y ejecuta en el SQL Editor: `schema.sql` → `seed.sql` → `starter/proyecto.sql`

## Los 3 TODOs

1. **ROW_NUMBER() — deduplicación** — `PARTITION BY invoice_number ORDER BY sale_id`, nos quedamos con `rn = 1`. Confirmado: descarta exactamente **15 filas** (las duplicadas por diseño)
2. **RANK vs DENSE_RANK por categoría** — ejemplo real: 5 ventas de huevos empatadas en $620.00 → `RANK` salta de 6 a 11 en la siguiente posición distinta, `DENSE_RANK` sigue consecutivo (5, 6...)
3. **Top-2 por categoría (CTE + DENSE_RANK)** — trae las 2 mejores ventas de cada tipo de producto; en `gallina_descarte` el 2do lugar queda empatado entre **7 ventas** de $310.00 (todas con `dense_rnk = 2`)