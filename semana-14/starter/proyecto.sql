-- ============================================
-- PROYECTO SEMANAL: Ranking con Window Functions
-- Semana 14 — Dominio: Granja Avícola (PostgreSQL 16)
-- ============================================


-- ============================================
-- TODO 1 (resuelto) — Eliminar duplicados con ROW_NUMBER()
-- ============================================
-- Escenario real: algunas ventas quedaron capturadas DOS VECES en el
-- sistema con el mismo invoice_number (error de digitación del
-- vendedor). ROW_NUMBER() particiona por invoice_number y numera las
-- filas duplicadas; nos quedamos solo con la primera (rn = 1).
WITH ventas_numeradas AS (
    SELECT
        sale_id,
        invoice_number,
        buyer,
        total_amount,
        ROW_NUMBER() OVER (
            PARTITION BY invoice_number
            ORDER BY sale_id
        ) AS rn
    FROM sales
)
SELECT
    sale_id,
    invoice_number,
    buyer,
    total_amount
FROM   ventas_numeradas
WHERE  rn = 1
ORDER BY sale_id;

-- Verificación: cuántas filas se descartaron por ser duplicadas
-- (deberían ser 15, según el diseño de los datos semilla)
SELECT COUNT(*) AS filas_duplicadas_descartadas
FROM (
    SELECT
        ROW_NUMBER() OVER (PARTITION BY invoice_number ORDER BY sale_id) AS rn
    FROM sales
) AS t
WHERE rn > 1;


-- ============================================
-- TODO 2 (resuelto) — RANK y DENSE_RANK por categoría
-- ============================================
-- Clasifica cada venta por monto (total_amount) dentro de su propio
-- tipo de producto (product_type). Se muestran ambas funciones para
-- comparar cómo manejan los empates:
--   RANK()       -> dejar "huecos" en la numeración tras un empate
--   DENSE_RANK() -> numeración consecutiva sin huecos
SELECT
    sale_id,
    buyer,
    product_type,
    total_amount,
    RANK()       OVER (PARTITION BY product_type ORDER BY total_amount DESC) AS posicion_rank,
    DENSE_RANK() OVER (PARTITION BY product_type ORDER BY total_amount DESC) AS posicion_dense_rank
FROM   sales
ORDER BY product_type, total_amount DESC;


-- ============================================
-- TODO 3 (resuelto) — Top-2 por categoría con CTE
-- ============================================
-- Primero calculamos el DENSE_RANK de cada venta dentro de su
-- categoría (CTE), y luego filtramos en la consulta exterior
-- solo las que ocupan el 1er o 2do lugar en monto.
WITH ranking_por_categoria AS (
    SELECT
        sale_id,
        buyer,
        product_type,
        total_amount,
        DENSE_RANK() OVER (
            PARTITION BY product_type
            ORDER BY total_amount DESC
        ) AS dense_rnk
    FROM sales
)
SELECT
    sale_id,
    buyer,
    product_type,
    total_amount,
    dense_rnk
FROM   ranking_por_categoria
WHERE  dense_rnk <= 2
ORDER BY product_type, dense_rnk;