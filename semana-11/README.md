# Semana 11 — Subqueries
## Dominio: Granja Avícola

Se reutiliza el esquema y datos de la semana 10 (ya cumplen los mínimos:
`sales`=85, `coops`=20, `flocks`=25).

## Archivos

| Archivo | Contenido |
|---|---|
| `schema.sql` | Mismo esquema (sin cambios estructurales esta semana) |
| `seed.sql` | Mismos datos de la semana 10 |
| `starter/proyecto.sql` | Las 4 consultas de subqueries |

## Cómo ejecutar

```bash
sqlite3 granja.db
.read schema.sql
.read seed.sql
.read starter/proyecto.sql
.quit
```

## Las 4 consultas

1. **Subquery escalar en WHERE** — ventas por encima del promedio general (42 de 85 ventas)
2. **Subquery escalar en SELECT** — cada venta comparada contra el promedio global ($486.25)
3. **NOT EXISTS** — lotes sin ninguna venta relacionada (detecta los mismos 5 lotes huérfanos: 21-25)
4. **Tabla derivada en FROM** — lotes con ingresos superiores a $2000, calculado sobre una subquery agrupada

## Nota

La consulta 3 (`NOT EXISTS`) da el mismo resultado que el `LEFT JOIN ... WHERE IS NULL` de la semana 9 — es intencional: son dos formas distintas de resolver el mismo problema (detectar huérfanos), y sirve para comparar ambos enfoques.