# 🐔 Bootcamp SQL — Granja Avícola

Proyecto del bootcamp de SQL ([ergrato-dev/bc-sql](https://github.com/ergrato-dev/bc-sql)),
desarrollado sobre el dominio asignado: **Granja Avícola**.

Cada semana del bootcamp vive en su propia rama de Git (`week-06`, `week-07`, ... `week-15`),
y dentro de cada rama, en su propia carpeta (`semana-06/`, `semana-07/`, etc.).

---

## 🐣 El dominio: Granja Avícola

El proyecto simula el sistema de gestión de una granja de aves, con estas entidades principales:

| Tabla | Descripción |
|---|---|
| `coops` | Galpones físicos donde viven las aves |
| `flocks` | Lotes de aves (grupos que ingresan juntos a un galpón) |
| `production` | Registro diario de producción (huevos, mortalidad, consumo de alimento) |
| `sales` | Ventas de huevos, pollo en pie y gallina de descarte |
| `breeds` | Catálogo jerárquico de razas (categoría → línea genética → variante) |

## 🔧 Motor de base de datos

| Semanas | Motor |
|---|---|
| 06 – 12 | SQLite |
| 13 – 15 | PostgreSQL 16 (vía [Neon](https://neon.tech), en la nube) |

> **Nota:** a partir de la semana 13 se usa Neon en lugar de Docker local, porque el
> equipo de desarrollo no cumple los requisitos mínimos de Windows para Docker Desktop.
> Neon ofrece PostgreSQL 16 real y gratuito con un editor SQL en el navegador.

## 📂 Contenido por semana

| Rama | Semana | Tema |
|---|---|---|
| `week-06` | 6 | Funciones de agregación |
| `week-07` | 7 | NULL y Constraints |
| `week-08` | 8 | Proyecto Integrador — Etapa 0 |
| `week-09` | 9 | JOINs (INNER JOIN y LEFT JOIN) |
| `week-10` | 10 | CROSS JOIN y SELF JOIN |
| `week-11` | 11 | Subqueries |
| `week-12` | 12 | CTEs y CASE WHEN |
| `week-13` | 13 | CTEs Recursivas |
| `week-14` | 14 | Window Functions — Ranking |
| `week-15` | 15 | Window Functions — Navegación y Vistas |

## ▶️ Cómo ejecutar cada semana

**Semanas 06-12 (SQLite):**
```bash
sqlite3 granja.db
.read schema.sql
.read seed.sql
.read starter/proyecto.sql
.quit
```

**Semanas 13-15 (PostgreSQL / Neon):**
1. Entra a tu proyecto en [neon.tech](https://neon.tech)
2. Abre la pestaña **SQL Editor**
3. Pega y ejecuta, en orden: `schema.sql` → `seed.sql` → `starter/proyecto.sql`

Cada carpeta semanal incluye su propio `README.md` con el detalle de las consultas,
los resultados esperados y las notas técnicas de esa semana.

---

**Autor:** Brayan Sanchez
**Ficha:** 3228973B