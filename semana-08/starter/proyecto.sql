-- ============================================
-- PROYECTO INTEGRADOR: Etapa 0
-- Semana 08 — Consolidación de Semanas 01-07
-- Dominio: Granja Avícola
-- ============================================

PRAGMA foreign_keys = ON;

-- Esquema: ver schema.sql
--   3+ tablas relacionadas con FK 1:N: coops -> flocks -> production / sales
--   UNIQUE: coops.name | CHECK: capacity>0, quantity>0, product_type IN (...)
--   DEFAULT: flocks.current_count, flocks.status
--
-- Datos: ver seed.sql
--   coops=10, flocks=12, production=30, sales=39 (tabla principal)
--   sales.buyer_email tiene 11 filas en NULL (compradores sin correo)


-- ============================================
-- REPORTE 1: Totales globales
-- ============================================
-- Total de ventas, ingresos totales e ingreso promedio por venta
SELECT
    COUNT(*)                     AS total_ventas,
    SUM(total_amount)            AS ingresos_totales,
    ROUND(AVG(total_amount), 2)  AS venta_promedio
FROM sales;


-- ============================================
-- REPORTE 2: Reporte por categoría (GROUP BY + ORDER BY)
-- ============================================
-- Ingresos totales y cantidad de ventas por tipo de producto,
-- ordenado de mayor a menor ingreso
SELECT
    product_type,
    COUNT(*)              AS total_ventas,
    SUM(total_amount)     AS ingresos,
    ROUND(AVG(total_amount), 2) AS promedio
FROM   sales
GROUP BY product_type
ORDER BY ingresos DESC;


-- ============================================
-- REPORTE 3: Grupos con umbral (GROUP BY + HAVING)
-- ============================================
-- Galpones cuyos lotes han generado más de 3 ventas en total
-- (identifica qué galpones son más productivos comercialmente)
SELECT
    co.name                AS galpon,
    COUNT(s.sale_id)       AS total_ventas,
    SUM(s.total_amount)    AS ingresos_generados
FROM   sales s
JOIN   flocks f ON f.flock_id = s.flock_id
JOIN   coops  co ON co.coop_id = f.coop_id
GROUP BY co.name
HAVING COUNT(s.sale_id) > 3
ORDER BY ingresos_generados DESC;


-- ============================================
-- REPORTE 4: Manejo de NULL (IS NULL / COALESCE)
-- ============================================
-- Listado completo de ventas mostrando el correo del comprador,
-- o un texto por defecto cuando no fue registrado
SELECT
    sale_id,
    buyer,
    COALESCE(buyer_email, 'Sin correo registrado') AS contacto
FROM   sales
ORDER BY sale_id;

-- Cuántas ventas quedaron sin correo de contacto
SELECT COUNT(*) AS ventas_sin_correo
FROM   sales
WHERE  buyer_email IS NULL;


-- ============================================
-- REPORTE 5: Búsqueda combinada (WHERE + rango o patrón)
-- ============================================
-- Ventas de huevos entre 50 y 120 unidades, a compradores
-- cuyo nombre contenga la palabra "Mercado"
SELECT
    sale_id,
    buyer,
    quantity,
    total_amount,
    sale_date
FROM   sales
WHERE  product_type = 'huevos'
  AND  quantity BETWEEN 50 AND 120
  AND  buyer LIKE '%Mercado%'
ORDER BY sale_date;