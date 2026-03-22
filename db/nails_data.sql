-- ═══════════════════════════════════════════════════════════
--  New Technicians for Nails Department
-- ═══════════════════════════════════════════════════════════

INSERT INTO technicians (name, surname, phone_num) VALUES
('Camila', '', 'TBD'),
('Sama', '', 'TBD'),
('Gulmira', '', 'TBD'),
('Ilkana', '', 'TBD'),
('Elnara', '', 'TBD'),
('Nargiz', '', 'TBD'),
('Tutu', '', 'TBD'),
('Aysel', '', 'TBD'),
('Konul', '', 'TBD');

-- ═══════════════════════════════════════════════════════════
--  Working hours for nail technicians (8am - 9pm, Mon-Sat)
-- ═══════════════════════════════════════════════════════════

DO $$
DECLARE
    tc INT;
BEGIN
    FOR tc IN SELECT technician_code FROM technicians WHERE name IN ('Camila','Sama','Gulmira','Ilkana','Elnara','Nargiz','Tutu','Aysel','Konul') AND surname = ''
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
--  NAILS - Manicure
-- ═══════════════════════════════════════════════════════════

INSERT INTO procedures (department, category, subcategory, procedure_name, price, price_max, price_unit, duration_minutes, notes) VALUES
('Nails', 'Manicure', NULL, 'Manicure + polish coating', 20, NULL, NULL, 30, 'Classic, machine, combi. With removal: 45 min'),
('Nails', 'Manicure', NULL, 'Manicure + polishing', 20, NULL, NULL, 30, 'Classic, machine, combi. Only for simple manicure (no removal)'),
('Nails', 'Manicure', NULL, 'Japanese manicure', 40, NULL, NULL, 90, NULL),
('Nails', 'Manicure', NULL, 'Manicure + gel polish coating (shellac)', 35, NULL, NULL, 90, '2h for Konul'),
('Nails', 'Manicure', NULL, 'Manicure + gel strengthening', 40, NULL, NULL, 90, '2h for Konul'),
('Nails', 'Manicure', NULL, 'Manicure + gel extension (lower forms)', 60, 70, NULL, 120, '60 AZN for size 1, 1.5. 70 AZN for size 2, 3+. 2.5-3h for some technicians'),
('Nails', 'Manicure', NULL, 'Manicure + extension refill', 50, NULL, NULL, 90, '2-2.5h for some technicians'),
('Nails', 'Manicure', NULL, 'Manicure + gel extension (upper forms)', 80, NULL, NULL, 120, 'Arch square, arch, almond, lacoste. Limited technicians'),
('Nails', 'Manicure', NULL, 'Manicure + gel tips extension', 50, NULL, NULL, 150, 'Limited technicians');

-- ═══════════════════════════════════════════════════════════
--  NAILS - Pedicure
-- ═══════════════════════════════════════════════════════════

INSERT INTO procedures (department, category, subcategory, procedure_name, price, price_max, price_unit, duration_minutes, notes) VALUES
('Nails', 'Pedicure', NULL, 'Classic pedicure + polish coating', 25, NULL, NULL, 60, 'Classic, machine, combi. Foam only'),
('Nails', 'Pedicure', NULL, 'Japanese pedicure', 50, NULL, NULL, 90, 'Only Ilkana'),
('Nails', 'Pedicure', NULL, 'Pedicure + gel polish coating (shellac)', 35, NULL, NULL, 60, '1-1.5h depending on technician'),
('Nails', 'Pedicure', NULL, 'Spa pedicure + polish coating', 35, NULL, NULL, 60, 'Scrub, cream, salt, heel cleaning. 1-1.5h'),
('Nails', 'Pedicure', NULL, 'Spa pedicure + gel polish coating (shellac)', 45, NULL, NULL, 90, '1.5-2h depending on technician'),
('Nails', 'Pedicure', NULL, 'Therapeutic pedicure (difficult heels)', 45, NULL, NULL, 90, 'Spa pedicure + heel treatment. 1.5-2h'),
('Nails', 'Pedicure', NULL, 'Therapeutic pedicure (ingrown toenails)', 45, NULL, NULL, 90, 'Spa pedicure + nail removal. 1.5-2h'),
('Nails', 'Pedicure', NULL, 'Therapeutic pedicure + gel polish coating (shellac)', 55, NULL, NULL, 120, '2-2.5h'),
('Nails', 'Pedicure', NULL, 'Therapeutic pedicure (difficult heels + ingrown)', 55, NULL, NULL, 120, '2-2.5h'),
('Nails', 'Pedicure', NULL, 'Therapeutic pedicure (heels + ingrown) + gel polish', 65, NULL, NULL, 150, '2.5h');

-- ═══════════════════════════════════════════════════════════
--  NAILS - Treatment / Care
-- ═══════════════════════════════════════════════════════════

INSERT INTO procedures (department, category, subcategory, procedure_name, price, price_max, price_unit, duration_minutes, notes) VALUES
('Nails', 'Treatment', NULL, 'Paraffin care for hands', 15, NULL, NULL, 30, NULL),
('Nails', 'Treatment', NULL, 'Paraffin care for feet', 30, NULL, NULL, 60, '20 AZN when combined with spa or therapeutic pedicure');

-- ═══════════════════════════════════════════════════════════
--  NAILS - Designs (2 nails)
-- ═══════════════════════════════════════════════════════════

INSERT INTO procedures (department, category, subcategory, procedure_name, price, price_max, price_unit, duration_minutes, notes) VALUES
('Nails', 'Designs', '2 nails', 'Rhinestone / Sticker', 5, NULL, NULL, NULL, NULL),
('Nails', 'Designs', '2 nails', 'Foil / Marble', 5, NULL, NULL, NULL, NULL),
('Nails', 'Designs', '2 nails', 'Drawing / Aquarium', 5, NULL, NULL, NULL, 'Not all technicians'),
('Nails', 'Designs', '2 nails', 'Dry flowers', 5, NULL, NULL, NULL, NULL),
('Nails', 'Designs', '2 nails', '3D design', 10, NULL, NULL, NULL, 'Sculpting. Limited technicians');

-- ═══════════════════════════════════════════════════════════
--  NAILS - Designs (10 nails)
-- ═══════════════════════════════════════════════════════════

INSERT INTO procedures (department, category, subcategory, procedure_name, price, price_max, price_unit, duration_minutes, notes) VALUES
('Nails', 'Designs', '10 nails', 'Ombre / Pearl powder', 5, NULL, NULL, NULL, NULL),
('Nails', 'Designs', '10 nails', 'Cat eye / Stained glass', 5, NULL, NULL, NULL, NULL),
('Nails', 'Designs', '10 nails', 'French / Half moon', 5, NULL, NULL, NULL, NULL),
('Nails', 'Designs', '10 nails', 'Double french', 10, NULL, NULL, NULL, NULL),
('Nails', 'Designs', '10 nails', '3D design', 25, NULL, NULL, NULL, 'Limited technicians');

-- ═══════════════════════════════════════════════════════════
--  NAILS - Others
-- ═══════════════════════════════════════════════════════════

INSERT INTO procedures (department, category, subcategory, procedure_name, price, price_max, price_unit, duration_minutes, notes) VALUES
('Nails', 'Others', NULL, 'Nail recovery', 3, NULL, 'per nail', NULL, '1 nail 3 AZN, 2 nails 6 AZN, 3 nails 9 AZN, 4-5 nails 10 AZN. If more than 5 breaks, full extension recommended'),
('Nails', 'Others', NULL, 'Coating recovery', 5, NULL, 'per nail', NULL, '1 nail 5 AZN, 2-3 nails 10 AZN, 4-5 nails 15 AZN. No tools opened, file set is paid'),
('Nails', 'Others', NULL, 'Ingrown nail removal', 5, NULL, NULL, NULL, NULL),
('Nails', 'Others', NULL, 'Removal of gel polish', 10, NULL, NULL, NULL, '5 AZN when combined with simple manicure'),
('Nails', 'Others', NULL, 'Removal of tips', 15, NULL, NULL, NULL, '10 AZN when combined with simple manicure'),
('Nails', 'Others', NULL, 'Nail trimming', 10, NULL, NULL, NULL, 'File set is paid'),
('Nails', 'Others', NULL, 'Spa procedure (without pedicure)', 25, NULL, NULL, NULL, NULL),
('Nails', 'Others', NULL, 'Plain polish application', 10, NULL, NULL, NULL, NULL),
('Nails', 'Others', NULL, 'Gel polish change', 20, NULL, NULL, NULL, 'Within maximum 5 days');
