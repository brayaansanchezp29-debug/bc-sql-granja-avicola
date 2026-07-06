# Semana 12 — CTEs y CASE WHEN
## Dominio: Granja Avícola

Se reutiliza el esquema y datos de la semana 11 (ya cumplen el mínimo: `sales`=85 ≥ 80).

Esta es la **última semana en SQLite** — desde la semana 13 el bootcamp cambia a PostgreSQL 16 vía Docker.

## Archivos

| Archivo | Contenido |
|---|---|
| `schema.sql` | Mismo esquema (sin cambios estructurales) |
| `seed.sql` | Mismos datos de la semana 11 |
| `starter/proyecto.sql` | Las 3 consultas con CTEs y CASE WHEN |

## Cómo ejecutar

```bash
sqlite3 granja.db
.read schema.sql
.read seed.sql
.read starter/proyecto.sql
.quit
```

## Las 3 consultas

1. **CTE simple + CASE WHEN** — clasifica las 85 ventas en Venta alta / media / baja según su monto
2. **Dos CTEs encadenados** — `metricas_por_lote` calcula ventas e ingresos por lote; `lotes_destacados` filtra sobre esas métricas (9 lotes con ingresos > $2000)
3. **CTE + agregación condicional** — cuenta, por galpón, cuántas ventas hubo de cada tipo de producto usando `COUNT(CASE WHEN ...)`