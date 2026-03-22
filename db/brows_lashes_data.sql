-- ═══════════════════════════════════════════════════════════
--  New Technicians for Brows & Lashes
--  Tarana already exists (Laser dept)
-- ═══════════════════════════════════════════════════════════

INSERT INTO technicians (name, surname, phone_num) VALUES
('Tora', '', 'TBD'),
('Xalida', '', 'TBD'),
('Aygul', '', 'TBD'),
('Zeynab', '', 'TBD');

-- ═══════════════════════════════════════════════════════════
--  Link technicians to Brows & Lashes department
-- ═══════════════════════════════════════════════════════════

-- Tarana (already exists) → add Brows & Lashes
INSERT INTO technician_departments (technician_code, department)
SELECT technician_code, 'Brows & Lashes' FROM technicians WHERE name = 'Tarana' AND surname = 'Ahmadova' LIMIT 1
ON CONFLICT (technician_code, department) DO NOTHING;

INSERT INTO technician_departments (technician_code, department)
SELECT technician_code, 'Brows & Lashes' FROM technicians WHERE name = 'Tora' LIMIT 1;

INSERT INTO technician_departments (technician_code, department)
SELECT technician_code, 'Brows & Lashes' FROM technicians WHERE name = 'Xalida' LIMIT 1;

INSERT INTO technician_departments (technician_code, department)
SELECT technician_code, 'Brows & Lashes' FROM technicians WHERE name = 'Aygul' LIMIT 1;

INSERT INTO technician_departments (technician_code, department)
SELECT technician_code, 'Brows & Lashes' FROM technicians WHERE name = 'Zeynab' LIMIT 1;

-- ═══════════════════════════════════════════════════════════
--  Working hours for new technicians (8am - 9pm, Mon-Sat)
-- ═══════════════════════════════════════════════════════════

DO $$
DECLARE
    tc INT;
BEGIN
    FOR tc IN SELECT technician_code FROM technicians WHERE name IN ('Tora', 'Xalida', 'Aygul', 'Zeynab') AND surname = ''
    LOOP
        FOR dow IN 0..5 LOOP
            INSERT INTO working_hours (technician_code, day_of_week, start_time, end_time, is_working)
            VALUES (tc, dow, '08:00', '21:00', TRUE)
            ON CONFLICT (technician_code, day_of_week) DO NOTHING;
        END LOOP;
        INSERT INTO working_hours (technician_code, day_of_week, start_time, end_time, is_working)
        VALUES (tc, 6, '08:00', '21:00', FALSE)
        ON CONFLICT (technician_code, day_of_week) DO NOTHING;
    END LOOP;
END $$;

-- ═══════════════════════════════════════════════════════════
--  Brows & Lashes - Brow Architecture
-- ═══════════════════════════════════════════════════════════

INSERT INTO procedures (department, category, subcategory, procedure_name, price, price_max, price_unit, duration_minutes, notes) VALUES
('Brows & Lashes', 'Brow Architecture', NULL, 'Brow architecture', 20, NULL, NULL, 30, 'Tarana 30 min, Tora 30 min'),
('Brows & Lashes', 'Brow Architecture', NULL, 'Correction (within 10-14 days)', 10, NULL, NULL, 20, 'Tarana 20 min, Tora 30 min'),
('Brows & Lashes', 'Brow Architecture', NULL, 'Brow thinning', 20, NULL, NULL, 20, NULL),
('Brows & Lashes', 'Brow Architecture', NULL, 'Brow colouring', 15, NULL, NULL, 15, 'Tarana and Tora only'),
('Brows & Lashes', 'Brow Architecture', NULL, 'Brow colouring (with lightening)', 20, NULL, NULL, 30, 'Tarana and Tora only'),
('Brows & Lashes', 'Brow Architecture', NULL, 'Muslim brow architecture', 40, NULL, NULL, 60, 'Tarana and Tora only'),
('Brows & Lashes', 'Brow Architecture', NULL, 'Muslim correction (within 21-28 days)', 30, NULL, NULL, 45, NULL);

-- ═══════════════════════════════════════════════════════════
--  Brows & Lashes - Brow Lamination
-- ═══════════════════════════════════════════════════════════

INSERT INTO procedures (department, category, subcategory, procedure_name, price, price_max, price_unit, duration_minutes, notes) VALUES
('Brows & Lashes', 'Brow Lamination', NULL, 'Brow lamination', 40, NULL, NULL, 30, 'Tora, Xalida, Aygul, Zeynab. Colouring not included. Architecture before lamination, colouring after');

-- ═══════════════════════════════════════════════════════════
--  Brows & Lashes - Lash Services
-- ═══════════════════════════════════════════════════════════

INSERT INTO procedures (department, category, subcategory, procedure_name, price, price_max, price_unit, duration_minutes, notes) VALUES
('Brows & Lashes', 'Lash Services', NULL, 'Lash lamination', 50, NULL, NULL, 60, 'Xalida, Aygul, Zeynab. Lash + brow = 1h'),
('Brows & Lashes', 'Lash Services', NULL, 'Lash alignment', 40, NULL, NULL, 30, 'Xalida, Aygul, Zeynab'),
('Brows & Lashes', 'Lash Services', NULL, 'Lash care', 30, NULL, NULL, 30, 'Xalida, Aygul, Zeynab');

-- ═══════════════════════════════════════════════════════════
--  Brows & Lashes - Lash Extensions
-- ═══════════════════════════════════════════════════════════

INSERT INTO procedures (department, category, subcategory, procedure_name, price, price_max, price_unit, duration_minutes, notes) VALUES
('Brows & Lashes', 'Lash Extensions', NULL, 'Edges', 40, NULL, NULL, 60, 'Xalida 1h, Aygul ?, Zeynab 1h'),
('Brows & Lashes', 'Lash Extensions', NULL, 'Classic', 50, NULL, NULL, 90, 'Xalida 1.5h, Aygul 2h, Zeynab 2h'),
('Brows & Lashes', 'Lash Extensions', NULL, '1.5D volume', 55, NULL, NULL, 90, 'Xalida 1.5h, Aygul 2h, Zeynab 2h'),
('Brows & Lashes', 'Lash Extensions', NULL, '2D volume', 60, NULL, NULL, 90, 'Xalida 1.5h, Aygul 2h, Zeynab 2h'),
('Brows & Lashes', 'Lash Extensions', NULL, '2.5D volume', 65, NULL, NULL, 90, 'Xalida 1.5h, Aygul 2h, Zeynab 2h'),
('Brows & Lashes', 'Lash Extensions', NULL, '3D volume', 70, NULL, NULL, 90, 'Xalida 1.5h, Aygul 2h, Zeynab 2h'),
('Brows & Lashes', 'Lash Extensions', NULL, 'Removal of extension', 10, NULL, NULL, 15, 'Free if re-extending. 5 AZN if lamination follows. Xalida, Aygul, Zeynab');

-- ═══════════════════════════════════════════════════════════
--  Brows & Lashes - Threading (Tarana and Tora only)
-- ═══════════════════════════════════════════════════════════

INSERT INTO procedures (department, category, subcategory, procedure_name, price, price_max, price_unit, duration_minutes, notes) VALUES
('Brows & Lashes', 'Threading', NULL, 'Above the lip', 5, NULL, NULL, 10, 'Tarana and Tora only'),
('Brows & Lashes', 'Threading', NULL, 'Chin', 10, NULL, NULL, 10, 'Tarana and Tora only'),
('Brows & Lashes', 'Threading', NULL, 'Forehead', 10, NULL, NULL, 10, 'Tarana and Tora only'),
('Brows & Lashes', 'Threading', NULL, 'Half face (above lip + whiskers)', 10, NULL, NULL, 15, 'Tarana and Tora only'),
('Brows & Lashes', 'Threading', NULL, 'Face', 20, NULL, NULL, 30, 'Tarana and Tora only');
