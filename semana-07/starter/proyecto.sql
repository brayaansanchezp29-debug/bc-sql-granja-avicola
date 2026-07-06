-- ============================================
-- PROYECTO SEMANAL: NULL y Constraints
-- Semana 07 — NOT NULL, UNIQUE, CHECK, FK, IS NULL, COALESCE
-- Dominio: Granja Avícola
-- ============================================

-- Activar claves foráneas (obligatorio en SQLite)
PRAGMA foreign_keys = ON;

-- ============================================
-- PARTE 1: CONSTRAINTS APLICADOS (ver schema.sql)
-- ============================================
-- Resumen de dónde está cada requisito exigido esta semana:
--
--   NOT NULL     -> todas las columnas obligatorias de coops, flocks,
--                   production y sales (ej: sales.buyer, sales.quantity)
--   UNIQUE       -> coops.name (no puede haber 2 galpones con el mismo nombre)
--   CHECK        -> coops.capacity > 0 | flocks.initial_count > 0
--                   sales.quantity > 0 | sales.unit_price > 0
--                   sales.product_type IN ('huevos','pollo_en_pie','gallina_descarte')
--   FOREIGN KEY  -> flocks.coop_id -> coops.coop_id
--                   production.flock_id -> flocks.flock_id
--                   sales.flock_id -> flocks.flock_id
--   Columna opcional (permite NULL) -> sales.buyer_email
--                   (no todos los compradores del mercado local dan su correo)


-- ============================================
-- PARTE 2: CONSULTA CON IS NULL
-- ============================================
-- Ventas donde no se registró el correo del comprador
SELECT
    sale_id,
    buyer,
    product_type,
    sale_date
FROM   sales
WHERE  buyer_email IS NULL
ORDER BY sale_date;


-- ============================================
-- PARTE 3: CONSULTA CON COALESCE
-- ============================================
-- Listado de ventas mostrando el correo, o un texto por defecto
-- cuando el comprador no lo proporcionó
SELECT
    sale_id,
    buyer,
    COALESCE(buyer_email, 'Sin correo registrado') AS contacto
FROM   sales
ORDER BY sale_id;


-- ============================================
-- PARTE 4 (extra): Verificación de integridad
-- ============================================
-- Cuántas ventas tienen correo vs. cuántas no (para el reporte)
SELECT
    CASE WHEN buyer_email IS NULL THEN 'Sin correo' ELSE 'Con correo' END AS estado_contacto,
    COUNT(*) AS total_ventas
FROM   sales
GROUP BY estado_contacto;