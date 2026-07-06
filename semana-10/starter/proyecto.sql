-- ============================================
-- PROYECTO SEMANAL: SELF JOIN
-- Semana 10 — Dominio: Granja Avícola
-- Entidad jerárquica: breeds (catálogo de razas)
--   Nivel 0: categoría general   (ej. Ponedoras)
--   Nivel 1: línea genética      (ej. Hy-Line)
--   Nivel 2: variante específica (ej. Hy-Line Brown)
-- ============================================

PRAGMA foreign_keys = ON;


-- ============================================
-- CONSULTA 1 — SELF JOIN básico (INNER JOIN)
-- ============================================
-- Muestra cada raza junto con el nombre de su categoría padre.
-- Al ser INNER JOIN, las raíces (parent_breed_id IS NULL) quedan excluidas
-- automáticamente porque no encuentran coincidencia.
SELECT
    hijo.breed_id,
    hijo.name   AS raza,
    padre.name  AS categoria_padre
FROM   breeds AS hijo
INNER JOIN breeds AS padre ON hijo.parent_breed_id = padre.breed_id
ORDER BY padre.name, hijo.name;


-- ============================================
-- CONSULTA 2 — Incluir la raíz (LEFT JOIN + COALESCE)
-- ============================================
-- Igual que la consulta 1, pero con LEFT JOIN para no perder las
-- categorías raíz, mostrando una etiqueta cuando no tienen padre.
SELECT
    hijo.breed_id,
    hijo.name AS raza,
    COALESCE(padre.name, 'Categoría raíz (sin padre)') AS categoria_padre
FROM   breeds AS hijo
LEFT JOIN breeds AS padre ON hijo.parent_breed_id = padre.breed_id
ORDER BY categoria_padre, hijo.name;


-- ============================================
-- CONSULTA 3 — Contar hijos por padre
-- ============================================
-- Cuántas razas hijas tiene cada categoría/línea genética.
-- Solo se muestran los padres que tienen al menos un hijo.
SELECT
    padre.breed_id,
    padre.name          AS categoria,
    COUNT(hijo.breed_id) AS total_hijos
FROM   breeds AS padre
LEFT JOIN breeds AS hijo ON hijo.parent_breed_id = padre.breed_id
GROUP BY padre.breed_id, padre.name
HAVING COUNT(hijo.breed_id) >= 1
ORDER BY total_hijos DESC;


-- ============================================
-- CONSULTA 4 — Tres niveles jerárquicos (nieto -> padre -> abuelo)
-- ============================================
-- Encadena la tabla breeds consigo misma dos veces para reconstruir
-- la cadena completa: variante específica -> línea genética -> categoría general.
SELECT
    nieto.name  AS variante_especifica,
    padre.name  AS linea_genetica,
    abuelo.name AS categoria_general
FROM   breeds AS nieto
LEFT JOIN breeds AS padre  ON nieto.parent_breed_id = padre.breed_id
LEFT JOIN breeds AS abuelo ON padre.parent_breed_id  = abuelo.breed_id
ORDER BY abuelo.name, padre.name, nieto.name;