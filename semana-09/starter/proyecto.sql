-- ============================================
-- PROYECTO SEMANAL: JOINs (INNER JOIN y LEFT JOIN)
-- Semana 09 — Dominio: Granja Avícola
-- ============================================
-- Mapeo de tablas para este proyecto:
--   Tabla principal    -> sales     (85 filas)
--   Tabla secundaria    -> flocks    (25 filas, 5 sin ventas a propósito)
--   Tabla de referencia -> coops     (20 filas)

PRAGMA foreign_keys = ON;


-- ============================================
-- CONSULTA 1 — INNER JOIN principal
-- ============================================
-- Une ventas con el lote al que pertenecen. Solo aparecen ventas
-- que sí tienen un lote asociado (todas, porque flock_id es NOT NULL + FK).
SELECT
    v.sale_id,
    v.sale_date,
    v.product_type,
    v.total_amount,
    l.breed        AS raza_lote,
    l.status       AS estado_lote
FROM   sales  AS v
INNER JOIN flocks AS l ON l.flock_id = v.flock_id
ORDER BY v.sale_date;


-- ============================================
-- CONSULTA 2 — JOIN con tres tablas
-- ============================================
-- Encadena ventas -> lote -> galpón, para saber en qué galpón físico
-- se originó cada venta.
SELECT
    v.sale_id,
    v.product_type,
    v.total_amount,
    l.breed        AS raza_lote,
    c.name         AS galpon,
    c.location     AS ubicacion
FROM   sales  AS v
INNER JOIN flocks AS l ON l.flock_id = v.flock_id
INNER JOIN coops  AS c ON c.coop_id  = l.coop_id
ORDER BY c.name, v.sale_date;


-- ============================================
-- CONSULTA 3 — LEFT JOIN: todos los lotes, tengan o no ventas
-- ============================================
-- Muestra TODOS los lotes (tabla padre), incluyendo los que
-- todavía no han generado ninguna venta (columnas de venta en NULL).
SELECT
    l.flock_id,
    l.breed        AS raza_lote,
    l.status       AS estado_lote,
    v.sale_id,
    v.total_amount
FROM   flocks AS l
LEFT JOIN sales AS v ON v.flock_id = l.flock_id
ORDER BY l.flock_id;


-- ============================================
-- CONSULTA 4 — Detectar huérfanos
-- ============================================
-- Lotes que NUNCA han generado una venta (v.sale_id queda NULL
-- porque el LEFT JOIN no encontró ninguna fila coincidente).
SELECT
    l.flock_id,
    l.breed        AS raza_lote,
    l.arrival_date,
    l.status       AS estado_lote
FROM   flocks AS l
LEFT JOIN sales AS v ON v.flock_id = l.flock_id
WHERE  v.sale_id IS NULL;


-- ============================================
-- CONSULTA 5 — Reporte agregado con JOINs
-- ============================================
-- Cantidad de ventas e ingresos generados por cada lote,
-- incluyendo los lotes con 0 ventas (gracias al LEFT JOIN).
SELECT
    l.flock_id,
    l.breed              AS raza_lote,
    COUNT(v.sale_id)     AS total_ventas,
    COALESCE(SUM(v.total_amount), 0) AS ingresos_generados
FROM   flocks AS l
LEFT JOIN sales AS v ON v.flock_id = l.flock_id
GROUP BY l.flock_id, l.breed
ORDER BY ingresos_generados DESC;