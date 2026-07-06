-- ============================================
-- PROYECTO SEMANAL: Análisis Temporal con Window Functions y Vistas
-- Semana 15 — Dominio: Granja Avícola (PostgreSQL 16)
-- ============================================
-- Las ventas (sales) están distribuidas en 18 meses (dic 2024 - may 2026),
-- suficiente para que las tendencias mes a mes tengan sentido real.


-- ============================================
-- TODO 1 (resuelto) — LAG() y cálculo de delta mes a mes
-- ============================================
-- Primero agregamos las ventas por mes y tipo de producto (CTE),
-- luego usamos LAG() para traer el ingreso del mes anterior dentro
-- de la misma categoría, y calculamos la diferencia (delta).
WITH ventas_mensuales AS (
    SELECT
        DATE_TRUNC('month', sale_date)::DATE AS mes,
        product_type,
        SUM(total_amount) AS ingresos,
        COUNT(*)           AS total_ventas
    FROM   sales
    GROUP BY DATE_TRUNC('month', sale_date), product_type
)
SELECT
    mes,
    product_type,
    ingresos,
    total_ventas,
    LAG(ingresos) OVER (
        PARTITION BY product_type
        ORDER BY mes
    ) AS ingresos_mes_anterior,
    ROUND(
        ingresos - LAG(ingresos) OVER (PARTITION BY product_type ORDER BY mes),
        2
    ) AS delta_vs_mes_anterior
FROM   ventas_mensuales
ORDER BY product_type, mes;


-- ============================================
-- TODO 2 (resuelto) — FIRST_VALUE() y LAST_VALUE()
-- ============================================
-- Para cada tipo de producto, comparamos el ingreso de cada mes
-- contra el PRIMER mes y el ÚLTIMO mes registrado de esa categoría.
-- LAST_VALUE() necesita un frame explícito que cubra todas las filas
-- de la partición (por defecto solo mira hasta la fila actual).
WITH ventas_mensuales AS (
    SELECT
        DATE_TRUNC('month', sale_date)::DATE AS mes,
        product_type,
        SUM(total_amount) AS ingresos
    FROM   sales
    GROUP BY DATE_TRUNC('month', sale_date), product_type
)
SELECT
    mes,
    product_type,
    ingresos,
    FIRST_VALUE(ingresos) OVER (
        PARTITION BY product_type
        ORDER BY mes
    ) AS ingreso_primer_mes,
    LAST_VALUE(ingresos) OVER (
        PARTITION BY product_type
        ORDER BY mes
        ROWS BETWEEN UNBOUNDED PRECEDING AND UNBOUNDED FOLLOWING
    ) AS ingreso_ultimo_mes
FROM   ventas_mensuales
ORDER BY product_type, mes;


-- ============================================
-- TODO 3 (resuelto) — Vista reutilizable + consulta con WHERE
-- ============================================
-- Encapsulamos el análisis completo (ingresos, delta mensual y
-- comparación contra primer/último mes) en una vista, para no
-- tener que repetir la lógica de window functions cada vez.
CREATE OR REPLACE VIEW vista_analisis_mensual_ventas AS
WITH ventas_mensuales AS (
    SELECT
        DATE_TRUNC('month', sale_date)::DATE AS mes,
        product_type,
        SUM(total_amount) AS ingresos,
        COUNT(*)           AS total_ventas
    FROM   sales
    GROUP BY DATE_TRUNC('month', sale_date), product_type
)
SELECT
    mes,
    product_type,
    ingresos,
    total_ventas,
    LAG(ingresos) OVER (PARTITION BY product_type ORDER BY mes) AS ingresos_mes_anterior,
    ROUND(
        ingresos - LAG(ingresos) OVER (PARTITION BY product_type ORDER BY mes),
        2
    ) AS delta_vs_mes_anterior,
    FIRST_VALUE(ingresos) OVER (PARTITION BY product_type ORDER BY mes) AS ingreso_primer_mes,
    LAST_VALUE(ingresos) OVER (
        PARTITION BY product_type ORDER BY mes
        ROWS BETWEEN UNBOUNDED PRECEDING AND UNBOUNDED FOLLOWING
    ) AS ingreso_ultimo_mes
FROM ventas_mensuales;

-- Consultamos la vista filtrando solo huevos y meses con crecimiento
-- respecto al mes anterior (delta positivo)
SELECT
    mes,
    product_type,
    ingresos,
    ingresos_mes_anterior,
    delta_vs_mes_anterior
FROM   vista_analisis_mensual_ventas
WHERE  product_type = 'huevos'
  AND  delta_vs_mes_anterior > 0
ORDER BY mes;