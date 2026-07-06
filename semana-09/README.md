# Semana 09 — JOINs (INNER JOIN y LEFT JOIN)
## Dominio: Granja Avícola

## Mapeo de tablas

| Rol | Tabla | Filas |
|---|---|---|
| Principal | `sales` | 85 |
| Secundaria | `flocks` | 25 (5 sin ninguna venta, a propósito) |
| Referencia | `coops` | 20 |

## Archivos

| Archivo | Contenido |
|---|---|
| `schema.sql` | Mismo esquema de semanas anteriores (sin cambios estructurales) |
| `seed.sql` | Datos ampliados: coops=20, flocks=25, production=60, sales=85 |
| `starter/proyecto.sql` | Las 5 consultas de JOINs pedidas |

## Cómo ejecutar

```bash
sqlite3 granja.db
.read schema.sql
.read seed.sql
.read starter/proyecto.sql
.quit
```

## Las 5 consultas

1. **INNER JOIN principal** — ventas + lote (`sales` ⨝ `flocks`)
2. **JOIN con tres tablas** — ventas + lote + galpón (`sales` ⨝ `flocks` ⨝ `coops`)
3. **LEFT JOIN completo** — todos los lotes, tengan o no ventas (90 filas resultantes: 85 ventas + 5 lotes sin cruce)
4. **Detectar huérfanos** — lotes 21, 22, 23, 24 y 25: nunca han generado una venta
5. **Reporte agregado** — ventas e ingresos por lote usando `LEFT JOIN + GROUP BY + COUNT + COALESCE`, incluyendo los lotes en 0

## Nota de diseño

Los lotes 21-25 se dejaron **sin ninguna venta** intencionalmente al generar los datos, para que el `LEFT JOIN` y la detección de huérfanos tuvieran un resultado real y no vacío.