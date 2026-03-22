-- ═══════════════════════════════════════════════════════════
--  New Technicians for Makeup & Hairstyle
-- ═══════════════════════════════════════════════════════════

INSERT INTO technicians (name, surname, phone_num) VALUES
('Xumar', '', 'TBD'),
('Kamila', '', 'TBD');

-- Note: Sama already exists from Nails department
-- She works in both Nails and Makeup & Hairstyle

-- ═══════════════════════════════════════════════════════════
--  Link technicians to Makeup & Hairstyle department
-- ═══════════════════════════════════════════════════════════

-- Sama (already exists) → add Makeup & Hairstyle
INSERT INTO technician_departments (technician_code, department)
SELECT technician_code, 'Makeup & Hairstyle' FROM technicians WHERE name = 'Sama' AND surname = '' LIMIT 1;

-- Xumar → Makeup & Hairstyle
INSERT INTO technician_departments (technician_code, department)
SELECT technician_code, 'Makeup & Hairstyle' FROM technicians WHERE name = 'Xumar' LIMIT 1;

-- Kamila (new one, not nails Camila) → Makeup & Hairstyle
-- Get the latest Kamila (the one just inserted)
INSERT INTO technician_departments (technician_code, department)
SELECT technician_code, 'Makeup & Hairstyle' FROM technicians WHERE name = 'Kamila' AND surname = '' ORDER BY technician_code DESC LIMIT 1;

-- ═══════════════════════════════════════════════════════════
--  Working hours for new technicians (8am - 9pm, Mon-Sat)
-- ═══════════════════════════════════════════════════════════

DO $$
DECLARE
    tc INT;
BEGIN
    FOR tc IN SELECT technician_code FROM technicians WHERE name IN ('Xumar') AND surname = ''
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

    -- Kamila (latest one)
    SELECT technician_code INTO tc FROM technicians WHERE name = 'Kamila' AND surname = '' ORDER BY technician_code DESC LIMIT 1;
    FOR dow IN 0..5 LOOP
        INSERT INTO working_hours (technician_code, day_of_week, start_time, end_time, is_working)
        VALUES (tc, dow, '08:00', '21:00', TRUE)
        ON CONFLICT (technician_code, day_of_week) DO NOTHING;
    END LOOP;
    INSERT INTO working_hours (technician_code, day_of_week, start_time, end_time, is_working)
    VALUES (tc, 6, '08:00', '21:00', FALSE)
    ON CONFLICT (technician_code, day_of_week) DO NOTHING;
END $$;

-- ═══════════════════════════════════════════════════════════
--  Makeup procedures
--  Technicians: Sama & Xumar together (for makeup)
-- ═══════════════════════════════════════════════════════════

INSERT INTO procedures (department, category, subcategory, procedure_name, price, price_max, price_unit, duration_minutes, notes) VALUES
('Makeup & Hairstyle', 'Makeup', NULL, 'Eye makeup', 40, NULL, NULL, 30, NULL),
('Makeup & Hairstyle', 'Makeup', NULL, 'Makeup', 70, NULL, NULL, 60, NULL),
('Makeup & Hairstyle', 'Makeup', NULL, 'Graphic makeup (3D, arabic, cat crease)', 90, NULL, NULL, 90, NULL),
('Makeup & Hairstyle', 'Makeup', NULL, 'Neckline makeup (add-on)', 10, NULL, NULL, NULL, 'Additional to any makeup');

-- ═══════════════════════════════════════════════════════════
--  Hairstyle procedures
--  Technicians: Xumar, Kamila (times vary per technician)
-- ═══════════════════════════════════════════════════════════

INSERT INTO procedures (department, category, subcategory, procedure_name, price, price_max, price_unit, duration_minutes, notes) VALUES
('Makeup & Hairstyle', 'Hairstyle', NULL, 'Straight blowdry', 15, 20, NULL, 30, '30 min (Xumar), 45 min (Kamila)'),
('Makeup & Hairstyle', 'Hairstyle', NULL, 'Airy blowdry', 25, 30, NULL, 30, '30 min (Xumar), 1h (Kamila)'),
('Makeup & Hairstyle', 'Hairstyle', NULL, 'Blowout with diffuzor', 25, 30, NULL, 45, '45 min both'),
('Makeup & Hairstyle', 'Hairstyle', NULL, 'Curls', 40, 50, NULL, 45, '45 min (Xumar), 1h (Kamila)'),
('Makeup & Hairstyle', 'Hairstyle', NULL, 'Hollywood curls', 50, 60, NULL, 60, '1h both'),
('Makeup & Hairstyle', 'Hairstyle', NULL, 'Hairstyle', 50, 70, NULL, 30, 'Xumar only. 50/60/70 AZN by complexity'),
('Makeup & Hairstyle', 'Hairstyle', NULL, 'Braids', 20, NULL, 'per piece', NULL, NULL);

-- ═══════════════════════════════════════════════════════════
--  Additions
-- ═══════════════════════════════════════════════════════════

INSERT INTO procedures (department, category, subcategory, procedure_name, price, price_max, price_unit, duration_minutes, notes) VALUES
('Makeup & Hairstyle', 'Additions', NULL, 'Hair accessory', 5, 30, NULL, NULL, NULL),
('Makeup & Hairstyle', 'Additions', NULL, 'Working with extended hair', 10, NULL, NULL, 15, '+15 min (Xumar), +30 min (Kamila)'),
('Makeup & Hairstyle', 'Additions', NULL, 'Adding natural hair', 10, NULL, 'per piece', NULL, 'Xumar only');

-- ═══════════════════════════════════════════════════════════
--  Total Look
--  Sama does makeup, Xumar does hair (combined times)
-- ═══════════════════════════════════════════════════════════

INSERT INTO procedures (department, category, subcategory, procedure_name, price, price_max, price_unit, duration_minutes, notes) VALUES
('Makeup & Hairstyle', 'Total Look', NULL, 'Engagement / Henna / Marriage look', 200, NULL, NULL, 150, 'Sama 1.5h makeup + Xumar 1h hair = 2.5h total'),
('Makeup & Hairstyle', 'Total Look', NULL, 'Bridal look', 400, NULL, NULL, 180, 'Sama 2h makeup + Xumar 1h hair = 3h total. Includes trial makeup');
