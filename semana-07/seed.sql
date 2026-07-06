-- ============================================
-- DATOS SEMILLA: Granja Avícola
-- Semana 07 — incluye buyer_email (con NULLs reales)
-- ============================================

-- Galpones (coops)
INSERT INTO coops (coop_id, name, capacity, coop_type, location) VALUES (1, 'Galpon Norte', 500, 'ponedoras', 'Sector A');
INSERT INTO coops (coop_id, name, capacity, coop_type, location) VALUES (2, 'Galpon Sur', 800, 'engorde', 'Sector B');
INSERT INTO coops (coop_id, name, capacity, coop_type, location) VALUES (3, 'Galpon Este', 400, 'ponedoras', 'Sector C');
INSERT INTO coops (coop_id, name, capacity, coop_type, location) VALUES (4, 'Galpon Oeste', 600, 'engorde', 'Sector A');
INSERT INTO coops (coop_id, name, capacity, coop_type, location) VALUES (5, 'Galpon Central', 300, 'reproductoras', 'Sector D');

-- Lotes (flocks)
INSERT INTO flocks (flock_id, coop_id, breed, arrival_date, initial_count, current_count, status) VALUES (1, 1, 'Hy-Line Brown', '2025-10-07', 679, 671, 'activo');
INSERT INTO flocks (flock_id, coop_id, breed, arrival_date, initial_count, current_count, status) VALUES (2, 2, 'Ross 308', '2025-11-05', 677, 674, 'activo');
INSERT INTO flocks (flock_id, coop_id, breed, arrival_date, initial_count, current_count, status) VALUES (3, 3, 'Isa Brown', '2026-01-17', 316, 316, 'activo');
INSERT INTO flocks (flock_id, coop_id, breed, arrival_date, initial_count, current_count, status) VALUES (4, 4, 'Ross 308', '2025-11-29', 558, 539, 'activo');
INSERT INTO flocks (flock_id, coop_id, breed, arrival_date, initial_count, current_count, status) VALUES (5, 1, 'Isa Brown', '2025-11-20', 666, 646, 'finalizado');
INSERT INTO flocks (flock_id, coop_id, breed, arrival_date, initial_count, current_count, status) VALUES (6, 2, 'Ross 308', '2026-01-23', 601, 593, 'activo');
INSERT INTO flocks (flock_id, coop_id, breed, arrival_date, initial_count, current_count, status) VALUES (7, 3, 'Ross 308', '2026-03-28', 516, 506, 'activo');
INSERT INTO flocks (flock_id, coop_id, breed, arrival_date, initial_count, current_count, status) VALUES (8, 5, 'Ross 308', '2025-11-25', 690, 680, 'activo');

-- Producción diaria (production)
INSERT INTO production (production_id, flock_id, record_date, eggs_collected, mortality, feed_consumed_kg) VALUES (1, 1, '2026-01-06', 99, 2, 104.75);
INSERT INTO production (production_id, flock_id, record_date, eggs_collected, mortality, feed_consumed_kg) VALUES (2, 1, '2026-03-04', 185, 0, 92.97);
INSERT INTO production (production_id, flock_id, record_date, eggs_collected, mortality, feed_consumed_kg) VALUES (3, 2, '2025-11-01', 0, 3, 27.88);
INSERT INTO production (production_id, flock_id, record_date, eggs_collected, mortality, feed_consumed_kg) VALUES (4, 2, '2025-12-15', 0, 5, 81.85);
INSERT INTO production (production_id, flock_id, record_date, eggs_collected, mortality, feed_consumed_kg) VALUES (5, 2, '2026-05-09', 0, 2, 77.74);
INSERT INTO production (production_id, flock_id, record_date, eggs_collected, mortality, feed_consumed_kg) VALUES (6, 2, '2026-03-30', 0, 0, 24.58);
INSERT INTO production (production_id, flock_id, record_date, eggs_collected, mortality, feed_consumed_kg) VALUES (7, 3, '2026-04-16', 198, 0, 105.53);
INSERT INTO production (production_id, flock_id, record_date, eggs_collected, mortality, feed_consumed_kg) VALUES (8, 3, '2025-10-26', 244, 2, 65.34);
INSERT INTO production (production_id, flock_id, record_date, eggs_collected, mortality, feed_consumed_kg) VALUES (9, 4, '2025-11-11', 0, 2, 55.53);
INSERT INTO production (production_id, flock_id, record_date, eggs_collected, mortality, feed_consumed_kg) VALUES (10, 4, '2026-03-21', 0, 2, 90.18);
INSERT INTO production (production_id, flock_id, record_date, eggs_collected, mortality, feed_consumed_kg) VALUES (11, 4, '2026-03-24', 0, 5, 27.14);
INSERT INTO production (production_id, flock_id, record_date, eggs_collected, mortality, feed_consumed_kg) VALUES (12, 5, '2025-11-13', 323, 5, 44.48);
INSERT INTO production (production_id, flock_id, record_date, eggs_collected, mortality, feed_consumed_kg) VALUES (13, 5, '2026-01-27', 244, 2, 118.95);
INSERT INTO production (production_id, flock_id, record_date, eggs_collected, mortality, feed_consumed_kg) VALUES (14, 5, '2026-03-13', 402, 4, 41.96);
INSERT INTO production (production_id, flock_id, record_date, eggs_collected, mortality, feed_consumed_kg) VALUES (15, 5, '2025-12-23', 443, 0, 42.9);
INSERT INTO production (production_id, flock_id, record_date, eggs_collected, mortality, feed_consumed_kg) VALUES (16, 6, '2026-04-25', 0, 2, 60.12);
INSERT INTO production (production_id, flock_id, record_date, eggs_collected, mortality, feed_consumed_kg) VALUES (17, 6, '2025-10-17', 0, 1, 111.31);
INSERT INTO production (production_id, flock_id, record_date, eggs_collected, mortality, feed_consumed_kg) VALUES (18, 7, '2026-04-02', 0, 2, 41.26);
INSERT INTO production (production_id, flock_id, record_date, eggs_collected, mortality, feed_consumed_kg) VALUES (19, 7, '2026-02-05', 0, 3, 108.47);
INSERT INTO production (production_id, flock_id, record_date, eggs_collected, mortality, feed_consumed_kg) VALUES (20, 7, '2026-03-14', 0, 3, 34.29);
INSERT INTO production (production_id, flock_id, record_date, eggs_collected, mortality, feed_consumed_kg) VALUES (21, 7, '2025-11-05', 0, 1, 94.5);
INSERT INTO production (production_id, flock_id, record_date, eggs_collected, mortality, feed_consumed_kg) VALUES (22, 8, '2025-12-07', 0, 5, 78.46);
INSERT INTO production (production_id, flock_id, record_date, eggs_collected, mortality, feed_consumed_kg) VALUES (23, 8, '2026-02-27', 0, 3, 56.2);
INSERT INTO production (production_id, flock_id, record_date, eggs_collected, mortality, feed_consumed_kg) VALUES (24, 8, '2025-11-05', 0, 4, 69.35);
INSERT INTO production (production_id, flock_id, record_date, eggs_collected, mortality, feed_consumed_kg) VALUES (25, 8, '2026-04-12', 0, 0, 106.11);

-- Ventas (sales) -- incluye buyer_email, con NULL para compradores sin correo
INSERT INTO sales (sale_id, flock_id, sale_date, product_type, quantity, unit_price, total_amount, buyer, buyer_email) VALUES (1, 3, '2026-03-10', 'huevos', 60, 6.08, 364.8, 'Tienda Dona Rosa', NULL);
INSERT INTO sales (sale_id, flock_id, sale_date, product_type, quantity, unit_price, total_amount, buyer, buyer_email) VALUES (2, 2, '2026-01-07', 'huevos', 117, 5.69, 665.73, 'Tienda Dona Rosa', NULL);
INSERT INTO sales (sale_id, flock_id, sale_date, product_type, quantity, unit_price, total_amount, buyer, buyer_email) VALUES (3, 5, '2026-02-19', 'huevos', 22, 5.86, 128.92, 'Distribuidora El Campo', 'compras@elcampo.com');
INSERT INTO sales (sale_id, flock_id, sale_date, product_type, quantity, unit_price, total_amount, buyer, buyer_email) VALUES (4, 5, '2026-04-15', 'huevos', 107, 4.72, 505.04, 'Tienda Dona Rosa', NULL);
INSERT INTO sales (sale_id, flock_id, sale_date, product_type, quantity, unit_price, total_amount, buyer, buyer_email) VALUES (5, 3, '2026-01-25', 'huevos', 20, 6.41, 128.2, 'Mercado Central', NULL);
INSERT INTO sales (sale_id, flock_id, sale_date, product_type, quantity, unit_price, total_amount, buyer, buyer_email) VALUES (6, 3, '2026-02-07', 'huevos', 47, 6.24, 293.28, 'Mercado Central', NULL);
INSERT INTO sales (sale_id, flock_id, sale_date, product_type, quantity, unit_price, total_amount, buyer, buyer_email) VALUES (7, 4, '2025-11-09', 'huevos', 115, 6.03, 693.45, 'Distribuidora El Campo', 'compras@elcampo.com');
INSERT INTO sales (sale_id, flock_id, sale_date, product_type, quantity, unit_price, total_amount, buyer, buyer_email) VALUES (8, 6, '2026-02-03', 'huevos', 24, 4.72, 113.28, 'Mercado Central', NULL);
INSERT INTO sales (sale_id, flock_id, sale_date, product_type, quantity, unit_price, total_amount, buyer, buyer_email) VALUES (9, 5, '2025-12-01', 'huevos', 34, 4.98, 169.32, 'Distribuidora El Campo', 'compras@elcampo.com');
INSERT INTO sales (sale_id, flock_id, sale_date, product_type, quantity, unit_price, total_amount, buyer, buyer_email) VALUES (10, 2, '2026-04-06', 'huevos', 144, 6.13, 882.72, 'Supermercado La Economia', 'pedidos@laeconomia.com');
INSERT INTO sales (sale_id, flock_id, sale_date, product_type, quantity, unit_price, total_amount, buyer, buyer_email) VALUES (11, 3, '2026-03-18', 'huevos', 141, 6.39, 900.99, 'Supermercado La Economia', 'pedidos@laeconomia.com');
INSERT INTO sales (sale_id, flock_id, sale_date, product_type, quantity, unit_price, total_amount, buyer, buyer_email) VALUES (12, 5, '2026-02-13', 'huevos', 128, 6.43, 823.04, 'Supermercado La Economia', 'pedidos@laeconomia.com');
INSERT INTO sales (sale_id, flock_id, sale_date, product_type, quantity, unit_price, total_amount, buyer, buyer_email) VALUES (13, 5, '2026-01-11', 'huevos', 115, 5.38, 618.7, 'Tienda Dona Rosa', NULL);
INSERT INTO sales (sale_id, flock_id, sale_date, product_type, quantity, unit_price, total_amount, buyer, buyer_email) VALUES (14, 2, '2025-12-03', 'huevos', 77, 4.63, 356.51, 'Distribuidora El Campo', 'compras@elcampo.com');
INSERT INTO sales (sale_id, flock_id, sale_date, product_type, quantity, unit_price, total_amount, buyer, buyer_email) VALUES (15, 4, '2026-02-28', 'huevos', 76, 4.51, 342.76, 'Distribuidora El Campo', 'compras@elcampo.com');
INSERT INTO sales (sale_id, flock_id, sale_date, product_type, quantity, unit_price, total_amount, buyer, buyer_email) VALUES (16, 4, '2025-10-18', 'huevos', 28, 6.22, 174.16, 'Distribuidora El Campo', 'compras@elcampo.com');
INSERT INTO sales (sale_id, flock_id, sale_date, product_type, quantity, unit_price, total_amount, buyer, buyer_email) VALUES (17, 4, '2025-12-11', 'huevos', 144, 4.93, 709.92, 'Supermercado La Economia', 'pedidos@laeconomia.com');
INSERT INTO sales (sale_id, flock_id, sale_date, product_type, quantity, unit_price, total_amount, buyer, buyer_email) VALUES (18, 8, '2025-12-02', 'huevos', 141, 6.11, 861.51, 'Supermercado La Economia', 'pedidos@laeconomia.com');
INSERT INTO sales (sale_id, flock_id, sale_date, product_type, quantity, unit_price, total_amount, buyer, buyer_email) VALUES (19, 2, '2025-10-25', 'pollo_en_pie', 248, 3.4, 843.2, 'Restaurante Pollo Feliz', 'compras@pollofeliz.com');
INSERT INTO sales (sale_id, flock_id, sale_date, product_type, quantity, unit_price, total_amount, buyer, buyer_email) VALUES (20, 7, '2026-01-28', 'pollo_en_pie', 266, 2.88, 766.08, 'Distribuidora Carnica del Valle', 'ventas@carnicavalle.com');
INSERT INTO sales (sale_id, flock_id, sale_date, product_type, quantity, unit_price, total_amount, buyer, buyer_email) VALUES (21, 2, '2025-10-16', 'pollo_en_pie', 183, 3.82, 699.06, 'Asadero El Buen Sabor', 'contacto@buensabor.com');
INSERT INTO sales (sale_id, flock_id, sale_date, product_type, quantity, unit_price, total_amount, buyer, buyer_email) VALUES (22, 4, '2025-11-19', 'pollo_en_pie', 128, 3.55, 454.4, 'Asadero El Buen Sabor', 'contacto@buensabor.com');
INSERT INTO sales (sale_id, flock_id, sale_date, product_type, quantity, unit_price, total_amount, buyer, buyer_email) VALUES (23, 7, '2025-11-16', 'pollo_en_pie', 151, 3.45, 520.95, 'Asadero El Buen Sabor', 'contacto@buensabor.com');
INSERT INTO sales (sale_id, flock_id, sale_date, product_type, quantity, unit_price, total_amount, buyer, buyer_email) VALUES (24, 8, '2026-04-25', 'pollo_en_pie', 300, 4.0, 1200.0, 'Asadero El Buen Sabor', 'contacto@buensabor.com');
INSERT INTO sales (sale_id, flock_id, sale_date, product_type, quantity, unit_price, total_amount, buyer, buyer_email) VALUES (25, 1, '2026-03-16', 'pollo_en_pie', 218, 3.97, 865.46, 'Asadero El Buen Sabor', 'contacto@buensabor.com');
INSERT INTO sales (sale_id, flock_id, sale_date, product_type, quantity, unit_price, total_amount, buyer, buyer_email) VALUES (26, 4, '2025-11-12', 'pollo_en_pie', 184, 3.48, 640.32, 'Asadero El Buen Sabor', 'contacto@buensabor.com');
INSERT INTO sales (sale_id, flock_id, sale_date, product_type, quantity, unit_price, total_amount, buyer, buyer_email) VALUES (27, 7, '2025-10-16', 'pollo_en_pie', 122, 3.33, 406.26, 'Restaurante Pollo Feliz', 'compras@pollofeliz.com');
INSERT INTO sales (sale_id, flock_id, sale_date, product_type, quantity, unit_price, total_amount, buyer, buyer_email) VALUES (28, 5, '2026-04-19', 'pollo_en_pie', 280, 3.44, 963.2, 'Restaurante Pollo Feliz', 'compras@pollofeliz.com');
INSERT INTO sales (sale_id, flock_id, sale_date, product_type, quantity, unit_price, total_amount, buyer, buyer_email) VALUES (29, 8, '2025-11-09', 'gallina_descarte', 22, 3.59, 78.98, 'Comprador Local', NULL);
INSERT INTO sales (sale_id, flock_id, sale_date, product_type, quantity, unit_price, total_amount, buyer, buyer_email) VALUES (30, 1, '2026-04-10', 'gallina_descarte', 30, 3.11, 93.3, 'Mercado Popular', NULL);
INSERT INTO sales (sale_id, flock_id, sale_date, product_type, quantity, unit_price, total_amount, buyer, buyer_email) VALUES (31, 3, '2025-10-15', 'gallina_descarte', 42, 3.16, 132.72, 'Comprador Local', NULL);
INSERT INTO sales (sale_id, flock_id, sale_date, product_type, quantity, unit_price, total_amount, buyer, buyer_email) VALUES (32, 2, '2026-03-02', 'gallina_descarte', 14, 4.35, 60.9, 'Comprador Local', NULL);

-- Total filas sales: 32 | Filas con buyer_email NULL: 11

-- ============================================
-- UPDATE / DELETE de referencia (semana 03)
-- ============================================
UPDATE flocks SET current_count = current_count - 5 WHERE flock_id = 1;
UPDATE flocks SET status = 'finalizado' WHERE current_count < 350;
SELECT * FROM sales WHERE quantity < 15;
DELETE FROM sales WHERE quantity < 15;