-- ============================================
-- ESQUEMA: Granja Avícola
-- Semana 10 — CROSS JOIN y SELF JOIN
-- Se agrega la tabla jerárquica "breeds" (catálogo de razas)
-- ============================================

PRAGMA foreign_keys = ON;

CREATE TABLE IF NOT EXISTS coops (
    coop_id     INTEGER PRIMARY KEY AUTOINCREMENT,
    name        TEXT NOT NULL UNIQUE,
    capacity    INTEGER NOT NULL CHECK (capacity > 0),
    coop_type   TEXT NOT NULL CHECK (coop_type IN ('ponedoras','engorde','reproductoras')),
    location    TEXT
);

CREATE TABLE IF NOT EXISTS flocks (
    flock_id       INTEGER PRIMARY KEY AUTOINCREMENT,
    coop_id        INTEGER NOT NULL REFERENCES coops(coop_id) ON DELETE RESTRICT,
    breed          TEXT NOT NULL,
    arrival_date   DATE NOT NULL,
    initial_count  INTEGER NOT NULL CHECK (initial_count > 0),
    current_count  INTEGER NOT NULL DEFAULT 0 CHECK (current_count >= 0),
    status         TEXT NOT NULL DEFAULT 'activo' CHECK (status IN ('activo','vendido','finalizado'))
);

CREATE TABLE IF NOT EXISTS production (
    production_id     INTEGER PRIMARY KEY AUTOINCREMENT,
    flock_id           INTEGER NOT NULL REFERENCES flocks(flock_id) ON DELETE RESTRICT,
    record_date        DATE NOT NULL,
    eggs_collected      INTEGER NOT NULL DEFAULT 0 CHECK (eggs_collected >= 0),
    mortality          INTEGER NOT NULL DEFAULT 0 CHECK (mortality >= 0),
    feed_consumed_kg   REAL NOT NULL DEFAULT 0 CHECK (feed_consumed_kg >= 0)
);

CREATE TABLE IF NOT EXISTS sales (
    sale_id       INTEGER PRIMARY KEY AUTOINCREMENT,
    flock_id      INTEGER NOT NULL REFERENCES flocks(flock_id) ON DELETE RESTRICT,
    sale_date     DATE NOT NULL,
    product_type  TEXT NOT NULL CHECK (product_type IN ('huevos','pollo_en_pie','gallina_descarte')),
    quantity      INTEGER NOT NULL CHECK (quantity > 0),
    unit_price    REAL NOT NULL CHECK (unit_price > 0),
    total_amount  REAL NOT NULL CHECK (total_amount > 0),
    buyer         TEXT NOT NULL,
    buyer_email   TEXT
);

-- ============================================
-- NUEVA TABLA: catálogo jerárquico de razas
-- (auto-referencia -> SELF JOIN)
-- 3 niveles: categoría general -> línea genética -> variante específica
-- ============================================
CREATE TABLE IF NOT EXISTS breeds (
    breed_id         INTEGER PRIMARY KEY AUTOINCREMENT,
    name             TEXT NOT NULL,
    parent_breed_id  INTEGER REFERENCES breeds(breed_id) ON DELETE SET NULL, -- NULL = raíz
    description      TEXT
);