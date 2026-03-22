-- ═══════════════════════════════════════════════════════════
--  New Technicians for Laser Hair Removal
-- ═══════════════════════════════════════════════════════════

INSERT INTO technicians (name, surname, phone_num) VALUES
('Natavan', '', 'TBD'),
('Zumrud', '', 'TBD'),
('Shahla', '', 'TBD'),
('Tarana', '', 'TBD'),
('Ilaha', '', 'TBD'),
('Marina', '', 'TBD');

-- ═══════════════════════════════════════════════════════════
--  Laser Hair Removal - Women - Candela (Alexandrite)
--  Technicians: Natavan, Zumrud, Shahla
-- ═══════════════════════════════════════════════════════════

INSERT INTO procedures (department, category, subcategory, procedure_name, price, price_max, price_unit, duration_minutes, notes) VALUES
('Laser Hair Removal', 'Candela Alexandrite - Women', NULL, 'Above the lip', 5, NULL, NULL, 5, NULL),
('Laser Hair Removal', 'Candela Alexandrite - Women', NULL, 'Whiskers', 5, NULL, NULL, 5, NULL),
('Laser Hair Removal', 'Candela Alexandrite - Women', NULL, 'Chin', 5, NULL, NULL, 5, NULL),
('Laser Hair Removal', 'Candela Alexandrite - Women', NULL, 'Face', 10, NULL, NULL, 10, NULL),
('Laser Hair Removal', 'Candela Alexandrite - Women', NULL, 'Throat', 5, NULL, NULL, 5, NULL),
('Laser Hair Removal', 'Candela Alexandrite - Women', NULL, 'Neck', 5, NULL, NULL, 10, NULL),
('Laser Hair Removal', 'Candela Alexandrite - Women', NULL, 'Neck (with shaping)', 10, NULL, NULL, 10, NULL),
('Laser Hair Removal', 'Candela Alexandrite - Women', NULL, 'Armpits', 8, NULL, NULL, 10, NULL),
('Laser Hair Removal', 'Candela Alexandrite - Women', NULL, 'Fingers', 5, NULL, NULL, 5, NULL),
('Laser Hair Removal', 'Candela Alexandrite - Women', NULL, 'Arms (half)', 15, NULL, NULL, 10, NULL),
('Laser Hair Removal', 'Candela Alexandrite - Women', NULL, 'Arms', 20, NULL, NULL, 15, NULL),
('Laser Hair Removal', 'Candela Alexandrite - Women', NULL, 'Nipple', 5, NULL, NULL, 5, NULL),
('Laser Hair Removal', 'Candela Alexandrite - Women', NULL, 'Chest', 10, NULL, NULL, 10, NULL),
('Laser Hair Removal', 'Candela Alexandrite - Women', NULL, 'Navel', 5, NULL, NULL, 5, NULL),
('Laser Hair Removal', 'Candela Alexandrite - Women', NULL, 'Belly', 10, NULL, NULL, 10, NULL),
('Laser Hair Removal', 'Candela Alexandrite - Women', NULL, 'Back', 15, NULL, NULL, 10, NULL),
('Laser Hair Removal', 'Candela Alexandrite - Women', NULL, 'Waist', 10, NULL, NULL, 10, NULL),
('Laser Hair Removal', 'Candela Alexandrite - Women', NULL, 'Bikini (top)', 15, NULL, NULL, 10, NULL),
('Laser Hair Removal', 'Candela Alexandrite - Women', NULL, 'Deep bikini', 20, NULL, NULL, 15, NULL),
('Laser Hair Removal', 'Candela Alexandrite - Women', NULL, 'Butt', 15, NULL, NULL, 10, NULL),
('Laser Hair Removal', 'Candela Alexandrite - Women', NULL, 'Legs (half)', 20, NULL, NULL, 15, NULL),
('Laser Hair Removal', 'Candela Alexandrite - Women', NULL, 'Legs', 30, NULL, NULL, 25, NULL),
('Laser Hair Removal', 'Candela Alexandrite - Women', 'Combo', 'Face, throat', 12, NULL, NULL, 10, NULL),
('Laser Hair Removal', 'Candela Alexandrite - Women', 'Combo', 'Face, throat, neck', 15, NULL, NULL, 15, NULL),
('Laser Hair Removal', 'Candela Alexandrite - Women', 'Combo', 'Standard', 55, NULL, NULL, 50, 'Legs, arms, armpits, deep bikini, face, throat'),
('Laser Hair Removal', 'Candela Alexandrite - Women', 'Combo', 'Full', 70, NULL, NULL, 60, 'All body areas + face'),
('Laser Hair Removal', 'Candela Alexandrite - Women', 'Extras', 'Correction (1 area)', 5, NULL, 'per area', 10, NULL),
('Laser Hair Removal', 'Candela Alexandrite - Women', 'Extras', 'Hair shortening (1 area)', 5, NULL, 'per area', 5, 'Bikini - not carried out');

-- ═══════════════════════════════════════════════════════════
--  Laser Hair Removal - Women - Alma Soprano (Diode)
--  Technicians: Natavan, Ilaha, Marina
-- ═══════════════════════════════════════════════════════════

INSERT INTO procedures (department, category, subcategory, procedure_name, price, price_max, price_unit, duration_minutes, notes) VALUES
('Laser Hair Removal', 'Alma Soprano Diode - Women', NULL, 'Above the lip', 8, NULL, NULL, 10, NULL),
('Laser Hair Removal', 'Alma Soprano Diode - Women', NULL, 'Whiskers', 8, NULL, NULL, 10, NULL),
('Laser Hair Removal', 'Alma Soprano Diode - Women', NULL, 'Chin', 8, NULL, NULL, 10, NULL),
('Laser Hair Removal', 'Alma Soprano Diode - Women', NULL, 'Face', 15, NULL, NULL, 15, NULL),
('Laser Hair Removal', 'Alma Soprano Diode - Women', NULL, 'Throat', 8, NULL, NULL, 15, NULL),
('Laser Hair Removal', 'Alma Soprano Diode - Women', NULL, 'Neck', 8, NULL, NULL, 15, NULL),
('Laser Hair Removal', 'Alma Soprano Diode - Women', NULL, 'Neck (with shaping)', 15, NULL, NULL, 20, NULL),
('Laser Hair Removal', 'Alma Soprano Diode - Women', NULL, 'Armpits', 12, NULL, NULL, 10, NULL),
('Laser Hair Removal', 'Alma Soprano Diode - Women', NULL, 'Fingers', 8, NULL, NULL, 10, NULL),
('Laser Hair Removal', 'Alma Soprano Diode - Women', NULL, 'Arms (half)', 20, NULL, NULL, 20, NULL),
('Laser Hair Removal', 'Alma Soprano Diode - Women', NULL, 'Arms', 25, NULL, NULL, 30, NULL),
('Laser Hair Removal', 'Alma Soprano Diode - Women', NULL, 'Chest', 15, NULL, NULL, 15, NULL),
('Laser Hair Removal', 'Alma Soprano Diode - Women', NULL, 'Navel', 8, NULL, NULL, 15, NULL),
('Laser Hair Removal', 'Alma Soprano Diode - Women', NULL, 'Belly', 15, NULL, NULL, 20, NULL),
('Laser Hair Removal', 'Alma Soprano Diode - Women', NULL, 'Back', 25, NULL, NULL, 20, NULL),
('Laser Hair Removal', 'Alma Soprano Diode - Women', NULL, 'Waist', 15, NULL, NULL, 15, NULL),
('Laser Hair Removal', 'Alma Soprano Diode - Women', NULL, 'Bikini (top)', 20, NULL, NULL, 15, NULL),
('Laser Hair Removal', 'Alma Soprano Diode - Women', NULL, 'Deep bikini', 25, NULL, NULL, 20, NULL),
('Laser Hair Removal', 'Alma Soprano Diode - Women', NULL, 'Butt', 20, NULL, NULL, 15, NULL),
('Laser Hair Removal', 'Alma Soprano Diode - Women', NULL, 'Legs (half)', 30, NULL, NULL, 20, NULL),
('Laser Hair Removal', 'Alma Soprano Diode - Women', NULL, 'Legs', 40, NULL, NULL, 30, NULL),
('Laser Hair Removal', 'Alma Soprano Diode - Women', 'Combo', 'Standard', 80, NULL, NULL, 60, 'Legs, arms, armpits, deep bikini, face, throat'),
('Laser Hair Removal', 'Alma Soprano Diode - Women', 'Combo', 'Full', 100, NULL, NULL, 120, 'All body areas + face'),
('Laser Hair Removal', 'Alma Soprano Diode - Women', 'Extras', 'Hair shaving (1 area)', 5, NULL, 'per area', 10, 'Face - free');

-- ═══════════════════════════════════════════════════════════
--  Laser Hair Removal - Men - Candela (Alexandrite)
--  Technicians: Natavan, Zumrud
-- ═══════════════════════════════════════════════════════════

INSERT INTO procedures (department, category, subcategory, procedure_name, price, price_max, price_unit, duration_minutes, notes) VALUES
('Laser Hair Removal', 'Candela Alexandrite - Men', NULL, 'Ears', 5, NULL, NULL, 5, NULL),
('Laser Hair Removal', 'Candela Alexandrite - Men', NULL, 'Face', 10, NULL, NULL, 5, NULL),
('Laser Hair Removal', 'Candela Alexandrite - Men', NULL, 'Throat', 10, NULL, NULL, 10, NULL),
('Laser Hair Removal', 'Candela Alexandrite - Men', NULL, 'Neck', 10, NULL, NULL, 10, NULL),
('Laser Hair Removal', 'Candela Alexandrite - Men', NULL, 'Chest', 20, NULL, NULL, 20, NULL),
('Laser Hair Removal', 'Candela Alexandrite - Men', NULL, 'Belly', 20, NULL, NULL, 20, NULL),
('Laser Hair Removal', 'Candela Alexandrite - Men', NULL, 'Back', 20, NULL, NULL, 20, NULL),
('Laser Hair Removal', 'Candela Alexandrite - Men', NULL, 'Waist', 10, NULL, NULL, 15, NULL),
('Laser Hair Removal', 'Candela Alexandrite - Men', NULL, 'Armpits', 10, NULL, NULL, 10, NULL),
('Laser Hair Removal', 'Candela Alexandrite - Men', NULL, 'Arms (half)', 20, NULL, NULL, 20, NULL),
('Laser Hair Removal', 'Candela Alexandrite - Men', NULL, 'Arms', 30, NULL, NULL, 30, NULL),
('Laser Hair Removal', 'Candela Alexandrite - Men', NULL, 'Legs (half)', 40, NULL, NULL, 20, NULL),
('Laser Hair Removal', 'Candela Alexandrite - Men', NULL, 'Legs', 60, NULL, NULL, 30, NULL),
('Laser Hair Removal', 'Candela Alexandrite - Men', NULL, 'Upper body', 90, NULL, NULL, 60, NULL),
('Laser Hair Removal', 'Candela Alexandrite - Men', NULL, 'Body', 120, NULL, NULL, 90, NULL),
('Laser Hair Removal', 'Candela Alexandrite - Men', 'Extras', 'Correction (1 area)', 5, NULL, 'per area', 10, NULL),
('Laser Hair Removal', 'Candela Alexandrite - Men', 'Extras', 'Hair shortening (1 area)', 5, NULL, 'per area', 5, NULL);

-- ═══════════════════════════════════════════════════════════
--  Laser Hair Removal - Men - Alma Soprano (Diode)
--  Technicians: Natavan, Ilaha, Marina
-- ═══════════════════════════════════════════════════════════

INSERT INTO procedures (department, category, subcategory, procedure_name, price, price_max, price_unit, duration_minutes, notes) VALUES
('Laser Hair Removal', 'Alma Soprano Diode - Men', NULL, 'Throat', 15, NULL, NULL, 10, NULL),
('Laser Hair Removal', 'Alma Soprano Diode - Men', NULL, 'Neck', 15, NULL, NULL, 10, NULL),
('Laser Hair Removal', 'Alma Soprano Diode - Men', NULL, 'Cheeks', 10, NULL, NULL, 5, NULL),
('Laser Hair Removal', 'Alma Soprano Diode - Men', NULL, 'Chest', 30, NULL, NULL, 20, NULL),
('Laser Hair Removal', 'Alma Soprano Diode - Men', NULL, 'Belly', 30, NULL, NULL, 20, NULL),
('Laser Hair Removal', 'Alma Soprano Diode - Men', NULL, 'Back', 30, NULL, NULL, 20, NULL),
('Laser Hair Removal', 'Alma Soprano Diode - Men', NULL, 'Waist', 20, NULL, NULL, 15, NULL),
('Laser Hair Removal', 'Alma Soprano Diode - Men', NULL, 'Armpits', 10, NULL, NULL, 10, NULL),
('Laser Hair Removal', 'Alma Soprano Diode - Men', NULL, 'Arms (half)', 30, NULL, NULL, 20, NULL),
('Laser Hair Removal', 'Alma Soprano Diode - Men', NULL, 'Arms', 40, NULL, NULL, 30, NULL),
('Laser Hair Removal', 'Alma Soprano Diode - Men', NULL, 'Legs (half)', 50, NULL, NULL, 20, NULL),
('Laser Hair Removal', 'Alma Soprano Diode - Men', NULL, 'Legs', 80, NULL, NULL, 30, NULL),
('Laser Hair Removal', 'Alma Soprano Diode - Men', NULL, 'Upper body', 120, NULL, NULL, 60, NULL),
('Laser Hair Removal', 'Alma Soprano Diode - Men', NULL, 'Body', 150, NULL, NULL, 90, NULL),
('Laser Hair Removal', 'Alma Soprano Diode - Men', 'Extras', 'Correction (1 area)', 5, NULL, 'per area', 10, NULL),
('Laser Hair Removal', 'Alma Soprano Diode - Men', 'Extras', 'Hair shaving (1 area)', 5, NULL, 'per area', 5, NULL);

-- ═══════════════════════════════════════════════════════════
--  Zimmer (body cooling add-on) - applies to all laser
-- ═══════════════════════════════════════════════════════════

INSERT INTO procedures (department, category, subcategory, procedure_name, price, price_max, price_unit, duration_minutes, notes) VALUES
('Laser Hair Removal', 'Candela Alexandrite - Women', 'Extras', 'Zimmer cooling (1 area)', 5, NULL, NULL, 0, NULL),
('Laser Hair Removal', 'Candela Alexandrite - Women', 'Extras', 'Zimmer cooling (2-3 areas)', 10, NULL, NULL, 0, NULL),
('Laser Hair Removal', 'Candela Alexandrite - Women', 'Extras', 'Zimmer cooling (4-5 areas)', 15, NULL, NULL, 0, NULL),
('Laser Hair Removal', 'Candela Alexandrite - Women', 'Extras', 'Zimmer cooling (6+ areas)', 20, NULL, NULL, 0, NULL);

-- ═══════════════════════════════════════════════════════════
--  Working hours for new technicians (8am - 9pm, Mon-Sat)
--  Adjust technician_codes based on your auto-increment
-- ═══════════════════════════════════════════════════════════
-- First check codes: SELECT technician_code, name FROM technicians;
-- Then run below with correct codes. Assuming codes 2-7:

DO $$
DECLARE
    tc INT;
BEGIN
    FOR tc IN SELECT technician_code FROM technicians WHERE name IN ('Natavan','Zumrud','Shahla','Tarana','Ilaha','Marina')
    LOOP
        FOR dow IN 0..5 LOOP
            INSERT INTO working_hours (technician_code, day_of_week, start_time, end_time, is_working)
            VALUES (tc, dow, '08:00', '21:00', TRUE)
            ON CONFLICT (technician_code, day_of_week) DO NOTHING;
        END LOOP;
        -- Sunday off
        INSERT INTO working_hours (technician_code, day_of_week, start_time, end_time, is_working)
        VALUES (tc, 6, '08:00', '21:00', FALSE)
        ON CONFLICT (technician_code, day_of_week) DO NOTHING;
    END LOOP;
END $$;
