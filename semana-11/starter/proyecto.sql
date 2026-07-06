-- ============================================
-- PROYECTO SEMANAL: Subqueries
-- Semana 11 — Dominio: Granja Avícola
-- ============================================

PRAGMA foreign_keys = ON;


-- ============================================
-- CONSULTA 1 — Subquery escalar en WHERE
-- ============================================
-- La subquery calcula el promedio general de todas las ventas (AVG).
-- La consulta externa filtra solo las ventas que superan ese promedio,
-- es decir, las "ventas por encima del promedio del negocio".
SELECT
    sale_id,
    buyer,
    product_type,
    total_amount
FROM   sales
WHERE  total_amount > (SELECT AVG(total_amount) FROM sales)
ORDER BY total_amount DESC;


-- ============================================
-- CONSULTA 2 — Subquery escalar en SELECT
-- ============================================
-- La subquery calcula el ingreso promedio general una sola vez,
-- y se agrega como columna a CADA fila para poder comparar
-- visualmente cada venta contra el promedio del negocio.
SELECT
    sale_id,
    buyer,
    total_amount,
    (SELECT ROUND(AVG(total_amount), 2) FROM sales) AS promedio_general,
    ROUND(total_amount - (SELECT AVG(total_amount) FROM sales), 2) AS diferencia_vs_promedio
FROM   sales
ORDER BY diferencia_vs_promedio DESC;


-- ============================================
-- CONSULTA 3 — NOT EXISTS
-- ============================================
-- Detecta lotes (flocks) que NO tienen ninguna venta relacionada.
-- La subquery correlacionada busca, para cada lote, si existe al
-- menos una fila en sales con ese flock_id; NOT EXISTS invierte
-- esa condición. Es la alternativa segura a NOT IN cuando puede
-- haber NULLs involucrados.
SELECT
    flock_id,
    breed,
    arrival_date,
    status
FROM   flocks AS f
WHERE  NOT EXISTS (
    SELECT 1
    FROM   sales AS s
    WHERE  s.flock_id = f.flock_id
);


-- ============================================
-- CONSULTA 4 — Tabla derivada en FROM
-- ============================================
-- La subquery agrupa las ventas por lote y calcula el total de
-- ventas y los ingresos generados por cada uno (incluyendo lotes
-- en 0 gracias al LEFT JOIN). La consulta externa filtra, sobre
-- ese resultado ya calculado, solo los lotes con ingresos por
-- encima de $2000.
SELECT
    resumen.flock_id,
    resumen.breed,
    resumen.total_ventas,
    resumen.ingresos
FROM (
    SELECT
        f.flock_id,
        f.breed,
        COUNT(s.sale_id)                  AS total_ventas,
        COALESCE(SUM(s.total_amount), 0)  AS ingresos
    FROM   flocks AS f
    LEFT JOIN sales AS s ON s.flock_id = f.flock_id
    GROUP BY f.flock_id, f.breed
) AS resumen
WHERE  resumen.ingresos > 2000
ORDER BY resumen.ingresos DESC;