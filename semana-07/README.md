# Semana 07 — NULL y Constraints
## Dominio: Granja Avícola

## Archivos

| Archivo | Contenido |
|---|---|
| `schema.sql` | Esquema actualizado con constraints explícitos y comentados |
| `seed.sql` | Datos semilla: coops, flocks, production, y 32 sales (31 tras DELETE), con `buyer_email` — 10 filas en NULL |
| `starter/proyecto.sql` | Consultas `IS NULL`, `COALESCE` y verificación de constraints |

## Cómo ejecutar

```bash
sqlite3 granja.db
.read schema.sql
.read seed.sql
.read starter/proyecto.sql
.quit
```

## Requisitos cubiertos

| Requisito | Dónde está |
|---|---|
| NOT NULL | Todas las columnas obligatorias (ej. `sales.buyer`, `sales.quantity`) |
| UNIQUE | `coops.name` |
| CHECK | `coops.capacity > 0`, `sales.quantity > 0`, `sales.product_type IN (...)`, etc. |
| FOREIGN KEY | `flocks.coop_id → coops`, `production.flock_id → flocks`, `sales.flock_id → flocks` |
| Columna opcional (NULL) | `sales.buyer_email` — compradores del mercado local que no dan correo |
| IS NULL | Ventas sin correo de contacto registrado |
| COALESCE | Reemplaza el NULL por `'Sin correo registrado'` en el listado |

## Resultado

- 21 ventas con correo registrado / 10 sin correo
- Constraints probados y funcionando: intentar duplicar `coops.name` o insertar `capacity` negativa lanza error de integridad, como se espera