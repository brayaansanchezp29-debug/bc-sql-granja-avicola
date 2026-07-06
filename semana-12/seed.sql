-- ============================================
-- DATOS SEMILLA: Granja Avícola
-- Semana 09 — volumen ampliado para JOINs
-- (80+ filas en sales, 20+ en coops y flocks)
-- ============================================

-- Galpones (coops) -- 20 filas
INSERT INTO coops (coop_id, name, capacity, coop_type, location) VALUES (1, 'Galpon Norte', 800, 'ponedoras', 'Sector A');
INSERT INTO coops (coop_id, name, capacity, coop_type, location) VALUES (2, 'Galpon Sur', 800, 'engorde', 'Sector B');
INSERT INTO coops (coop_id, name, capacity, coop_type, location) VALUES (3, 'Galpon Este', 400, 'ponedoras', 'Sector A');
INSERT INTO coops (coop_id, name, capacity, coop_type, location) VALUES (4, 'Galpon Oeste', 800, 'reproductoras', 'Sector E');
INSERT INTO coops (coop_id, name, capacity, coop_type, location) VALUES (5, 'Galpon Central', 300, 'reproductoras', 'Sector D');
INSERT INTO coops (coop_id, name, capacity, coop_type, location) VALUES (6, 'Galpon Los Pinos', 300, 'ponedoras', 'Sector A');
INSERT INTO coops (coop_id, name, capacity, coop_type, location) VALUES (7, 'Galpon La Colina', 400, 'ponedoras', 'Sector E');
INSERT INTO coops (coop_id, name, capacity, coop_type, location) VALUES (8, 'Galpon El Bosque', 700, 'ponedoras', 'Sector E');
INSERT INTO coops (coop_id, name, capacity, coop_type, location) VALUES (9, 'Galpon Rio Claro', 400, 'reproductoras', 'Sector E');
INSERT INTO coops (coop_id, name, capacity, coop_type, location) VALUES (10, 'Galpon Las Palmas', 600, 'ponedoras', 'Sector D');
INSERT INTO coops (coop_id, name, capacity, coop_type, location) VALUES (11, 'Galpon San Isidro', 700, 'engorde', 'Sector A');
INSERT INTO coops (coop_id, name, capacity, coop_type, location) VALUES (12, 'Galpon La Esperanza', 900, 'ponedoras', 'Sector D');
INSERT INTO coops (coop_id, name, capacity, coop_type, location) VALUES (13, 'Galpon El Roble', 500, 'engorde', 'Sector B');
INSERT INTO coops (coop_id, name, capacity, coop_type, location) VALUES (14, 'Galpon Las Acacias', 400, 'engorde', 'Sector A');
INSERT INTO coops (coop_id, name, capacity, coop_type, location) VALUES (15, 'Galpon Monte Verde', 300, 'engorde', 'Sector A');
INSERT INTO coops (coop_id, name, capacity, coop_type, location) VALUES (16, 'Galpon La Pradera', 500, 'engorde', 'Sector E');
INSERT INTO coops (coop_id, name, capacity, coop_type, location) VALUES (17, 'Galpon El Mirador', 500, 'ponedoras', 'Sector D');
INSERT INTO coops (coop_id, name, capacity, coop_type, location) VALUES (18, 'Galpon Santa Rosa', 700, 'ponedoras', 'Sector D');
INSERT INTO coops (coop_id, name, capacity, coop_type, location) VALUES (19, 'Galpon Los Alamos', 300, 'reproductoras', 'Sector C');
INSERT INTO coops (coop_id, name, capacity, coop_type, location) VALUES (20, 'Galpon La Fortuna', 900, 'reproductoras', 'Sector E');

-- Lotes (flocks) -- 25 filas
INSERT INTO flocks (flock_id, coop_id, breed, arrival_date, initial_count, current_count, status) VALUES (1, 12, 'Isa Brown', '2025-11-07', 660, 656, 'activo');
INSERT INTO flocks (flock_id, coop_id, breed, arrival_date, initial_count, current_count, status) VALUES (2, 8, 'Lohmann Brown', '2025-09-10', 419, 413, 'finalizado');
INSERT INTO flocks (flock_id, coop_id, breed, arrival_date, initial_count, current_count, status) VALUES (3, 9, 'Cobb 500', '2026-02-03', 383, 360, 'activo');
INSERT INTO flocks (flock_id, coop_id, breed, arrival_date, initial_count, current_count, status) VALUES (4, 7, 'Lohmann Brown', '2025-09-06', 611, 571, 'activo');
INSERT INTO flocks (flock_id, coop_id, breed, arrival_date, initial_count, current_count, status) VALUES (5, 18, 'Ross 308', '2025-10-23', 536, 512, 'activo');
INSERT INTO flocks (flock_id, coop_id, breed, arrival_date, initial_count, current_count, status) VALUES (6, 18, 'Ross 308', '2026-01-14', 693, 690, 'activo');
INSERT INTO flocks (flock_id, coop_id, breed, arrival_date, initial_count, current_count, status) VALUES (7, 2, 'Lohmann Brown', '2026-02-22', 437, 433, 'activo');
INSERT INTO flocks (flock_id, coop_id, breed, arrival_date, initial_count, current_count, status) VALUES (8, 19, 'Lohmann Brown', '2025-11-17', 635, 604, 'finalizado');
INSERT INTO flocks (flock_id, coop_id, breed, arrival_date, initial_count, current_count, status) VALUES (9, 15, 'Ross 308', '2025-12-14', 371, 356, 'activo');
INSERT INTO flocks (flock_id, coop_id, breed, arrival_date, initial_count, current_count, status) VALUES (10, 19, 'Cobb 500', '2026-02-21', 485, 471, 'activo');
INSERT INTO flocks (flock_id, coop_id, breed, arrival_date, initial_count, current_count, status) VALUES (11, 17, 'Cobb 500', '2025-09-16', 686, 683, 'activo');
INSERT INTO flocks (flock_id, coop_id, breed, arrival_date, initial_count, current_count, status) VALUES (12, 5, 'Ross 308', '2026-03-05', 605, 601, 'finalizado');
INSERT INTO flocks (flock_id, coop_id, breed, arrival_date, initial_count, current_count, status) VALUES (13, 13, 'Isa Brown', '2026-03-28', 570, 554, 'activo');
INSERT INTO flocks (flock_id, coop_id, breed, arrival_date, initial_count, current_count, status) VALUES (14, 4, 'Isa Brown', '2025-12-15', 693, 672, 'activo');
INSERT INTO flocks (flock_id, coop_id, breed, arrival_date, initial_count, current_count, status) VALUES (15, 10, 'Cobb 500', '2025-10-20', 532, 532, 'activo');
INSERT INTO flocks (flock_id, coop_id, breed, arrival_date, initial_count, current_count, status) VALUES (16, 17, 'Ross 308', '2026-04-17', 354, 314, 'activo');
INSERT INTO flocks (flock_id, coop_id, breed, arrival_date, initial_count, current_count, status) VALUES (17, 17, 'Isa Brown', '2025-11-10', 378, 355, 'activo');
INSERT INTO flocks (flock_id, coop_id, breed, arrival_date, initial_count, current_count, status) VALUES (18, 18, 'Isa Brown', '2025-08-01', 606, 586, 'finalizado');
INSERT INTO flocks (flock_id, coop_id, breed, arrival_date, initial_count, current_count, status) VALUES (19, 1, 'Hy-Line Brown', '2026-02-02', 457, 442, 'activo');
INSERT INTO flocks (flock_id, coop_id, breed, arrival_date, initial_count, current_count, status) VALUES (20, 8, 'Isa Brown', '2025-09-10', 343, 312, 'activo');
INSERT INTO flocks (flock_id, coop_id, breed, arrival_date, initial_count, current_count, status) VALUES (21, 18, 'Ross 308', '2025-10-05', 637, 607, 'activo');
INSERT INTO flocks (flock_id, coop_id, breed, arrival_date, initial_count, current_count, status) VALUES (22, 9, 'Isa Brown', '2026-03-05', 408, 374, 'activo');
INSERT INTO flocks (flock_id, coop_id, breed, arrival_date, initial_count, current_count, status) VALUES (23, 10, 'Cobb 500', '2026-02-08', 524, 491, 'finalizado');
INSERT INTO flocks (flock_id, coop_id, breed, arrival_date, initial_count, current_count, status) VALUES (24, 4, 'Ross 308', '2025-11-24', 332, 311, 'activo');
INSERT INTO flocks (flock_id, coop_id, breed, arrival_date, initial_count, current_count, status) VALUES (25, 19, 'Isa Brown', '2025-11-26', 601, 587, 'activo');

-- Producción diaria (production) -- ~60 filas
INSERT INTO production (production_id, flock_id, record_date, eggs_collected, mortality, feed_consumed_kg) VALUES (1, 1, '2025-08-31', 167, 0, 110.54);
INSERT INTO production (production_id, flock_id, record_date, eggs_collected, mortality, feed_consumed_kg) VALUES (2, 1, '2026-01-17', 86, 4, 43.8);
INSERT INTO production (production_id, flock_id, record_date, eggs_collected, mortality, feed_consumed_kg) VALUES (3, 2, '2025-11-18', 326, 1, 92.34);
INSERT INTO production (production_id, flock_id, record_date, eggs_collected, mortality, feed_consumed_kg) VALUES (4, 2, '2026-03-31', 174, 3, 100.75);
INSERT INTO production (production_id, flock_id, record_date, eggs_collected, mortality, feed_consumed_kg) VALUES (5, 2, '2025-11-06', 98, 0, 85.9);
INSERT INTO production (production_id, flock_id, record_date, eggs_collected, mortality, feed_consumed_kg) VALUES (6, 3, '2026-03-05', 0, 3, 66.7);
INSERT INTO production (production_id, flock_id, record_date, eggs_collected, mortality, feed_consumed_kg) VALUES (7, 3, '2025-08-28', 0, 5, 85.35);
INSERT INTO production (production_id, flock_id, record_date, eggs_collected, mortality, feed_consumed_kg) VALUES (8, 3, '2025-09-20', 0, 0, 60.26);
INSERT INTO production (production_id, flock_id, record_date, eggs_collected, mortality, feed_consumed_kg) VALUES (9, 4, '2025-09-25', 177, 1, 39.02);
INSERT INTO production (production_id, flock_id, record_date, eggs_collected, mortality, feed_consumed_kg) VALUES (10, 4, '2026-03-18', 121, 3, 38.35);
INSERT INTO production (production_id, flock_id, record_date, eggs_collected, mortality, feed_consumed_kg) VALUES (11, 4, '2026-03-25', 177, 0, 64.31);
INSERT INTO production (production_id, flock_id, record_date, eggs_collected, mortality, feed_consumed_kg) VALUES (12, 5, '2025-08-26', 0, 5, 119.93);
INSERT INTO production (production_id, flock_id, record_date, eggs_collected, mortality, feed_consumed_kg) VALUES (13, 5, '2025-08-08', 0, 0, 112.64);
INSERT INTO production (production_id, flock_id, record_date, eggs_collected, mortality, feed_consumed_kg) VALUES (14, 6, '2025-10-25', 0, 3, 68.56);
INSERT INTO production (production_id, flock_id, record_date, eggs_collected, mortality, feed_consumed_kg) VALUES (15, 6, '2025-11-18', 0, 3, 110.24);
INSERT INTO production (production_id, flock_id, record_date, eggs_collected, mortality, feed_consumed_kg) VALUES (16, 7, '2026-02-11', 51, 3, 46.52);
INSERT INTO production (production_id, flock_id, record_date, eggs_collected, mortality, feed_consumed_kg) VALUES (17, 7, '2026-03-21', 196, 3, 89.66);
INSERT INTO production (production_id, flock_id, record_date, eggs_collected, mortality, feed_consumed_kg) VALUES (18, 8, '2025-10-19', 147, 2, 41.77);
INSERT INTO production (production_id, flock_id, record_date, eggs_collected, mortality, feed_consumed_kg) VALUES (19, 8, '2025-08-30', 346, 5, 74.22);
INSERT INTO production (production_id, flock_id, record_date, eggs_collected, mortality, feed_consumed_kg) VALUES (20, 8, '2026-01-08', 79, 0, 78.42);
INSERT INTO production (production_id, flock_id, record_date, eggs_collected, mortality, feed_consumed_kg) VALUES (21, 9, '2025-08-30', 0, 4, 28.01);
INSERT INTO production (production_id, flock_id, record_date, eggs_collected, mortality, feed_consumed_kg) VALUES (22, 9, '2025-11-04', 0, 0, 79.5);
INSERT INTO production (production_id, flock_id, record_date, eggs_collected, mortality, feed_consumed_kg) VALUES (23, 10, '2026-02-23', 0, 0, 114.16);
INSERT INTO production (production_id, flock_id, record_date, eggs_collected, mortality, feed_consumed_kg) VALUES (24, 10, '2025-12-05', 0, 4, 79.45);
INSERT INTO production (production_id, flock_id, record_date, eggs_collected, mortality, feed_consumed_kg) VALUES (25, 11, '2026-03-03', 0, 5, 78.37);
INSERT INTO production (production_id, flock_id, record_date, eggs_collected, mortality, feed_consumed_kg) VALUES (26, 11, '2026-04-25', 0, 2, 113.47);
INSERT INTO production (production_id, flock_id, record_date, eggs_collected, mortality, feed_consumed_kg) VALUES (27, 12, '2026-01-08', 0, 1, 46.56);
INSERT INTO production (production_id, flock_id, record_date, eggs_collected, mortality, feed_consumed_kg) VALUES (28, 12, '2025-10-07', 0, 5, 84.55);
INSERT INTO production (production_id, flock_id, record_date, eggs_collected, mortality, feed_consumed_kg) VALUES (29, 13, '2026-01-09', 434, 0, 20.93);
INSERT INTO production (production_id, flock_id, record_date, eggs_collected, mortality, feed_consumed_kg) VALUES (30, 13, '2026-05-16', 101, 0, 73.76);
INSERT INTO production (production_id, flock_id, record_date, eggs_collected, mortality, feed_consumed_kg) VALUES (31, 13, '2026-04-17', 185, 1, 113.33);
INSERT INTO production (production_id, flock_id, record_date, eggs_collected, mortality, feed_consumed_kg) VALUES (32, 14, '2025-12-04', 239, 2, 35.77);
INSERT INTO production (production_id, flock_id, record_date, eggs_collected, mortality, feed_consumed_kg) VALUES (33, 14, '2026-05-06', 410, 2, 81.17);
INSERT INTO production (production_id, flock_id, record_date, eggs_collected, mortality, feed_consumed_kg) VALUES (34, 15, '2026-05-11', 0, 2, 113.18);
INSERT INTO production (production_id, flock_id, record_date, eggs_collected, mortality, feed_consumed_kg) VALUES (35, 15, '2025-09-23', 0, 1, 46.45);
INSERT INTO production (production_id, flock_id, record_date, eggs_collected, mortality, feed_consumed_kg) VALUES (36, 16, '2026-05-11', 0, 1, 47.23);
INSERT INTO production (production_id, flock_id, record_date, eggs_collected, mortality, feed_consumed_kg) VALUES (37, 16, '2025-11-16', 0, 5, 54.29);
INSERT INTO production (production_id, flock_id, record_date, eggs_collected, mortality, feed_consumed_kg) VALUES (38, 17, '2026-04-16', 300, 2, 110.53);
INSERT INTO production (production_id, flock_id, record_date, eggs_collected, mortality, feed_consumed_kg) VALUES (39, 17, '2025-08-27', 97, 5, 62.36);
INSERT INTO production (production_id, flock_id, record_date, eggs_collected, mortality, feed_consumed_kg) VALUES (40, 17, '2025-12-20', 72, 0, 53.36);
INSERT INTO production (production_id, flock_id, record_date, eggs_collected, mortality, feed_consumed_kg) VALUES (41, 18, '2025-12-13', 132, 5, 64.18);
INSERT INTO production (production_id, flock_id, record_date, eggs_collected, mortality, feed_consumed_kg) VALUES (42, 18, '2026-03-07', 337, 0, 31.19);
INSERT INTO production (production_id, flock_id, record_date, eggs_collected, mortality, feed_consumed_kg) VALUES (43, 19, '2026-05-07', 68, 2, 78.25);
INSERT INTO production (production_id, flock_id, record_date, eggs_collected, mortality, feed_consumed_kg) VALUES (44, 19, '2025-10-15', 270, 1, 24.18);
INSERT INTO production (production_id, flock_id, record_date, eggs_collected, mortality, feed_consumed_kg) VALUES (45, 20, '2025-08-21', 233, 1, 88.21);
INSERT INTO production (production_id, flock_id, record_date, eggs_collected, mortality, feed_consumed_kg) VALUES (46, 20, '2025-09-22', 231, 4, 108.41);
INSERT INTO production (production_id, flock_id, record_date, eggs_collected, mortality, feed_consumed_kg) VALUES (47, 20, '2026-02-25', 367, 5, 35.46);
INSERT INTO production (production_id, flock_id, record_date, eggs_collected, mortality, feed_consumed_kg) VALUES (48, 21, '2025-10-23', 0, 1, 108.14);
INSERT INTO production (production_id, flock_id, record_date, eggs_collected, mortality, feed_consumed_kg) VALUES (49, 21, '2025-08-13', 0, 1, 93.66);
INSERT INTO production (production_id, flock_id, record_date, eggs_collected, mortality, feed_consumed_kg) VALUES (50, 22, '2026-02-27', 392, 5, 101.07);
INSERT INTO production (production_id, flock_id, record_date, eggs_collected, mortality, feed_consumed_kg) VALUES (51, 22, '2025-12-15', 131, 5, 30.81);
INSERT INTO production (production_id, flock_id, record_date, eggs_collected, mortality, feed_consumed_kg) VALUES (52, 22, '2025-08-20', 290, 1, 39.96);
INSERT INTO production (production_id, flock_id, record_date, eggs_collected, mortality, feed_consumed_kg) VALUES (53, 23, '2026-01-27', 0, 2, 102.05);
INSERT INTO production (production_id, flock_id, record_date, eggs_collected, mortality, feed_consumed_kg) VALUES (54, 23, '2025-11-25', 0, 1, 22.37);
INSERT INTO production (production_id, flock_id, record_date, eggs_collected, mortality, feed_consumed_kg) VALUES (55, 23, '2025-11-07', 0, 3, 52.83);
INSERT INTO production (production_id, flock_id, record_date, eggs_collected, mortality, feed_consumed_kg) VALUES (56, 24, '2025-12-21', 0, 2, 84.15);
INSERT INTO production (production_id, flock_id, record_date, eggs_collected, mortality, feed_consumed_kg) VALUES (57, 24, '2026-02-21', 0, 5, 118.11);
INSERT INTO production (production_id, flock_id, record_date, eggs_collected, mortality, feed_consumed_kg) VALUES (58, 25, '2025-08-15', 109, 2, 37.86);
INSERT INTO production (production_id, flock_id, record_date, eggs_collected, mortality, feed_consumed_kg) VALUES (59, 25, '2025-12-14', 69, 0, 79.66);
INSERT INTO production (production_id, flock_id, record_date, eggs_collected, mortality, feed_consumed_kg) VALUES (60, 25, '2026-01-24', 423, 2, 63.64);

-- NOTA: los lotes [21, 22, 23, 24, 25] quedan sin ninguna venta a proposito
-- (para practicar LEFT JOIN y deteccion de huerfanos en la semana 09)
-- Ventas (sales) -- tabla principal, 85 filas
INSERT INTO sales (sale_id, flock_id, sale_date, product_type, quantity, unit_price, total_amount, buyer, buyer_email) VALUES (1, 17, '2025-09-29', 'huevos', 118, 6.3, 743.4, 'Supermercado La Economia', 'pedidos@laeconomia.com');
INSERT INTO sales (sale_id, flock_id, sale_date, product_type, quantity, unit_price, total_amount, buyer, buyer_email) VALUES (2, 9, '2025-08-23', 'huevos', 131, 4.5, 589.5, 'Abarrotes San Jose', 'contacto@sanjose.com');
INSERT INTO sales (sale_id, flock_id, sale_date, product_type, quantity, unit_price, total_amount, buyer, buyer_email) VALUES (3, 7, '2026-02-03', 'huevos', 130, 4.64, 603.2, 'Mercado Central', NULL);
INSERT INTO sales (sale_id, flock_id, sale_date, product_type, quantity, unit_price, total_amount, buyer, buyer_email) VALUES (4, 20, '2026-01-08', 'huevos', 51, 5.94, 302.94, 'Mercado Central', NULL);
INSERT INTO sales (sale_id, flock_id, sale_date, product_type, quantity, unit_price, total_amount, buyer, buyer_email) VALUES (5, 17, '2026-01-06', 'huevos', 124, 5.15, 638.6, 'Mercado Central', NULL);
INSERT INTO sales (sale_id, flock_id, sale_date, product_type, quantity, unit_price, total_amount, buyer, buyer_email) VALUES (6, 18, '2025-10-05', 'huevos', 69, 5.34, 368.46, 'Tienda Dona Rosa', NULL);
INSERT INTO sales (sale_id, flock_id, sale_date, product_type, quantity, unit_price, total_amount, buyer, buyer_email) VALUES (7, 6, '2026-05-19', 'huevos', 97, 5.31, 515.07, 'Distribuidora El Campo', 'compras@elcampo.com');
INSERT INTO sales (sale_id, flock_id, sale_date, product_type, quantity, unit_price, total_amount, buyer, buyer_email) VALUES (8, 10, '2025-12-25', 'huevos', 73, 5.36, 391.28, 'Abarrotes San Jose', 'contacto@sanjose.com');
INSERT INTO sales (sale_id, flock_id, sale_date, product_type, quantity, unit_price, total_amount, buyer, buyer_email) VALUES (9, 20, '2026-01-12', 'huevos', 139, 5.38, 747.82, 'Supermercado La Economia', 'pedidos@laeconomia.com');
INSERT INTO sales (sale_id, flock_id, sale_date, product_type, quantity, unit_price, total_amount, buyer, buyer_email) VALUES (10, 17, '2026-03-31', 'huevos', 63, 5.82, 366.66, 'Mercado Central', NULL);
INSERT INTO sales (sale_id, flock_id, sale_date, product_type, quantity, unit_price, total_amount, buyer, buyer_email) VALUES (11, 17, '2026-01-19', 'huevos', 43, 6.14, 264.02, 'Supermercado La Economia', 'pedidos@laeconomia.com');
INSERT INTO sales (sale_id, flock_id, sale_date, product_type, quantity, unit_price, total_amount, buyer, buyer_email) VALUES (12, 10, '2025-11-24', 'huevos', 70, 4.79, 335.3, 'Distribuidora El Campo', 'compras@elcampo.com');
INSERT INTO sales (sale_id, flock_id, sale_date, product_type, quantity, unit_price, total_amount, buyer, buyer_email) VALUES (13, 8, '2026-04-01', 'huevos', 38, 5.41, 205.58, 'Abarrotes San Jose', 'contacto@sanjose.com');
INSERT INTO sales (sale_id, flock_id, sale_date, product_type, quantity, unit_price, total_amount, buyer, buyer_email) VALUES (14, 7, '2026-02-13', 'huevos', 146, 5.3, 773.8, 'Supermercado La Economia', 'pedidos@laeconomia.com');
INSERT INTO sales (sale_id, flock_id, sale_date, product_type, quantity, unit_price, total_amount, buyer, buyer_email) VALUES (15, 1, '2025-09-24', 'huevos', 128, 4.94, 632.32, 'Abarrotes San Jose', 'contacto@sanjose.com');
INSERT INTO sales (sale_id, flock_id, sale_date, product_type, quantity, unit_price, total_amount, buyer, buyer_email) VALUES (16, 15, '2025-08-26', 'huevos', 83, 6.33, 525.39, 'Distribuidora El Campo', 'compras@elcampo.com');
INSERT INTO sales (sale_id, flock_id, sale_date, product_type, quantity, unit_price, total_amount, buyer, buyer_email) VALUES (17, 15, '2025-10-08', 'huevos', 138, 5.84, 805.92, 'Abarrotes San Jose', 'contacto@sanjose.com');
INSERT INTO sales (sale_id, flock_id, sale_date, product_type, quantity, unit_price, total_amount, buyer, buyer_email) VALUES (18, 20, '2026-01-10', 'huevos', 133, 5.73, 762.09, 'Abarrotes San Jose', 'contacto@sanjose.com');
INSERT INTO sales (sale_id, flock_id, sale_date, product_type, quantity, unit_price, total_amount, buyer, buyer_email) VALUES (19, 14, '2026-05-08', 'huevos', 134, 6.29, 842.86, 'Tienda Dona Rosa', NULL);
INSERT INTO sales (sale_id, flock_id, sale_date, product_type, quantity, unit_price, total_amount, buyer, buyer_email) VALUES (20, 15, '2025-12-11', 'huevos', 83, 6.18, 512.94, 'Mercado Central', NULL);
INSERT INTO sales (sale_id, flock_id, sale_date, product_type, quantity, unit_price, total_amount, buyer, buyer_email) VALUES (21, 17, '2026-04-06', 'huevos', 81, 5.05, 409.05, 'Distribuidora El Campo', 'compras@elcampo.com');
INSERT INTO sales (sale_id, flock_id, sale_date, product_type, quantity, unit_price, total_amount, buyer, buyer_email) VALUES (22, 10, '2025-11-29', 'huevos', 89, 5.17, 460.13, 'Abarrotes San Jose', 'contacto@sanjose.com');
INSERT INTO sales (sale_id, flock_id, sale_date, product_type, quantity, unit_price, total_amount, buyer, buyer_email) VALUES (23, 3, '2025-10-10', 'huevos', 58, 4.96, 287.68, 'Supermercado La Economia', 'pedidos@laeconomia.com');
INSERT INTO sales (sale_id, flock_id, sale_date, product_type, quantity, unit_price, total_amount, buyer, buyer_email) VALUES (24, 7, '2025-09-02', 'huevos', 126, 5.32, 670.32, 'Abarrotes San Jose', 'contacto@sanjose.com');
INSERT INTO sales (sale_id, flock_id, sale_date, product_type, quantity, unit_price, total_amount, buyer, buyer_email) VALUES (25, 15, '2026-03-01', 'huevos', 35, 4.91, 171.85, 'Tienda Dona Rosa', NULL);
INSERT INTO sales (sale_id, flock_id, sale_date, product_type, quantity, unit_price, total_amount, buyer, buyer_email) VALUES (26, 13, '2026-05-27', 'huevos', 25, 6.21, 155.25, 'Abarrotes San Jose', 'contacto@sanjose.com');
INSERT INTO sales (sale_id, flock_id, sale_date, product_type, quantity, unit_price, total_amount, buyer, buyer_email) VALUES (27, 13, '2026-04-02', 'huevos', 21, 6.39, 134.19, 'Mercado Central', NULL);
INSERT INTO sales (sale_id, flock_id, sale_date, product_type, quantity, unit_price, total_amount, buyer, buyer_email) VALUES (28, 13, '2026-03-03', 'huevos', 76, 5.48, 416.48, 'Mercado Central', NULL);
INSERT INTO sales (sale_id, flock_id, sale_date, product_type, quantity, unit_price, total_amount, buyer, buyer_email) VALUES (29, 14, '2026-04-06', 'huevos', 27, 5.28, 142.56, 'Tienda Dona Rosa', NULL);
INSERT INTO sales (sale_id, flock_id, sale_date, product_type, quantity, unit_price, total_amount, buyer, buyer_email) VALUES (30, 6, '2026-03-28', 'huevos', 52, 6.46, 335.92, 'Abarrotes San Jose', 'contacto@sanjose.com');
INSERT INTO sales (sale_id, flock_id, sale_date, product_type, quantity, unit_price, total_amount, buyer, buyer_email) VALUES (31, 1, '2026-02-18', 'huevos', 26, 4.67, 121.42, 'Tienda Dona Rosa', NULL);
INSERT INTO sales (sale_id, flock_id, sale_date, product_type, quantity, unit_price, total_amount, buyer, buyer_email) VALUES (32, 5, '2026-03-25', 'huevos', 66, 4.6, 303.6, 'Tienda Dona Rosa', NULL);
INSERT INTO sales (sale_id, flock_id, sale_date, product_type, quantity, unit_price, total_amount, buyer, buyer_email) VALUES (33, 11, '2025-11-17', 'huevos', 136, 5.15, 700.4, 'Tienda Dona Rosa', NULL);
INSERT INTO sales (sale_id, flock_id, sale_date, product_type, quantity, unit_price, total_amount, buyer, buyer_email) VALUES (34, 9, '2026-03-04', 'huevos', 84, 6.17, 518.28, 'Tienda Dona Rosa', NULL);
INSERT INTO sales (sale_id, flock_id, sale_date, product_type, quantity, unit_price, total_amount, buyer, buyer_email) VALUES (35, 1, '2026-05-04', 'huevos', 33, 6.5, 214.5, 'Mercado Central', NULL);
INSERT INTO sales (sale_id, flock_id, sale_date, product_type, quantity, unit_price, total_amount, buyer, buyer_email) VALUES (36, 8, '2025-09-05', 'huevos', 30, 6.01, 180.3, 'Supermercado La Economia', 'pedidos@laeconomia.com');
INSERT INTO sales (sale_id, flock_id, sale_date, product_type, quantity, unit_price, total_amount, buyer, buyer_email) VALUES (37, 7, '2025-08-11', 'huevos', 59, 4.98, 293.82, 'Tienda Dona Rosa', NULL);
INSERT INTO sales (sale_id, flock_id, sale_date, product_type, quantity, unit_price, total_amount, buyer, buyer_email) VALUES (38, 4, '2026-05-16', 'huevos', 75, 5.43, 407.25, 'Mercado Central', NULL);
INSERT INTO sales (sale_id, flock_id, sale_date, product_type, quantity, unit_price, total_amount, buyer, buyer_email) VALUES (39, 12, '2025-10-25', 'huevos', 49, 6.06, 296.94, 'Supermercado La Economia', 'pedidos@laeconomia.com');
INSERT INTO sales (sale_id, flock_id, sale_date, product_type, quantity, unit_price, total_amount, buyer, buyer_email) VALUES (40, 10, '2025-09-25', 'huevos', 26, 6.36, 165.36, 'Abarrotes San Jose', 'contacto@sanjose.com');
INSERT INTO sales (sale_id, flock_id, sale_date, product_type, quantity, unit_price, total_amount, buyer, buyer_email) VALUES (41, 13, '2026-02-20', 'huevos', 70, 4.65, 325.5, 'Supermercado La Economia', 'pedidos@laeconomia.com');
INSERT INTO sales (sale_id, flock_id, sale_date, product_type, quantity, unit_price, total_amount, buyer, buyer_email) VALUES (42, 4, '2026-01-02', 'huevos', 50, 6.09, 304.5, 'Abarrotes San Jose', 'contacto@sanjose.com');
INSERT INTO sales (sale_id, flock_id, sale_date, product_type, quantity, unit_price, total_amount, buyer, buyer_email) VALUES (43, 2, '2026-01-25', 'huevos', 129, 5.82, 750.78, 'Distribuidora El Campo', 'compras@elcampo.com');
INSERT INTO sales (sale_id, flock_id, sale_date, product_type, quantity, unit_price, total_amount, buyer, buyer_email) VALUES (44, 17, '2026-01-22', 'huevos', 23, 6.2, 142.6, 'Tienda Dona Rosa', NULL);
INSERT INTO sales (sale_id, flock_id, sale_date, product_type, quantity, unit_price, total_amount, buyer, buyer_email) VALUES (45, 4, '2026-03-10', 'huevos', 112, 5.77, 646.24, 'Tienda Dona Rosa', NULL);
INSERT INTO sales (sale_id, flock_id, sale_date, product_type, quantity, unit_price, total_amount, buyer, buyer_email) VALUES (46, 5, '2026-03-11', 'huevos', 65, 5.97, 388.05, 'Mercado Central', NULL);
INSERT INTO sales (sale_id, flock_id, sale_date, product_type, quantity, unit_price, total_amount, buyer, buyer_email) VALUES (47, 20, '2026-05-03', 'huevos', 143, 5.43, 776.49, 'Abarrotes San Jose', 'contacto@sanjose.com');
INSERT INTO sales (sale_id, flock_id, sale_date, product_type, quantity, unit_price, total_amount, buyer, buyer_email) VALUES (48, 9, '2026-01-13', 'huevos', 82, 6.16, 505.12, 'Distribuidora El Campo', 'compras@elcampo.com');
INSERT INTO sales (sale_id, flock_id, sale_date, product_type, quantity, unit_price, total_amount, buyer, buyer_email) VALUES (49, 9, '2026-03-19', 'pollo_en_pie', 142, 3.85, 546.7, 'Asadero Dona Marta', NULL);
INSERT INTO sales (sale_id, flock_id, sale_date, product_type, quantity, unit_price, total_amount, buyer, buyer_email) VALUES (50, 11, '2025-08-15', 'pollo_en_pie', 206, 3.99, 821.94, 'Restaurante Pollo Feliz', 'compras@pollofeliz.com');
INSERT INTO sales (sale_id, flock_id, sale_date, product_type, quantity, unit_price, total_amount, buyer, buyer_email) VALUES (51, 16, '2025-11-17', 'pollo_en_pie', 170, 3.92, 666.4, 'Distribuidora Carnica del Valle', 'ventas@carnicavalle.com');
INSERT INTO sales (sale_id, flock_id, sale_date, product_type, quantity, unit_price, total_amount, buyer, buyer_email) VALUES (52, 9, '2025-12-20', 'pollo_en_pie', 222, 2.81, 623.82, 'Restaurante Pollo Feliz', 'compras@pollofeliz.com');
INSERT INTO sales (sale_id, flock_id, sale_date, product_type, quantity, unit_price, total_amount, buyer, buyer_email) VALUES (53, 3, '2025-12-02', 'pollo_en_pie', 264, 3.37, 889.68, 'Restaurante Pollo Feliz', 'compras@pollofeliz.com');
INSERT INTO sales (sale_id, flock_id, sale_date, product_type, quantity, unit_price, total_amount, buyer, buyer_email) VALUES (54, 16, '2026-04-09', 'pollo_en_pie', 194, 3.91, 758.54, 'Asadero El Buen Sabor', 'contacto@buensabor.com');
INSERT INTO sales (sale_id, flock_id, sale_date, product_type, quantity, unit_price, total_amount, buyer, buyer_email) VALUES (55, 10, '2025-11-22', 'pollo_en_pie', 183, 3.77, 689.91, 'Distribuidora Carnica del Valle', 'ventas@carnicavalle.com');
INSERT INTO sales (sale_id, flock_id, sale_date, product_type, quantity, unit_price, total_amount, buyer, buyer_email) VALUES (56, 19, '2026-02-05', 'pollo_en_pie', 201, 3.57, 717.57, 'Distribuidora Carnica del Valle', 'ventas@carnicavalle.com');
INSERT INTO sales (sale_id, flock_id, sale_date, product_type, quantity, unit_price, total_amount, buyer, buyer_email) VALUES (57, 14, '2026-05-09', 'pollo_en_pie', 164, 3.29, 539.56, 'Asadero Dona Marta', NULL);
INSERT INTO sales (sale_id, flock_id, sale_date, product_type, quantity, unit_price, total_amount, buyer, buyer_email) VALUES (58, 9, '2026-01-04', 'pollo_en_pie', 144, 3.12, 449.28, 'Restaurante Pollo Feliz', 'compras@pollofeliz.com');
INSERT INTO sales (sale_id, flock_id, sale_date, product_type, quantity, unit_price, total_amount, buyer, buyer_email) VALUES (59, 11, '2025-10-01', 'pollo_en_pie', 270, 3.55, 958.5, 'Restaurante Pollo Feliz', 'compras@pollofeliz.com');
INSERT INTO sales (sale_id, flock_id, sale_date, product_type, quantity, unit_price, total_amount, buyer, buyer_email) VALUES (60, 7, '2025-11-19', 'pollo_en_pie', 269, 3.48, 936.12, 'Distribuidora Carnica del Valle', 'ventas@carnicavalle.com');
INSERT INTO sales (sale_id, flock_id, sale_date, product_type, quantity, unit_price, total_amount, buyer, buyer_email) VALUES (61, 4, '2025-11-08', 'pollo_en_pie', 155, 3.12, 483.6, 'Restaurante Pollo Feliz', 'compras@pollofeliz.com');
INSERT INTO sales (sale_id, flock_id, sale_date, product_type, quantity, unit_price, total_amount, buyer, buyer_email) VALUES (62, 10, '2025-08-08', 'pollo_en_pie', 261, 3.55, 926.55, 'Distribuidora Carnica del Valle', 'ventas@carnicavalle.com');
INSERT INTO sales (sale_id, flock_id, sale_date, product_type, quantity, unit_price, total_amount, buyer, buyer_email) VALUES (63, 2, '2025-08-28', 'pollo_en_pie', 221, 3.21, 709.41, 'Restaurante Pollo Feliz', 'compras@pollofeliz.com');
INSERT INTO sales (sale_id, flock_id, sale_date, product_type, quantity, unit_price, total_amount, buyer, buyer_email) VALUES (64, 16, '2025-09-22', 'pollo_en_pie', 83, 3.6, 298.8, 'Asadero Dona Marta', NULL);
INSERT INTO sales (sale_id, flock_id, sale_date, product_type, quantity, unit_price, total_amount, buyer, buyer_email) VALUES (65, 16, '2026-03-14', 'pollo_en_pie', 167, 3.06, 511.02, 'Asadero El Buen Sabor', 'contacto@buensabor.com');
INSERT INTO sales (sale_id, flock_id, sale_date, product_type, quantity, unit_price, total_amount, buyer, buyer_email) VALUES (66, 9, '2026-04-02', 'pollo_en_pie', 109, 3.95, 430.55, 'Asadero Dona Marta', NULL);
INSERT INTO sales (sale_id, flock_id, sale_date, product_type, quantity, unit_price, total_amount, buyer, buyer_email) VALUES (67, 16, '2025-09-07', 'pollo_en_pie', 227, 3.68, 835.36, 'Asadero El Buen Sabor', 'contacto@buensabor.com');
INSERT INTO sales (sale_id, flock_id, sale_date, product_type, quantity, unit_price, total_amount, buyer, buyer_email) VALUES (68, 5, '2025-10-16', 'pollo_en_pie', 287, 3.59, 1030.33, 'Distribuidora Carnica del Valle', 'ventas@carnicavalle.com');
INSERT INTO sales (sale_id, flock_id, sale_date, product_type, quantity, unit_price, total_amount, buyer, buyer_email) VALUES (69, 3, '2025-12-06', 'pollo_en_pie', 110, 3.58, 393.8, 'Asadero Dona Marta', NULL);
INSERT INTO sales (sale_id, flock_id, sale_date, product_type, quantity, unit_price, total_amount, buyer, buyer_email) VALUES (70, 20, '2025-11-24', 'pollo_en_pie', 278, 3.53, 981.34, 'Asadero Dona Marta', NULL);
INSERT INTO sales (sale_id, flock_id, sale_date, product_type, quantity, unit_price, total_amount, buyer, buyer_email) VALUES (71, 15, '2025-12-31', 'pollo_en_pie', 300, 3.62, 1086.0, 'Asadero Dona Marta', NULL);
INSERT INTO sales (sale_id, flock_id, sale_date, product_type, quantity, unit_price, total_amount, buyer, buyer_email) VALUES (72, 10, '2026-05-19', 'pollo_en_pie', 238, 2.88, 685.44, 'Asadero El Buen Sabor', 'contacto@buensabor.com');
INSERT INTO sales (sale_id, flock_id, sale_date, product_type, quantity, unit_price, total_amount, buyer, buyer_email) VALUES (73, 7, '2025-11-17', 'pollo_en_pie', 147, 3.72, 546.84, 'Restaurante Pollo Feliz', 'compras@pollofeliz.com');
INSERT INTO sales (sale_id, flock_id, sale_date, product_type, quantity, unit_price, total_amount, buyer, buyer_email) VALUES (74, 8, '2025-10-28', 'pollo_en_pie', 221, 2.91, 643.11, 'Asadero El Buen Sabor', 'contacto@buensabor.com');
INSERT INTO sales (sale_id, flock_id, sale_date, product_type, quantity, unit_price, total_amount, buyer, buyer_email) VALUES (75, 14, '2026-03-19', 'pollo_en_pie', 256, 3.63, 929.28, 'Distribuidora Carnica del Valle', 'ventas@carnicavalle.com');
INSERT INTO sales (sale_id, flock_id, sale_date, product_type, quantity, unit_price, total_amount, buyer, buyer_email) VALUES (76, 2, '2025-11-27', 'gallina_descarte', 28, 4.41, 123.48, 'Mercado Popular', NULL);
INSERT INTO sales (sale_id, flock_id, sale_date, product_type, quantity, unit_price, total_amount, buyer, buyer_email) VALUES (77, 3, '2025-11-28', 'gallina_descarte', 26, 4.58, 119.08, 'Comprador Local', NULL);
INSERT INTO sales (sale_id, flock_id, sale_date, product_type, quantity, unit_price, total_amount, buyer, buyer_email) VALUES (78, 14, '2025-09-28', 'gallina_descarte', 44, 3.45, 151.8, 'Comprador Local', NULL);
INSERT INTO sales (sale_id, flock_id, sale_date, product_type, quantity, unit_price, total_amount, buyer, buyer_email) VALUES (79, 9, '2025-10-12', 'gallina_descarte', 14, 3.12, 43.68, 'Mercado Popular', NULL);
INSERT INTO sales (sale_id, flock_id, sale_date, product_type, quantity, unit_price, total_amount, buyer, buyer_email) VALUES (80, 20, '2026-05-19', 'gallina_descarte', 28, 3.88, 108.64, 'Mercado Popular', NULL);
INSERT INTO sales (sale_id, flock_id, sale_date, product_type, quantity, unit_price, total_amount, buyer, buyer_email) VALUES (81, 10, '2026-02-23', 'gallina_descarte', 27, 4.0, 108.0, 'Mercado Popular', NULL);
INSERT INTO sales (sale_id, flock_id, sale_date, product_type, quantity, unit_price, total_amount, buyer, buyer_email) VALUES (82, 15, '2025-09-11', 'gallina_descarte', 48, 3.08, 147.84, 'Mercado Popular', NULL);
INSERT INTO sales (sale_id, flock_id, sale_date, product_type, quantity, unit_price, total_amount, buyer, buyer_email) VALUES (83, 11, '2025-12-07', 'gallina_descarte', 11, 3.18, 34.98, 'Comprador Local', NULL);
INSERT INTO sales (sale_id, flock_id, sale_date, product_type, quantity, unit_price, total_amount, buyer, buyer_email) VALUES (84, 9, '2026-05-23', 'gallina_descarte', 12, 4.53, 54.36, 'Comprador Local', NULL);
INSERT INTO sales (sale_id, flock_id, sale_date, product_type, quantity, unit_price, total_amount, buyer, buyer_email) VALUES (85, 16, '2026-04-23', 'gallina_descarte', 51, 3.88, 197.88, 'Mercado Popular', NULL);

-- Total: coops=20, flocks=25, production=60, sales=85
-- Lotes sin ventas (huerfanos): [21, 22, 23, 24, 25]

-- ============================================
-- DATOS SEMILLA: Catálogo jerárquico de razas (breeds)
-- Semana 10 — 80 filas, 3 niveles de jerarquía
-- ============================================

-- Nivel 0: categorias raiz (5)
-- Nivel 1: lineas geneticas (15)
-- Nivel 2: variantes especificas (60)
-- Total: 80 filas

INSERT INTO breeds (breed_id, name, parent_breed_id, description) VALUES (1, 'Ponedoras', NULL, 'Categoria general: aves de tipo ponedoras');
INSERT INTO breeds (breed_id, name, parent_breed_id, description) VALUES (2, 'Engorde', NULL, 'Categoria general: aves de tipo engorde');
INSERT INTO breeds (breed_id, name, parent_breed_id, description) VALUES (3, 'Reproductoras', NULL, 'Categoria general: aves de tipo reproductoras');
INSERT INTO breeds (breed_id, name, parent_breed_id, description) VALUES (4, 'Doble Proposito', NULL, 'Categoria general: aves de tipo doble proposito');
INSERT INTO breeds (breed_id, name, parent_breed_id, description) VALUES (5, 'Ornamentales', NULL, 'Categoria general: aves de tipo ornamentales');
INSERT INTO breeds (breed_id, name, parent_breed_id, description) VALUES (6, 'Hy-Line', 1, 'Linea genetica derivada de Ponedoras');
INSERT INTO breeds (breed_id, name, parent_breed_id, description) VALUES (7, 'Lohmann', 1, 'Linea genetica derivada de Ponedoras');
INSERT INTO breeds (breed_id, name, parent_breed_id, description) VALUES (8, 'Isa', 1, 'Linea genetica derivada de Ponedoras');
INSERT INTO breeds (breed_id, name, parent_breed_id, description) VALUES (9, 'Ross', 2, 'Linea genetica derivada de Engorde');
INSERT INTO breeds (breed_id, name, parent_breed_id, description) VALUES (10, 'Cobb', 2, 'Linea genetica derivada de Engorde');
INSERT INTO breeds (breed_id, name, parent_breed_id, description) VALUES (11, 'Arbor Acres', 2, 'Linea genetica derivada de Engorde');
INSERT INTO breeds (breed_id, name, parent_breed_id, description) VALUES (12, 'Aviagen', 3, 'Linea genetica derivada de Reproductoras');
INSERT INTO breeds (breed_id, name, parent_breed_id, description) VALUES (13, 'Hubbard', 3, 'Linea genetica derivada de Reproductoras');
INSERT INTO breeds (breed_id, name, parent_breed_id, description) VALUES (14, 'Cobb Reproductora', 3, 'Linea genetica derivada de Reproductoras');
INSERT INTO breeds (breed_id, name, parent_breed_id, description) VALUES (15, 'Rhode Island', 4, 'Linea genetica derivada de Doble Proposito');
INSERT INTO breeds (breed_id, name, parent_breed_id, description) VALUES (16, 'Plymouth Rock', 4, 'Linea genetica derivada de Doble Proposito');
INSERT INTO breeds (breed_id, name, parent_breed_id, description) VALUES (17, 'Sussex', 4, 'Linea genetica derivada de Doble Proposito');
INSERT INTO breeds (breed_id, name, parent_breed_id, description) VALUES (18, 'Sedosa', 5, 'Linea genetica derivada de Ornamentales');
INSERT INTO breeds (breed_id, name, parent_breed_id, description) VALUES (19, 'Polaca', 5, 'Linea genetica derivada de Ornamentales');
INSERT INTO breeds (breed_id, name, parent_breed_id, description) VALUES (20, 'Brahma', 5, 'Linea genetica derivada de Ornamentales');
INSERT INTO breeds (breed_id, name, parent_breed_id, description) VALUES (21, 'Hy-Line Brown', 6, 'Variante especifica de Hy-Line');
INSERT INTO breeds (breed_id, name, parent_breed_id, description) VALUES (22, 'Hy-Line White', 6, 'Variante especifica de Hy-Line');
INSERT INTO breeds (breed_id, name, parent_breed_id, description) VALUES (23, 'Hy-Line Silver', 6, 'Variante especifica de Hy-Line');
INSERT INTO breeds (breed_id, name, parent_breed_id, description) VALUES (24, 'Hy-Line Classic', 6, 'Variante especifica de Hy-Line');
INSERT INTO breeds (breed_id, name, parent_breed_id, description) VALUES (25, 'Lohmann Brown', 7, 'Variante especifica de Lohmann');
INSERT INTO breeds (breed_id, name, parent_breed_id, description) VALUES (26, 'Lohmann White', 7, 'Variante especifica de Lohmann');
INSERT INTO breeds (breed_id, name, parent_breed_id, description) VALUES (27, 'Lohmann Silver', 7, 'Variante especifica de Lohmann');
INSERT INTO breeds (breed_id, name, parent_breed_id, description) VALUES (28, 'Lohmann Classic', 7, 'Variante especifica de Lohmann');
INSERT INTO breeds (breed_id, name, parent_breed_id, description) VALUES (29, 'Isa Brown', 8, 'Variante especifica de Isa');
INSERT INTO breeds (breed_id, name, parent_breed_id, description) VALUES (30, 'Isa White', 8, 'Variante especifica de Isa');
INSERT INTO breeds (breed_id, name, parent_breed_id, description) VALUES (31, 'Isa Silver', 8, 'Variante especifica de Isa');
INSERT INTO breeds (breed_id, name, parent_breed_id, description) VALUES (32, 'Isa Classic', 8, 'Variante especifica de Isa');
INSERT INTO breeds (breed_id, name, parent_breed_id, description) VALUES (33, 'Ross Brown', 9, 'Variante especifica de Ross');
INSERT INTO breeds (breed_id, name, parent_breed_id, description) VALUES (34, 'Ross White', 9, 'Variante especifica de Ross');
INSERT INTO breeds (breed_id, name, parent_breed_id, description) VALUES (35, 'Ross Silver', 9, 'Variante especifica de Ross');
INSERT INTO breeds (breed_id, name, parent_breed_id, description) VALUES (36, 'Ross Classic', 9, 'Variante especifica de Ross');
INSERT INTO breeds (breed_id, name, parent_breed_id, description) VALUES (37, 'Cobb Brown', 10, 'Variante especifica de Cobb');
INSERT INTO breeds (breed_id, name, parent_breed_id, description) VALUES (38, 'Cobb White', 10, 'Variante especifica de Cobb');
INSERT INTO breeds (breed_id, name, parent_breed_id, description) VALUES (39, 'Cobb Silver', 10, 'Variante especifica de Cobb');
INSERT INTO breeds (breed_id, name, parent_breed_id, description) VALUES (40, 'Cobb Classic', 10, 'Variante especifica de Cobb');
INSERT INTO breeds (breed_id, name, parent_breed_id, description) VALUES (41, 'Arbor Acres Brown', 11, 'Variante especifica de Arbor Acres');
INSERT INTO breeds (breed_id, name, parent_breed_id, description) VALUES (42, 'Arbor Acres White', 11, 'Variante especifica de Arbor Acres');
INSERT INTO breeds (breed_id, name, parent_breed_id, description) VALUES (43, 'Arbor Acres Silver', 11, 'Variante especifica de Arbor Acres');
INSERT INTO breeds (breed_id, name, parent_breed_id, description) VALUES (44, 'Arbor Acres Classic', 11, 'Variante especifica de Arbor Acres');
INSERT INTO breeds (breed_id, name, parent_breed_id, description) VALUES (45, 'Aviagen Brown', 12, 'Variante especifica de Aviagen');
INSERT INTO breeds (breed_id, name, parent_breed_id, description) VALUES (46, 'Aviagen White', 12, 'Variante especifica de Aviagen');
INSERT INTO breeds (breed_id, name, parent_breed_id, description) VALUES (47, 'Aviagen Silver', 12, 'Variante especifica de Aviagen');
INSERT INTO breeds (breed_id, name, parent_breed_id, description) VALUES (48, 'Aviagen Classic', 12, 'Variante especifica de Aviagen');
INSERT INTO breeds (breed_id, name, parent_breed_id, description) VALUES (49, 'Hubbard Brown', 13, 'Variante especifica de Hubbard');
INSERT INTO breeds (breed_id, name, parent_breed_id, description) VALUES (50, 'Hubbard White', 13, 'Variante especifica de Hubbard');
INSERT INTO breeds (breed_id, name, parent_breed_id, description) VALUES (51, 'Hubbard Silver', 13, 'Variante especifica de Hubbard');
INSERT INTO breeds (breed_id, name, parent_breed_id, description) VALUES (52, 'Hubbard Classic', 13, 'Variante especifica de Hubbard');
INSERT INTO breeds (breed_id, name, parent_breed_id, description) VALUES (53, 'Cobb Reproductora Brown', 14, 'Variante especifica de Cobb Reproductora');
INSERT INTO breeds (breed_id, name, parent_breed_id, description) VALUES (54, 'Cobb Reproductora White', 14, 'Variante especifica de Cobb Reproductora');
INSERT INTO breeds (breed_id, name, parent_breed_id, description) VALUES (55, 'Cobb Reproductora Silver', 14, 'Variante especifica de Cobb Reproductora');
INSERT INTO breeds (breed_id, name, parent_breed_id, description) VALUES (56, 'Cobb Reproductora Classic', 14, 'Variante especifica de Cobb Reproductora');
INSERT INTO breeds (breed_id, name, parent_breed_id, description) VALUES (57, 'Rhode Island Brown', 15, 'Variante especifica de Rhode Island');
INSERT INTO breeds (breed_id, name, parent_breed_id, description) VALUES (58, 'Rhode Island White', 15, 'Variante especifica de Rhode Island');
INSERT INTO breeds (breed_id, name, parent_breed_id, description) VALUES (59, 'Rhode Island Silver', 15, 'Variante especifica de Rhode Island');
INSERT INTO breeds (breed_id, name, parent_breed_id, description) VALUES (60, 'Rhode Island Classic', 15, 'Variante especifica de Rhode Island');
INSERT INTO breeds (breed_id, name, parent_breed_id, description) VALUES (61, 'Plymouth Rock Brown', 16, 'Variante especifica de Plymouth Rock');
INSERT INTO breeds (breed_id, name, parent_breed_id, description) VALUES (62, 'Plymouth Rock White', 16, 'Variante especifica de Plymouth Rock');
INSERT INTO breeds (breed_id, name, parent_breed_id, description) VALUES (63, 'Plymouth Rock Silver', 16, 'Variante especifica de Plymouth Rock');
INSERT INTO breeds (breed_id, name, parent_breed_id, description) VALUES (64, 'Plymouth Rock Classic', 16, 'Variante especifica de Plymouth Rock');
INSERT INTO breeds (breed_id, name, parent_breed_id, description) VALUES (65, 'Sussex Brown', 17, 'Variante especifica de Sussex');
INSERT INTO breeds (breed_id, name, parent_breed_id, description) VALUES (66, 'Sussex White', 17, 'Variante especifica de Sussex');
INSERT INTO breeds (breed_id, name, parent_breed_id, description) VALUES (67, 'Sussex Silver', 17, 'Variante especifica de Sussex');
INSERT INTO breeds (breed_id, name, parent_breed_id, description) VALUES (68, 'Sussex Classic', 17, 'Variante especifica de Sussex');
INSERT INTO breeds (breed_id, name, parent_breed_id, description) VALUES (69, 'Sedosa Brown', 18, 'Variante especifica de Sedosa');
INSERT INTO breeds (breed_id, name, parent_breed_id, description) VALUES (70, 'Sedosa White', 18, 'Variante especifica de Sedosa');
INSERT INTO breeds (breed_id, name, parent_breed_id, description) VALUES (71, 'Sedosa Silver', 18, 'Variante especifica de Sedosa');
INSERT INTO breeds (breed_id, name, parent_breed_id, description) VALUES (72, 'Sedosa Classic', 18, 'Variante especifica de Sedosa');
INSERT INTO breeds (breed_id, name, parent_breed_id, description) VALUES (73, 'Polaca Brown', 19, 'Variante especifica de Polaca');
INSERT INTO breeds (breed_id, name, parent_breed_id, description) VALUES (74, 'Polaca White', 19, 'Variante especifica de Polaca');
INSERT INTO breeds (breed_id, name, parent_breed_id, description) VALUES (75, 'Polaca Silver', 19, 'Variante especifica de Polaca');
INSERT INTO breeds (breed_id, name, parent_breed_id, description) VALUES (76, 'Polaca Classic', 19, 'Variante especifica de Polaca');
INSERT INTO breeds (breed_id, name, parent_breed_id, description) VALUES (77, 'Brahma Brown', 20, 'Variante especifica de Brahma');
INSERT INTO breeds (breed_id, name, parent_breed_id, description) VALUES (78, 'Brahma White', 20, 'Variante especifica de Brahma');
INSERT INTO breeds (breed_id, name, parent_breed_id, description) VALUES (79, 'Brahma Silver', 20, 'Variante especifica de Brahma');
INSERT INTO breeds (breed_id, name, parent_breed_id, description) VALUES (80, 'Brahma Classic', 20, 'Variante especifica de Brahma');