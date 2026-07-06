# Semana 10 — CROSS JOIN y SELF JOIN
## Dominio: Granja Avícola

## Entidad jerárquica: `breeds` (catálogo de razas)

Tabla nueva con auto-referencia (`parent_breed_id`), pensada como el catálogo interno de razas de la granja, organizado en 3 niveles:

```
Nivel 0 (raíz)        Ponedoras, Engorde, Reproductoras, Doble Propósito, Ornamentales   (5)
Nivel 1 (línea)        Hy-Line, Lohmann, Isa, Ross, Cobb, ...                            (15)
Nivel 2 (variante)     Hy-Line Brown, Hy-Line White, Hy-Line Silver, Hy-Line Classic...  (60)
```

Total: **80 filas**, 3 niveles de jerarquía, tal como exige el proyecto.

## Archivos

| Archivo | Contenido |
|---|---|
| `schema.sql` | Esquema con la nueva tabla `breeds` autorreferenciada |
| `seed.sql` | Datos previos (coops, flocks, production, sales) + 80 filas de `breeds` |
| `starter/proyecto.sql` | Las 4 consultas de SELF JOIN |

## Cómo ejecutar

```bash
sqlite3 granja.db
.read schema.sql
.read seed.sql
.read starter/proyecto.sql
.quit
```

## Las 4 consultas

1. **SELF JOIN básico (INNER JOIN)** — 75 filas (80 - 5 raíces excluidas automáticamente)
2. **LEFT JOIN + COALESCE** — 80 filas, las 5 raíces muestran `'Categoría raíz (sin padre)'`
3. **Contar hijos por padre (HAVING)** — 20 categorías con hijos: 5 raíces (3 hijos cada una) + 15 líneas genéticas (4 hijos cada una)
4. **Tres niveles (nieto → padre → abuelo)** — encadena `breeds` consigo misma dos veces para reconstruir la jerarquía completa