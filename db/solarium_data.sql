-- ═══════════════════════════════════════════════════════════
--  Solarium - Machine as "technician" for scheduling
--  This allows the booking system to track the machine's
--  availability and prevent double-bookings
-- ═══════════════════════════════════════════════════════════

INSERT INTO technicians (name, surname, phone_num)
VALUES ('Megasun Tower', 'Optima 2025', 'N/A - Machine');

-- Link to Solarium department
INSERT INTO technician_departments (technician_code, department)
SELECT technician_code, 'Solarium' FROM technicians WHERE name = 'Megasun Tower' AND surname = 'Optima 2025' LIMIT 1;

-- Working hours (8am - 9pm, Mon-Sat)
DO $$
DECLARE
    tc INT;
BEGIN
    SELECT technician_code INTO tc FROM technicians WHERE name = 'Megasun Tower' LIMIT 1;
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
--  Solarium Procedures
--  Machine: Megasun Tower Optima 2025
-- ═══════════════════════════════════════════════════════════

INSERT INTO procedures (department, category, subcategory, procedure_name, price, price_max, price_unit, duration_minutes, notes) VALUES
('Solarium', 'Solarium', NULL, '5 min session', 10, NULL, NULL, 5, 'Megasun Tower Optima 2025'),
('Solarium', 'Solarium', NULL, '7 min session', 12, NULL, NULL, 7, 'Megasun Tower Optima 2025'),
('Solarium', 'Solarium', NULL, '8 min session', 13, NULL, NULL, 8, 'Megasun Tower Optima 2025'),
('Solarium', 'Solarium', NULL, '10 min session', 15, NULL, NULL, 10, 'Megasun Tower Optima 2025'),
('Solarium', 'Solarium', NULL, '12 min session', 17, NULL, NULL, 12, 'Megasun Tower Optima 2025'),
('Solarium', 'Solarium', NULL, '14 min session', 19, NULL, NULL, 14, 'Megasun Tower Optima 2025'),
('Solarium', 'Solarium', NULL, '15 min session', 20, NULL, NULL, 15, 'Megasun Tower Optima 2025'),
('Solarium', 'Solarium', NULL, '18 min session', 23, NULL, NULL, 18, 'Megasun Tower Optima 2025'),
('Solarium', 'Solarium', NULL, '20 min session', 25, NULL, NULL, 20, 'Megasun Tower Optima 2025'),
('Solarium', 'Solarium', NULL, '22 min session', 27, NULL, NULL, 22, 'Megasun Tower Optima 2025'),
('Solarium', 'Solarium', NULL, '25 min session', 30, NULL, NULL, 25, 'Megasun Tower Optima 2025'),
('Solarium', 'Solarium', 'Combo', '50 min combo', 55, NULL, NULL, 50, 'Megasun Tower Optima 2025'),
('Solarium', 'Solarium', 'Combo', '75 min combo', 75, NULL, NULL, 75, 'Megasun Tower Optima 2025'),
('Solarium', 'Solarium', 'Combo', '100 min combo', 95, NULL, NULL, 100, 'Megasun Tower Optima 2025');
