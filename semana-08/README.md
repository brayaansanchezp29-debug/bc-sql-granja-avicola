# Semana 08 — Proyecto Integrador: Etapa 0
## Dominio: Granja Avícola

Capstone que consolida las semanas 01–07: DDL, DML, SELECT, operadores,
agregación y manejo de NULL/constraints, todo en un solo esquema.

## Archivos

| Archivo | Contenido |
|---|---|
| `schema.sql` | Esquema completo: 4 tablas relacionadas (coops → flocks → production / sales) |
| `seed.sql` | Datos: coops=10, flocks=12, production=30, sales=39 (tabla principal) |
| `starter/proyecto.sql` | Los 5 reportes obligatorios del proyecto integrador |

## Cómo ejecutar

```bash
sqlite3 granja.db
.read schema.sql
.read seed.sql
.read starter/proyecto.sql
.quit
```

## Cumplimiento de requisitos mínimos

| Tabla | Mínimo exigido | Filas reales |
|---|---|---|
| `sales` (principal) | 30 | **39** |
| `coops` (secundaria) | 10 | **10** |
| `flocks` (secundaria) | 10 | **12** |
| `production` (secundaria) | 10 | **30** |

## Esquema (DDL)

- 4 tablas con relaciones 1:N vía FK: `coops → flocks → production`, `flocks → sales`
- Cada tabla con PK (`AUTOINCREMENT`)
- `UNIQUE`: `coops.name`
- `CHECK`: `capacity > 0`, `quantity > 0`, `product_type IN (...)`, etc.
- `DEFAULT`: `flocks.current_count`, `flocks.status`
- `PRAGMA foreign_keys = ON` al inicio de cada script

## Los 5 reportes

1. **Totales globales** — 39 ventas, $18,834.66 en ingresos, $482.94 promedio
2. **Por categoría** (GROUP BY + ORDER BY) — huevos, pollo en pie y gallina de descarte ordenados por ingresos
3. **Umbral por galpón** (GROUP BY + HAVING) — galpones con más de 3 ventas generadas por sus lotes
4. **Manejo de NULL** (COALESCE + IS NULL) — 11 de 39 ventas sin correo de comprador registrado
5. **Búsqueda combinada** (WHERE + BETWEEN + LIKE) — ventas de huevos entre 50-120 unidades a compradores tipo "Mercado"