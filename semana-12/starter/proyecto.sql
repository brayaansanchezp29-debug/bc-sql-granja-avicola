-- ============================================
-- PROYECTO SEMANAL: CTEs y CASE WHEN
-- Semana 12 — Dominio: Granja Avícola
-- ============================================

PRAGMA foreign_keys = ON;


-- ============================================
-- CONSULTA 1 — CTE simple + clasificación CASE WHEN
-- ============================================
-- El CTE preselecciona las columnas relevantes de ventas.
-- La consulta principal clasifica cada venta en 3 rangos de
-- valor según su monto total (2 WHEN + ELSE).
WITH ventas_base AS (
    SELECT
        sale_id,
        buyer,
        product_type,
        total_amount
    FROM sales
)
SELECT
    sale_id,
    buyer,
    product_type,
    total_amount,
    CASE
        WHEN total_amount >= 700 THEN 'Venta alta'
        WHEN total_amount >= 300 THEN 'Venta media'
        ELSE 'Venta baja'
    END AS categoria_venta
FROM ventas_base
ORDER BY total_amount DESC;


-- ============================================
-- CONSULTA 2 — Dos CTEs encadenados
-- ============================================
-- Primer CTE (metricas_por_lote): calcula ventas totales e
-- ingresos generados por cada lote (LEFT JOIN para no perder
-- lotes sin ventas).
-- Segundo CTE (lotes_destacados): filtra, sobre esas métricas
-- ya calculadas, solo los lotes con ingresos superiores a $2000.
-- Consulta final: muestra los lotes que pasaron el filtro.
WITH metricas_por_lote AS (
    SELECT
        f.flock_id,
        f.breed,
        COUNT(s.sale_id)                 AS total_ventas,
        COALESCE(SUM(s.total_amount), 0) AS ingresos
    FROM   flocks AS f
    LEFT JOIN sales AS s ON s.flock_id = f.flock_id
    GROUP BY f.flock_id, f.breed
),
lotes_destacados AS (
    SELECT flock_id, breed, total_ventas, ingresos
    FROM   metricas_por_lote
    WHERE  ingresos > 2000
)
SELECT
    flock_id,
    breed,
    total_ventas,
    ingresos
FROM   lotes_destacados
ORDER BY ingresos DESC;


-- ============================================
-- CONSULTA 3 — CTE con CASE WHEN y agregación condicional
-- ============================================
-- El CTE combina sales + flocks + coops para saber en qué
-- galpón se originó cada venta. La consulta principal usa
-- COUNT(CASE WHEN ...) para contar, por galpón, cuántas ventas
-- hubo de cada tipo de producto (agregación condicional).
WITH ventas_por_galpon AS (
    SELECT
        c.coop_id,
        c.name        AS galpon,
        s.product_type,
        s.total_amount
    FROM   sales  AS s
    JOIN   flocks AS f ON f.flock_id = s.flock_id
    JOIN   coops  AS c ON c.coop_id  = f.coop_id
)
SELECT
    galpon,
    COUNT(CASE WHEN product_type = 'huevos'           THEN 1 END) AS ventas_huevos,
    COUNT(CASE WHEN product_type = 'pollo_en_pie'     THEN 1 END) AS ventas_pollo,
    COUNT(CASE WHEN product_type = 'gallina_descarte' THEN 1 END) AS ventas_descarte,
    COUNT(*)                                                      AS total_ventas
FROM   ventas_por_galpon
GROUP BY galpon
ORDER BY total_ventas DESC;