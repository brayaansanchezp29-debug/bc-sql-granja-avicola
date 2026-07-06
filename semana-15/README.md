# Semana 15 — Análisis Temporal con Window Functions y Vistas
## Dominio: Granja Avícola (PostgreSQL 16)

**Última semana asignada.** 🎉

## Diseño de datos

La tabla principal `sales` tiene **200 filas** distribuidas entre
**diciembre 2024 y mayo 2026 (18 meses)**, muy por encima del mínimo
de 12 meses exigido — necesario para que `LAG`/`LEAD` y `FIRST_VALUE`/
`LAST_VALUE` muestren tendencias reales y no ruido.

## Archivos

| Archivo | Contenido |
|---|---|
| `schema.sql` | Mismo esquema de la semana 14 (sin cambios estructurales) |
| `seed.sql` | coops=20, flocks=25, production=68, **sales=200** en 18 meses |
| `starter/proyecto.sql` | Los 3 TODOs resueltos, incluyendo la vista |

## Cómo ejecutar (Neon)

Pega y ejecuta en el SQL Editor: `schema.sql` → `seed.sql` → `starter/proyecto.sql`

## Los 3 TODOs

1. **LAG() + delta mes a mes** — agrupa ventas por mes y tipo de producto, compara cada mes contra el anterior dentro de su categoría (47 filas: 18 meses × 3 categorías, con huecos donde no hubo ventas ese mes)
2. **FIRST_VALUE() / LAST_VALUE()** — compara cada mes contra el primer y último mes de su categoría (usa `ROWS BETWEEN UNBOUNDED PRECEDING AND UNBOUNDED FOLLOWING`, indispensable para que `LAST_VALUE` funcione bien)
3. **Vista `vista_analisis_mensual_ventas`** — encapsula todo el análisis anterior; se consulta filtrando `product_type = 'huevos' AND delta_vs_mes_anterior > 0`, mostrando **10 meses de crecimiento** en ventas de huevos

## Nota técnica

`LAST_VALUE()` con el frame por defecto (`RANGE BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW`) solo mira hasta la fila actual, por lo que sin especificar el frame completo (`ROWS BETWEEN UNBOUNDED PRECEDING AND UNBOUNDED FOLLOWING`) el resultado sería incorrecto — devolvería el valor de la fila actual en vez del último mes real. Ya validado y corregido en `proyecto.sql`.