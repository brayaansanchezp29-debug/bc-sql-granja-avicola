-- ============================================
-- DATOS SEMILLA: Granja Avícola
-- Semana 08 — Proyecto Integrador (volumen ampliado)
-- ============================================

-- Galpones (coops) -- 10 filas
INSERT INTO coops (coop_id, name, capacity, coop_type, location) VALUES (1, 'Galpon Norte', 800, 'ponedoras', 'Sector A');
INSERT INTO coops (coop_id, name, capacity, coop_type, location) VALUES (2, 'Galpon Sur', 800, 'engorde', 'Sector B');
INSERT INTO coops (coop_id, name, capacity, coop_type, location) VALUES (3, 'Galpon Este', 400, 'ponedoras', 'Sector A');
INSERT INTO coops (coop_id, name, capacity, coop_type, location) VALUES (4, 'Galpon Oeste', 800, 'reproductoras', 'Sector A');
INSERT INTO coops (coop_id, name, capacity, coop_type, location) VALUES (5, 'Galpon Central', 700, 'engorde', 'Sector A');
INSERT INTO coops (coop_id, name, capacity, coop_type, location) VALUES (6, 'Galpon Los Pinos', 300, 'ponedoras', 'Sector B');
INSERT INTO coops (coop_id, name, capacity, coop_type, location) VALUES (7, 'Galpon La Colina', 400, 'reproductoras', 'Sector A');
INSERT INTO coops (coop_id, name, capacity, coop_type, location) VALUES (8, 'Galpon El Bosque', 700, 'ponedoras', 'Sector D');
INSERT INTO coops (coop_id, name, capacity, coop_type, location) VALUES (9, 'Galpon Rio Claro', 400, 'engorde', 'Sector C');
INSERT INTO coops (coop_id, name, capacity, coop_type, location) VALUES (10, 'Galpon Las Palmas', 300, 'ponedoras', 'Sector D');

-- Lotes (flocks) -- 12 filas
INSERT INTO flocks (flock_id, coop_id, breed, arrival_date, initial_count, current_count, status) VALUES (1, 6, 'Lohmann Brown', '2025-10-10', 410, 389, 'activo');
INSERT INTO flocks (flock_id, coop_id, breed, arrival_date, initial_count, current_count, status) VALUES (2, 2, 'Cobb 500', '2025-09-25', 483, 461, 'activo');
INSERT INTO flocks (flock_id, coop_id, breed, arrival_date, initial_count, current_count, status) VALUES (3, 1, 'Cobb 500', '2026-01-16', 363, 339, 'activo');
INSERT INTO flocks (flock_id, coop_id, breed, arrival_date, initial_count, current_count, status) VALUES (4, 9, 'Lohmann Brown', '2026-04-01', 621, 582, 'activo');
INSERT INTO flocks (flock_id, coop_id, breed, arrival_date, initial_count, current_count, status) VALUES (5, 10, 'Ross 308', '2026-02-28', 335, 333, 'activo');
INSERT INTO flocks (flock_id, coop_id, breed, arrival_date, initial_count, current_count, status) VALUES (6, 5, 'Hy-Line Brown', '2026-04-07', 419, 413, 'finalizado');
INSERT INTO flocks (flock_id, coop_id, breed, arrival_date, initial_count, current_count, status) VALUES (7, 5, 'Cobb 500', '2026-02-10', 486, 476, 'activo');
INSERT INTO flocks (flock_id, coop_id, breed, arrival_date, initial_count, current_count, status) VALUES (8, 6, 'Ross 308', '2026-02-19', 436, 432, 'activo');
INSERT INTO flocks (flock_id, coop_id, breed, arrival_date, initial_count, current_count, status) VALUES (9, 9, 'Ross 308', '2025-10-12', 536, 512, 'activo');
INSERT INTO flocks (flock_id, coop_id, breed, arrival_date, initial_count, current_count, status) VALUES (10, 9, 'Ross 308', '2026-02-23', 466, 463, 'activo');
INSERT INTO flocks (flock_id, coop_id, breed, arrival_date, initial_count, current_count, status) VALUES (11, 1, 'Lohmann Brown', '2025-12-12', 437, 433, 'activo');
INSERT INTO flocks (flock_id, coop_id, breed, arrival_date, initial_count, current_count, status) VALUES (12, 10, 'Lohmann Brown', '2025-10-25', 635, 604, 'finalizado');

-- Producción diaria (production) -- ~30 filas
INSERT INTO production (production_id, flock_id, record_date, eggs_collected, mortality, feed_consumed_kg) VALUES (1, 1, '2025-11-13', 185, 1, 44.66);
INSERT INTO production (production_id, flock_id, record_date, eggs_collected, mortality, feed_consumed_kg) VALUES (2, 1, '2026-01-13', 432, 4, 62.84);
INSERT INTO production (production_id, flock_id, record_date, eggs_collected, mortality, feed_consumed_kg) VALUES (3, 1, '2026-03-24', 235, 1, 119.73);
INSERT INTO production (production_id, flock_id, record_date, eggs_collected, mortality, feed_consumed_kg) VALUES (4, 2, '2026-05-19', 0, 3, 29.09);
INSERT INTO production (production_id, flock_id, record_date, eggs_collected, mortality, feed_consumed_kg) VALUES (5, 2, '2025-09-25', 0, 0, 35.28);
INSERT INTO production (production_id, flock_id, record_date, eggs_collected, mortality, feed_consumed_kg) VALUES (6, 3, '2026-04-05', 0, 4, 26.35);
INSERT INTO production (production_id, flock_id, record_date, eggs_collected, mortality, feed_consumed_kg) VALUES (7, 3, '2026-03-15', 0, 4, 119.61);
INSERT INTO production (production_id, flock_id, record_date, eggs_collected, mortality, feed_consumed_kg) VALUES (8, 4, '2025-09-06', 398, 5, 31.46);
INSERT INTO production (production_id, flock_id, record_date, eggs_collected, mortality, feed_consumed_kg) VALUES (9, 4, '2026-01-15', 443, 5, 54.02);
INSERT INTO production (production_id, flock_id, record_date, eggs_collected, mortality, feed_consumed_kg) VALUES (10, 4, '2026-01-29', 272, 1, 65.37);
INSERT INTO production (production_id, flock_id, record_date, eggs_collected, mortality, feed_consumed_kg) VALUES (11, 5, '2026-05-15', 0, 1, 70.77);
INSERT INTO production (production_id, flock_id, record_date, eggs_collected, mortality, feed_consumed_kg) VALUES (12, 5, '2025-10-25', 0, 5, 49.84);
INSERT INTO production (production_id, flock_id, record_date, eggs_collected, mortality, feed_consumed_kg) VALUES (13, 5, '2026-05-18', 0, 4, 39.89);
INSERT INTO production (production_id, flock_id, record_date, eggs_collected, mortality, feed_consumed_kg) VALUES (14, 6, '2025-11-22', 326, 4, 111.85);
INSERT INTO production (production_id, flock_id, record_date, eggs_collected, mortality, feed_consumed_kg) VALUES (15, 6, '2026-02-13', 300, 0, 31.19);
INSERT INTO production (production_id, flock_id, record_date, eggs_collected, mortality, feed_consumed_kg) VALUES (16, 6, '2026-03-05', 207, 1, 25.79);
INSERT INTO production (production_id, flock_id, record_date, eggs_collected, mortality, feed_consumed_kg) VALUES (17, 7, '2025-10-14', 0, 5, 68.6);
INSERT INTO production (production_id, flock_id, record_date, eggs_collected, mortality, feed_consumed_kg) VALUES (18, 7, '2025-10-06', 0, 4, 96.58);
INSERT INTO production (production_id, flock_id, record_date, eggs_collected, mortality, feed_consumed_kg) VALUES (19, 8, '2026-05-02', 0, 4, 36.51);
INSERT INTO production (production_id, flock_id, record_date, eggs_collected, mortality, feed_consumed_kg) VALUES (20, 8, '2026-04-05', 0, 1, 112.89);
INSERT INTO production (production_id, flock_id, record_date, eggs_collected, mortality, feed_consumed_kg) VALUES (21, 9, '2026-02-07', 0, 3, 119.51);
INSERT INTO production (production_id, flock_id, record_date, eggs_collected, mortality, feed_consumed_kg) VALUES (22, 9, '2026-03-11', 0, 3, 109.96);
INSERT INTO production (production_id, flock_id, record_date, eggs_collected, mortality, feed_consumed_kg) VALUES (23, 10, '2025-11-01', 0, 1, 42.47);
INSERT INTO production (production_id, flock_id, record_date, eggs_collected, mortality, feed_consumed_kg) VALUES (24, 10, '2026-02-21', 0, 0, 78.83);
INSERT INTO production (production_id, flock_id, record_date, eggs_collected, mortality, feed_consumed_kg) VALUES (25, 10, '2025-12-27', 0, 4, 42.02);
INSERT INTO production (production_id, flock_id, record_date, eggs_collected, mortality, feed_consumed_kg) VALUES (26, 11, '2025-10-01', 167, 0, 110.54);
INSERT INTO production (production_id, flock_id, record_date, eggs_collected, mortality, feed_consumed_kg) VALUES (27, 11, '2026-02-17', 86, 4, 43.8);
INSERT INTO production (production_id, flock_id, record_date, eggs_collected, mortality, feed_consumed_kg) VALUES (28, 12, '2025-12-19', 326, 1, 92.34);
INSERT INTO production (production_id, flock_id, record_date, eggs_collected, mortality, feed_consumed_kg) VALUES (29, 12, '2026-05-01', 174, 3, 100.75);
INSERT INTO production (production_id, flock_id, record_date, eggs_collected, mortality, feed_consumed_kg) VALUES (30, 12, '2025-12-07', 98, 0, 85.9);

-- Ventas (sales) -- tabla principal, minimo 30 filas
INSERT INTO sales (sale_id, flock_id, sale_date, product_type, quantity, unit_price, total_amount, buyer, buyer_email) VALUES (1, 6, '2026-04-05', 'huevos', 125, 5.43, 678.75, 'Distribuidora El Campo', 'compras@elcampo.com');
INSERT INTO sales (sale_id, flock_id, sale_date, product_type, quantity, unit_price, total_amount, buyer, buyer_email) VALUES (2, 11, '2025-10-21', 'huevos', 35, 5.31, 185.85, 'Mercado Central', NULL);
INSERT INTO sales (sale_id, flock_id, sale_date, product_type, quantity, unit_price, total_amount, buyer, buyer_email) VALUES (3, 2, '2026-01-06', 'huevos', 69, 4.88, 336.72, 'Tienda Dona Rosa', NULL);
INSERT INTO sales (sale_id, flock_id, sale_date, product_type, quantity, unit_price, total_amount, buyer, buyer_email) VALUES (4, 3, '2026-04-05', 'huevos', 66, 5.06, 333.96, 'Supermercado La Economia', 'pedidos@laeconomia.com');
INSERT INTO sales (sale_id, flock_id, sale_date, product_type, quantity, unit_price, total_amount, buyer, buyer_email) VALUES (5, 2, '2026-04-15', 'huevos', 45, 4.6, 207.0, 'Abarrotes San Jose', 'contacto@sanjose.com');
INSERT INTO sales (sale_id, flock_id, sale_date, product_type, quantity, unit_price, total_amount, buyer, buyer_email) VALUES (6, 1, '2025-10-18', 'huevos', 80, 4.83, 386.4, 'Tienda Dona Rosa', NULL);
INSERT INTO sales (sale_id, flock_id, sale_date, product_type, quantity, unit_price, total_amount, buyer, buyer_email) VALUES (7, 8, '2025-12-19', 'huevos', 122, 6.3, 768.6, 'Supermercado La Economia', 'pedidos@laeconomia.com');
INSERT INTO sales (sale_id, flock_id, sale_date, product_type, quantity, unit_price, total_amount, buyer, buyer_email) VALUES (8, 7, '2025-09-02', 'huevos', 119, 5.03, 598.57, 'Tienda Dona Rosa', NULL);
INSERT INTO sales (sale_id, flock_id, sale_date, product_type, quantity, unit_price, total_amount, buyer, buyer_email) VALUES (9, 5, '2026-04-05', 'huevos', 144, 4.81, 692.64, 'Mercado Central', NULL);
INSERT INTO sales (sale_id, flock_id, sale_date, product_type, quantity, unit_price, total_amount, buyer, buyer_email) VALUES (10, 4, '2025-09-30', 'huevos', 35, 6.0, 210.0, 'Distribuidora El Campo', 'compras@elcampo.com');
INSERT INTO sales (sale_id, flock_id, sale_date, product_type, quantity, unit_price, total_amount, buyer, buyer_email) VALUES (11, 1, '2026-05-03', 'huevos', 148, 6.34, 938.32, 'Abarrotes San Jose', 'contacto@sanjose.com');
INSERT INTO sales (sale_id, flock_id, sale_date, product_type, quantity, unit_price, total_amount, buyer, buyer_email) VALUES (12, 3, '2025-09-30', 'huevos', 150, 4.66, 699.0, 'Supermercado La Economia', 'pedidos@laeconomia.com');
INSERT INTO sales (sale_id, flock_id, sale_date, product_type, quantity, unit_price, total_amount, buyer, buyer_email) VALUES (13, 2, '2025-10-05', 'huevos', 80, 5.31, 424.8, 'Abarrotes San Jose', 'contacto@sanjose.com');
INSERT INTO sales (sale_id, flock_id, sale_date, product_type, quantity, unit_price, total_amount, buyer, buyer_email) VALUES (14, 4, '2025-09-21', 'huevos', 40, 5.34, 213.6, 'Abarrotes San Jose', 'contacto@sanjose.com');
INSERT INTO sales (sale_id, flock_id, sale_date, product_type, quantity, unit_price, total_amount, buyer, buyer_email) VALUES (15, 10, '2026-05-26', 'huevos', 100, 6.37, 637.0, 'Supermercado La Economia', 'pedidos@laeconomia.com');
INSERT INTO sales (sale_id, flock_id, sale_date, product_type, quantity, unit_price, total_amount, buyer, buyer_email) VALUES (16, 11, '2026-02-08', 'huevos', 81, 5.03, 407.43, 'Supermercado La Economia', 'pedidos@laeconomia.com');
INSERT INTO sales (sale_id, flock_id, sale_date, product_type, quantity, unit_price, total_amount, buyer, buyer_email) VALUES (17, 11, '2026-02-01', 'huevos', 137, 5.13, 702.81, 'Distribuidora El Campo', 'compras@elcampo.com');
INSERT INTO sales (sale_id, flock_id, sale_date, product_type, quantity, unit_price, total_amount, buyer, buyer_email) VALUES (18, 1, '2026-04-23', 'huevos', 45, 4.65, 209.25, 'Supermercado La Economia', 'pedidos@laeconomia.com');
INSERT INTO sales (sale_id, flock_id, sale_date, product_type, quantity, unit_price, total_amount, buyer, buyer_email) VALUES (19, 9, '2026-01-14', 'huevos', 53, 6.37, 337.61, 'Distribuidora El Campo', 'compras@elcampo.com');
INSERT INTO sales (sale_id, flock_id, sale_date, product_type, quantity, unit_price, total_amount, buyer, buyer_email) VALUES (20, 4, '2026-03-09', 'huevos', 92, 4.82, 443.44, 'Abarrotes San Jose', 'contacto@sanjose.com');
INSERT INTO sales (sale_id, flock_id, sale_date, product_type, quantity, unit_price, total_amount, buyer, buyer_email) VALUES (21, 12, '2026-02-02', 'huevos', 22, 5.84, 128.48, 'Abarrotes San Jose', 'contacto@sanjose.com');
INSERT INTO sales (sale_id, flock_id, sale_date, product_type, quantity, unit_price, total_amount, buyer, buyer_email) VALUES (22, 5, '2025-10-24', 'huevos', 54, 5.03, 271.62, 'Distribuidora El Campo', 'compras@elcampo.com');
INSERT INTO sales (sale_id, flock_id, sale_date, product_type, quantity, unit_price, total_amount, buyer, buyer_email) VALUES (23, 12, '2025-11-19', 'pollo_en_pie', 149, 3.19, 475.31, 'Restaurante Pollo Feliz', 'compras@pollofeliz.com');
INSERT INTO sales (sale_id, flock_id, sale_date, product_type, quantity, unit_price, total_amount, buyer, buyer_email) VALUES (24, 12, '2026-02-23', 'pollo_en_pie', 132, 3.76, 496.32, 'Distribuidora Carnica del Valle', 'ventas@carnicavalle.com');
INSERT INTO sales (sale_id, flock_id, sale_date, product_type, quantity, unit_price, total_amount, buyer, buyer_email) VALUES (25, 9, '2026-05-09', 'pollo_en_pie', 144, 4.07, 586.08, 'Asadero El Buen Sabor', 'contacto@buensabor.com');
INSERT INTO sales (sale_id, flock_id, sale_date, product_type, quantity, unit_price, total_amount, buyer, buyer_email) VALUES (26, 2, '2026-04-05', 'pollo_en_pie', 292, 3.19, 931.48, 'Asadero El Buen Sabor', 'contacto@buensabor.com');
INSERT INTO sales (sale_id, flock_id, sale_date, product_type, quantity, unit_price, total_amount, buyer, buyer_email) VALUES (27, 6, '2025-11-06', 'pollo_en_pie', 243, 4.17, 1013.31, 'Restaurante Pollo Feliz', 'compras@pollofeliz.com');
INSERT INTO sales (sale_id, flock_id, sale_date, product_type, quantity, unit_price, total_amount, buyer, buyer_email) VALUES (28, 12, '2026-04-15', 'pollo_en_pie', 221, 3.79, 837.59, 'Asadero El Buen Sabor', 'contacto@buensabor.com');
INSERT INTO sales (sale_id, flock_id, sale_date, product_type, quantity, unit_price, total_amount, buyer, buyer_email) VALUES (29, 2, '2025-10-09', 'pollo_en_pie', 256, 4.07, 1041.92, 'Asadero El Buen Sabor', 'contacto@buensabor.com');
INSERT INTO sales (sale_id, flock_id, sale_date, product_type, quantity, unit_price, total_amount, buyer, buyer_email) VALUES (30, 6, '2025-11-15', 'pollo_en_pie', 190, 2.98, 566.2, 'Distribuidora Carnica del Valle', 'ventas@carnicavalle.com');
INSERT INTO sales (sale_id, flock_id, sale_date, product_type, quantity, unit_price, total_amount, buyer, buyer_email) VALUES (31, 6, '2025-09-21', 'pollo_en_pie', 171, 3.09, 528.39, 'Restaurante Pollo Feliz', 'compras@pollofeliz.com');
INSERT INTO sales (sale_id, flock_id, sale_date, product_type, quantity, unit_price, total_amount, buyer, buyer_email) VALUES (32, 11, '2025-10-23', 'pollo_en_pie', 170, 3.89, 661.3, 'Asadero Dona Marta', NULL);
INSERT INTO sales (sale_id, flock_id, sale_date, product_type, quantity, unit_price, total_amount, buyer, buyer_email) VALUES (33, 10, '2025-11-19', 'pollo_en_pie', 140, 4.01, 561.4, 'Restaurante Pollo Feliz', 'compras@pollofeliz.com');
INSERT INTO sales (sale_id, flock_id, sale_date, product_type, quantity, unit_price, total_amount, buyer, buyer_email) VALUES (34, 7, '2025-09-13', 'pollo_en_pie', 125, 3.83, 478.75, 'Distribuidora Carnica del Valle', 'ventas@carnicavalle.com');
INSERT INTO sales (sale_id, flock_id, sale_date, product_type, quantity, unit_price, total_amount, buyer, buyer_email) VALUES (35, 7, '2026-01-06', 'gallina_descarte', 27, 3.32, 89.64, 'Comprador Local', NULL);
INSERT INTO sales (sale_id, flock_id, sale_date, product_type, quantity, unit_price, total_amount, buyer, buyer_email) VALUES (36, 7, '2025-09-20', 'gallina_descarte', 40, 3.44, 137.6, 'Mercado Popular', NULL);
INSERT INTO sales (sale_id, flock_id, sale_date, product_type, quantity, unit_price, total_amount, buyer, buyer_email) VALUES (37, 6, '2026-02-04', 'gallina_descarte', 60, 4.74, 284.4, 'Comprador Local', NULL);
INSERT INTO sales (sale_id, flock_id, sale_date, product_type, quantity, unit_price, total_amount, buyer, buyer_email) VALUES (38, 1, '2025-12-08', 'gallina_descarte', 35, 3.66, 128.1, 'Comprador Local', NULL);
INSERT INTO sales (sale_id, flock_id, sale_date, product_type, quantity, unit_price, total_amount, buyer, buyer_email) VALUES (39, 5, '2026-02-27', 'gallina_descarte', 51, 4.02, 205.02, 'Mercado Popular', NULL);

-- Total: coops=10, flocks=12, production=30, sales=39 (NULL email: 11)