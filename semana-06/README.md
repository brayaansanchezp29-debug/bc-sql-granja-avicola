# Semana 06 — Funciones de Agregación
## Dominio: Granja Avícola

Entidades: `coops` (galpones), `flocks` (lotes), `production` (producción diaria), `sales` (ventas).

## Archivos

| Archivo | Contenido |
|---|---|
| `schema.sql` | DDL de las 4 tablas (equivalente al esquema de la semana 02) |
| `seed.sql` | Datos semilla: 5 coops, 8 flocks, 25 production, 32 sales (31 tras un DELETE de ejemplo) + UPDATE/DELETE de la semana 03 |
| `starter/proyecto.sql` | Los 4 reportes de agregación pedidos esta semana |

## Cómo ejecutar

```bash
sqlite3 granja.db < schema.sql
sqlite3 granja.db < seed.sql
sqlite3 granja.db < starter/proyecto.sql
```

## Reportes (tabla principal: `sales`)

1. **Totales globales** — COUNT + SUM + AVG de `total_amount`
2. **Extremos** — MIN/MAX de `total_amount`
3. **Subtotales por categoría** — GROUP BY `product_type`
4. **Filtro de grupos** — HAVING `COUNT(*) >= 5` (excluye `gallina_descarte`, que solo tiene 3 ventas y aún no es representativo)

## Resultados obtenidos

- Total ventas: 31 — Ingresos totales: $16,396.26 — Ticket promedio: $528.91
- Venta mínima: $78.98 — Venta máxima: $1,200.00
- Por categoría: huevos (18 ventas, $8,732.33), pollo en pie (10 ventas, $7,358.93), gallina de descarte (3 ventas, $305.00)