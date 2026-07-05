-- ============================================
-- PROYECTO SEMANAL: Funciones de Agregación
-- Semana 06 — COUNT, SUM, AVG, GROUP BY, HAVING
-- Dominio: Granja Avícola
-- Tabla principal: sales (ventas)
-- ============================================

-- ============================================
-- REPORTE 1: Totales globales
-- ============================================
-- Total de ventas registradas, ingresos totales y ticket promedio
SELECT
    COUNT(*)            AS total_ventas,
    SUM(total_amount)   AS ingresos_totales,
    ROUND(AVG(total_amount), 2) AS venta_promedio
FROM sales;


-- ============================================
-- REPORTE 2: Extremos
-- ============================================
-- Venta más baja y más alta registradas
SELECT
    MIN(total_amount) AS venta_minima,
    MAX(total_amount) AS venta_maxima
FROM sales;


-- ============================================
-- REPORTE 3: Subtotales por categoría (GROUP BY)
-- ============================================
-- Ingresos y ticket promedio agrupados por tipo de producto
SELECT
    product_type,
    COUNT(*)                     AS total_ventas,
    SUM(total_amount)            AS ingresos,
    ROUND(AVG(total_amount), 2)  AS promedio
FROM   sales
GROUP BY product_type
ORDER BY ingresos DESC;


-- ============================================
-- REPORTE 4: Filtro de grupos (HAVING)
-- ============================================
-- Solo los tipos de producto con 5 o más ventas registradas
-- (regla de negocio: un producto con menos de 5 ventas no es
--  representativo todavía para tomar decisiones de precio)
SELECT
    product_type,
    COUNT(*)           AS total_ventas,
    SUM(total_amount)  AS ingresos
FROM   sales
GROUP BY product_type
HAVING COUNT(*) >= 5
ORDER BY ingresos DESC;