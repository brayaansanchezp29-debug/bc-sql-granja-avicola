-- ============================================
-- PROYECTO SEMANAL: CTEs Recursivas
-- Semana 13 — Dominio: Granja Avícola (PostgreSQL 16)
-- Entidad jerárquica: breeds (catálogo de razas)
--   Nivel 0: categoría general    (ej. Ponedoras)
--   Nivel 1: línea genética       (ej. Hy-Line)
--   Nivel 2: variante específica  (ej. Hy-Line Brown)
--   Nivel 3: sub-variante         (ej. Hy-Line Brown - Lote Comercial)
-- ============================================


-- ============================================
-- CONSULTA 1 — Árbol completo con depth y path
-- ============================================
-- Caso base: arrancamos desde las razas raíz (parent_breed_id IS NULL),
-- con depth = 0 y el path inicial siendo su propio nombre.
-- Caso recursivo: por cada hijo encontrado, sumamos 1 al depth del
-- padre y concatenamos su nombre al path acumulado, hasta que ya
-- no existan más hijos que unir.
WITH RECURSIVE arbol_razas AS (
    -- Caso base: raíces del árbol
    SELECT
        breed_id,
        name,
        parent_breed_id,
        0                       AS depth,
        name::TEXT              AS path
    FROM breeds
    WHERE parent_breed_id IS NULL

    UNION ALL

    -- Caso recursivo: unimos cada hijo con el nodo ya acumulado
    SELECT
        b.breed_id,
        b.name,
        b.parent_breed_id,
        a.depth + 1             AS depth,
        (a.path || ' > ' || b.name)::TEXT AS path
    FROM breeds AS b
    INNER JOIN arbol_razas AS a ON b.parent_breed_id = a.breed_id
)
SELECT
    breed_id,
    name,
    depth,
    path
FROM arbol_razas
ORDER BY path;


-- ============================================
-- CONSULTA 2 — Nodos de un nivel específico
-- ============================================
-- Reutilizamos la misma CTE recursiva y filtramos solo el
-- nivel 2 (variantes específicas, ej. "Hy-Line Brown").
WITH RECURSIVE arbol_razas AS (
    SELECT
        breed_id,
        name,
        parent_breed_id,
        0 AS depth
    FROM breeds
    WHERE parent_breed_id IS NULL

    UNION ALL

    SELECT
        b.breed_id,
        b.name,
        b.parent_breed_id,
        a.depth + 1
    FROM breeds AS b
    INNER JOIN arbol_razas AS a ON b.parent_breed_id = a.breed_id
)
SELECT
    breed_id,
    name,
    depth
FROM arbol_razas
WHERE depth = 2
ORDER BY name;


-- ============================================
-- CONSULTA 3 — Hojas del árbol (nodos sin hijos)
-- ============================================
-- Una raza es "hoja" (el final de una rama) si ninguna otra fila
-- de breeds la tiene como parent_breed_id. Usamos NOT EXISTS con
-- una subquery correlacionada.
SELECT
    b.breed_id,
    b.name,
    b.description
FROM   breeds AS b
WHERE  NOT EXISTS (
    SELECT 1
    FROM   breeds AS hijo
    WHERE  hijo.parent_breed_id = b.breed_id
)
ORDER BY b.name;