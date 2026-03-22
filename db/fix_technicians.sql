-- ═══════════════════════════════════════════════════════════
--  1. Update ALL existing technician surnames to initial format
-- ═══════════════════════════════════════════════════════════

UPDATE technicians SET surname = 'A.' WHERE name = 'Rena' AND surname = 'Abdullayeva';
UPDATE technicians SET surname = 'N.' WHERE name = 'Natavan' AND surname = 'Namazova';
UPDATE technicians SET surname = 'P.' WHERE name = 'Zumrud' AND surname = 'Pirizada';
UPDATE technicians SET surname = 'T.' WHERE name = 'Shahla' AND surname = 'Teymurzada';
UPDATE technicians SET surname = 'A.' WHERE name = 'Tarana' AND surname = 'Ahmadova';
UPDATE technicians SET surname = 'Y.' WHERE name = 'Ilaha' AND surname = 'Yusifova';
UPDATE technicians SET surname = 'A.' WHERE name = 'Marina' AND surname = 'Aliyeva';

-- Nails technicians (had empty surnames)
UPDATE technicians SET surname = 'D.' WHERE name = 'Camila' AND surname = '';
UPDATE technicians SET surname = 'Q.' WHERE name = 'Ilkana' AND surname = '';
UPDATE technicians SET surname = 'M.' WHERE name = 'Gulmira' AND surname = '';
UPDATE technicians SET surname = 'S.' WHERE name = 'Elnara' AND surname = '';
UPDATE technicians SET surname = 'Z.' WHERE name = 'Nargiz' AND surname = '';
UPDATE technicians SET surname = 'M.' WHERE name = 'Tutu' AND surname = '';
UPDATE technicians SET surname = 'D.' WHERE name = 'Konul' AND surname = '';

-- Brows technicians (had empty surnames)
UPDATE technicians SET surname = 'X.' WHERE name = 'Tora' AND surname = '';
UPDATE technicians SET surname = 'M.' WHERE name = 'Xalida' AND surname = '';
UPDATE technicians SET surname = 'K.' WHERE name = 'Aygul' AND surname = '';
UPDATE technicians SET surname = 'I.' WHERE name = 'Zeynab' AND surname = '';

-- Hair/Makeup technicians (had empty surnames)
UPDATE technicians SET surname = 'Z.' WHERE name = 'Xumar' AND surname = '';

-- Fix existing Sama (Nails) — update to S.
UPDATE technicians SET surname = 'S.' WHERE name = 'Sama' AND surname = '';

-- Fix Aysel (Nails) — update to A.
UPDATE technicians SET surname = 'A.' WHERE name = 'Aysel' AND surname = '';

-- Fix Kamila (Hair/Makeup) — the latest one
UPDATE technicians SET surname = 'M.' WHERE name = 'Kamila' AND surname = ''
  AND technician_code = (SELECT technician_code FROM technicians WHERE name = 'Kamila' AND surname = '' ORDER BY technician_code DESC LIMIT 1);

-- Megasun stays as is
-- UPDATE technicians SET surname = 'Optima 2025' WHERE name = 'Megasun Tower';

-- ═══════════════════════════════════════════════════════════
--  2. Create new technicians
-- ═══════════════════════════════════════════════════════════

-- Tarana Q. (Brows & Lashes) — different from Tarana A. (Laser)
INSERT INTO technicians (name, surname, phone_num) VALUES ('Tarana', 'Q.', 'TBD');

-- Sama Q. (Makeup) — different from Sama S. (Nails)
INSERT INTO technicians (name, surname, phone_num) VALUES ('Sama', 'Q.', 'TBD');

-- ═══════════════════════════════════════════════════════════
--  3. Fix department assignments
-- ═══════════════════════════════════════════════════════════

-- Remove Brows & Lashes from Tarana Ahmadova (now A.)
DELETE FROM technician_departments
WHERE technician_code = (SELECT technician_code FROM technicians WHERE name = 'Tarana' AND surname = 'A.' LIMIT 1)
  AND department = 'Brows & Lashes';

-- Add Brows & Lashes to Tarana Q.
INSERT INTO technician_departments (technician_code, department)
SELECT technician_code, 'Brows & Lashes' FROM technicians WHERE name = 'Tarana' AND surname = 'Q.' LIMIT 1;

-- Add Makeup & Hairstyle to Sama Q.
INSERT INTO technician_departments (technician_code, department)
SELECT technician_code, 'Makeup & Hairstyle' FROM technicians WHERE name = 'Sama' AND surname = 'Q.' LIMIT 1;

-- Remove Makeup & Hairstyle from Sama S. (Nails Sama)
DELETE FROM technician_departments
WHERE technician_code = (SELECT technician_code FROM technicians WHERE name = 'Sama' AND surname = 'S.' LIMIT 1)
  AND department = 'Makeup & Hairstyle';

-- ═══════════════════════════════════════════════════════════
--  4. Working hours for new technicians
-- ═══════════════════════════════════════════════════════════

DO $$
DECLARE
    tc INT;
BEGIN
    -- Tarana Q.
    SELECT technician_code INTO tc FROM technicians WHERE name = 'Tarana' AND surname = 'Q.' LIMIT 1;
    FOR dow IN 0..5 LOOP
        INSERT INTO working_hours (technician_code, day_of_week, start_time, end_time, is_working)
        VALUES (tc, dow, '10:00', '19:00', TRUE)
        ON CONFLICT (technician_code, day_of_week) DO NOTHING;
    END LOOP;
    INSERT INTO working_hours (technician_code, day_of_week, start_time, end_time, is_working)
    VALUES (tc, 6, '10:00', '19:00', TRUE)
    ON CONFLICT (technician_code, day_of_week) DO NOTHING;

    -- Sama Q.
    SELECT technician_code INTO tc FROM technicians WHERE name = 'Sama' AND surname = 'Q.' LIMIT 1;
    FOR dow IN 0..5 LOOP
        INSERT INTO working_hours (technician_code, day_of_week, start_time, end_time, is_working)
        VALUES (tc, dow, '08:00', '18:00', TRUE)
        ON CONFLICT (technician_code, day_of_week) DO NOTHING;
    END LOOP;
    INSERT INTO working_hours (technician_code, day_of_week, start_time, end_time, is_working)
    VALUES (tc, 6, '08:00', '18:00', TRUE)
    ON CONFLICT (technician_code, day_of_week) DO NOTHING;
END $$;

-- ═══════════════════════════════════════════════════════════
--  5. Update technician names in existing reservations
-- ═══════════════════════════════════════════════════════════

UPDATE reservations SET technician_name = t.name || ' ' || t.surname
FROM technicians t WHERE reservations.technician_code = t.technician_code;
