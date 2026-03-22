-- ═══════════════════════════════════════════════════════════
--  Fake clients for testing
-- ═══════════════════════════════════════════════════════════

INSERT INTO clients (name, surname, phone_num, age, birthday, num_reservations, characteristics_flag, num_problems, late_time) VALUES
('Leyla', 'Mammadova', '050-2223344', 28, TO_DATE('12/05/1997', 'DD/MM/YYYY'), 0, 'Regular', 0, 0),
('Gunel', 'Hasanova', '055-3334455', 34, TO_DATE('03/09/1991', 'DD/MM/YYYY'), 0, 'VIP', 0, 0),
('Nigar', 'Aliyeva', '070-4445566', 22, TO_DATE('17/01/2004', 'DD/MM/YYYY'), 0, 'Regular', 0, 0),
('Sabina', 'Huseynova', '050-5556677', 31, TO_DATE('22/11/1994', 'DD/MM/YYYY'), 0, 'Regular', 0, 0),
('Aysel', 'Guliyeva', '055-6667788', 26, TO_DATE('08/03/1999', 'DD/MM/YYYY'), 0, 'VIP', 0, 0),
('Kamila', 'Rzayeva', '070-7778899', 29, TO_DATE('14/07/1996', 'DD/MM/YYYY'), 0, 'Regular', 0, 0),
('Fatima', 'Ibrahimova', '050-8889900', 38, TO_DATE('30/12/1987', 'DD/MM/YYYY'), 0, 'Regular', 0, 0),
('Aynur', 'Karimova', '055-9990011', 25, TO_DATE('05/06/2000', 'DD/MM/YYYY'), 0, 'Regular', 0, 0);

-- ═══════════════════════════════════════════════════════════
--  20 Fake reservations for 25/03/2026
--  Some clients have sequential appointments with different technicians
--  NOTE: Adjust client_code and procedure_code values if needed
--  Run: SELECT client_code, name FROM clients;
--  Run: SELECT technician_code, name FROM technicians;
--  Run: SELECT procedure_code, procedure_name, category FROM procedures WHERE department='Laser Hair Removal' LIMIT 30;
-- ═══════════════════════════════════════════════════════════

-- Get the procedure codes first. These use placeholder codes - 
-- we'll use a DO block to look them up dynamically.

DO $$
DECLARE
    -- Client codes (adjust if different)
    c_leyla INT;
    c_gunel INT;
    c_nigar INT;
    c_sabina INT;
    c_aysel INT;
    c_kamila INT;
    c_fatima INT;
    c_aynur INT;
    -- Technician codes
    t_natavan INT;
    t_zumrud INT;
    t_shahla INT;
    t_ilaha INT;
    t_marina INT;
    -- Procedure codes
    p_code INT;
    the_date DATE := TO_DATE('25/03/2026', 'DD/MM/YYYY');
BEGIN
    -- Look up client codes
    SELECT client_code INTO c_leyla FROM clients WHERE name='Leyla' AND surname='Mammadova' LIMIT 1;
    SELECT client_code INTO c_gunel FROM clients WHERE name='Gunel' AND surname='Hasanova' LIMIT 1;
    SELECT client_code INTO c_nigar FROM clients WHERE name='Nigar' AND surname='Aliyeva' LIMIT 1;
    SELECT client_code INTO c_sabina FROM clients WHERE name='Sabina' AND surname='Huseynova' LIMIT 1;
    SELECT client_code INTO c_aysel FROM clients WHERE name='Aysel' AND surname='Guliyeva' LIMIT 1;
    SELECT client_code INTO c_kamila FROM clients WHERE name='Kamila' AND surname='Rzayeva' LIMIT 1;
    SELECT client_code INTO c_fatima FROM clients WHERE name='Fatima' AND surname='Ibrahimova' LIMIT 1;
    SELECT client_code INTO c_aynur FROM clients WHERE name='Aynur' AND surname='Karimova' LIMIT 1;

    -- Look up technician codes
    SELECT technician_code INTO t_natavan FROM technicians WHERE name='Natavan' LIMIT 1;
    SELECT technician_code INTO t_zumrud FROM technicians WHERE name='Zumrud' LIMIT 1;
    SELECT technician_code INTO t_shahla FROM technicians WHERE name='Shahla' LIMIT 1;
    SELECT technician_code INTO t_ilaha FROM technicians WHERE name='Ilaha' LIMIT 1;
    SELECT technician_code INTO t_marina FROM technicians WHERE name='Marina' LIMIT 1;

    -- ═══════════════════════════════════════════════════════
    -- RESERVATION 1: Leyla - Legs (Candela) with Natavan 08:00-08:25
    -- ═══════════════════════════════════════════════════════
    SELECT procedure_code INTO p_code FROM procedures 
        WHERE department='Laser Hair Removal' AND category='Candela Alexandrite - Women' AND procedure_name='Legs' LIMIT 1;
    INSERT INTO reservations (client_code, procedure_name, procedure_code, technician_name, technician_code, date, start_time, end_time)
    VALUES (c_leyla, 'Legs', p_code, 'Natavan Namazova', t_natavan, the_date, '08:00', '08:25');

    -- RESERVATION 2: Leyla - Armpits (Alma) with Ilaha 08:30-08:40
    -- ** Sequential: Leyla goes from Natavan to Ilaha **
    SELECT procedure_code INTO p_code FROM procedures 
        WHERE department='Laser Hair Removal' AND category='Alma Soprano Diode - Women' AND procedure_name='Armpits' LIMIT 1;
    INSERT INTO reservations (client_code, procedure_name, procedure_code, technician_name, technician_code, date, start_time, end_time)
    VALUES (c_leyla, 'Armpits', p_code, 'Ilaha Yusifova', t_ilaha, the_date, '08:30', '08:40');

    -- RESERVATION 3: Gunel - Standard Combo (Candela) with Zumrud 08:00-08:50
    SELECT procedure_code INTO p_code FROM procedures 
        WHERE department='Laser Hair Removal' AND category='Candela Alexandrite - Women' AND procedure_name='Standard' AND subcategory='Combo' LIMIT 1;
    INSERT INTO reservations (client_code, procedure_name, procedure_code, technician_name, technician_code, date, start_time, end_time)
    VALUES (c_gunel, 'Standard Combo', p_code, 'Zumrud Pirizada', t_zumrud, the_date, '08:00', '08:50');

    -- RESERVATION 4: Gunel - Deep bikini (Alma) with Marina 09:00-09:20
    -- ** Sequential: Gunel goes from Zumrud to Marina **
    SELECT procedure_code INTO p_code FROM procedures 
        WHERE department='Laser Hair Removal' AND category='Alma Soprano Diode - Women' AND procedure_name='Deep bikini' LIMIT 1;
    INSERT INTO reservations (client_code, procedure_name, procedure_code, technician_name, technician_code, date, start_time, end_time)
    VALUES (c_gunel, 'Deep bikini', p_code, 'Marina Aliyeva', t_marina, the_date, '09:00', '09:20');

    -- RESERVATION 5: Nigar - Face (Candela) with Shahla 08:00-08:10
    SELECT procedure_code INTO p_code FROM procedures 
        WHERE department='Laser Hair Removal' AND category='Candela Alexandrite - Women' AND procedure_name='Face' LIMIT 1;
    INSERT INTO reservations (client_code, procedure_name, procedure_code, technician_name, technician_code, date, start_time, end_time)
    VALUES (c_nigar, 'Face', p_code, 'Shahla Teymurzada', t_shahla, the_date, '08:00', '08:10');

    -- RESERVATION 6: Nigar - Armpits (Candela) with Shahla 08:10-08:20
    -- ** Sequential: Nigar stays with Shahla **
    SELECT procedure_code INTO p_code FROM procedures 
        WHERE department='Laser Hair Removal' AND category='Candela Alexandrite - Women' AND procedure_name='Armpits' LIMIT 1;
    INSERT INTO reservations (client_code, procedure_name, procedure_code, technician_name, technician_code, date, start_time, end_time)
    VALUES (c_nigar, 'Armpits', p_code, 'Shahla Teymurzada', t_shahla, the_date, '08:10', '08:20');

    -- RESERVATION 7: Sabina - Full Combo (Alma) with Marina 08:00-10:00
    SELECT procedure_code INTO p_code FROM procedures 
        WHERE department='Laser Hair Removal' AND category='Alma Soprano Diode - Women' AND procedure_name='Full' AND subcategory='Combo' LIMIT 1;
    INSERT INTO reservations (client_code, procedure_name, procedure_code, technician_name, technician_code, date, start_time, end_time)
    VALUES (c_sabina, 'Full Combo', p_code, 'Marina Aliyeva', t_marina, the_date, '08:00', '10:00');

    -- RESERVATION 8: Aysel - Bikini top (Candela) with Natavan 09:00-09:10
    SELECT procedure_code INTO p_code FROM procedures 
        WHERE department='Laser Hair Removal' AND category='Candela Alexandrite - Women' AND procedure_name='Bikini (top)' LIMIT 1;
    INSERT INTO reservations (client_code, procedure_name, procedure_code, technician_name, technician_code, date, start_time, end_time)
    VALUES (c_aysel, 'Bikini (top)', p_code, 'Natavan Namazova', t_natavan, the_date, '09:00', '09:10');

    -- RESERVATION 9: Aysel - Legs (Alma) with Ilaha 09:30-10:00
    -- ** Sequential: Aysel goes from Natavan to Ilaha **
    SELECT procedure_code INTO p_code FROM procedures 
        WHERE department='Laser Hair Removal' AND category='Alma Soprano Diode - Women' AND procedure_name='Legs' LIMIT 1;
    INSERT INTO reservations (client_code, procedure_name, procedure_code, technician_name, technician_code, date, start_time, end_time)
    VALUES (c_aysel, 'Legs', p_code, 'Ilaha Yusifova', t_ilaha, the_date, '09:30', '10:00');

    -- RESERVATION 10: Kamila - Arms (Candela) with Zumrud 09:00-09:15
    SELECT procedure_code INTO p_code FROM procedures 
        WHERE department='Laser Hair Removal' AND category='Candela Alexandrite - Women' AND procedure_name='Arms' LIMIT 1;
    INSERT INTO reservations (client_code, procedure_name, procedure_code, technician_name, technician_code, date, start_time, end_time)
    VALUES (c_kamila, 'Arms', p_code, 'Zumrud Pirizada', t_zumrud, the_date, '09:00', '09:15');

    -- RESERVATION 11: Fatima - Back (Alma) with Ilaha 08:00-08:20
    SELECT procedure_code INTO p_code FROM procedures 
        WHERE department='Laser Hair Removal' AND category='Alma Soprano Diode - Women' AND procedure_name='Back' LIMIT 1;
    INSERT INTO reservations (client_code, procedure_name, procedure_code, technician_name, technician_code, date, start_time, end_time)
    VALUES (c_fatima, 'Back', p_code, 'Ilaha Yusifova', t_ilaha, the_date, '08:00', '08:20');

    -- RESERVATION 12: Fatima - Belly (Alma) with Marina 10:30-10:50
    -- ** Sequential: Fatima goes from Ilaha to Marina later **
    SELECT procedure_code INTO p_code FROM procedures 
        WHERE department='Laser Hair Removal' AND category='Alma Soprano Diode - Women' AND procedure_name='Belly' LIMIT 1;
    INSERT INTO reservations (client_code, procedure_name, procedure_code, technician_name, technician_code, date, start_time, end_time)
    VALUES (c_fatima, 'Belly', p_code, 'Marina Aliyeva', t_marina, the_date, '10:30', '10:50');

    -- RESERVATION 13: Aynur - Deep bikini (Candela) with Shahla 09:00-09:15
    SELECT procedure_code INTO p_code FROM procedures 
        WHERE department='Laser Hair Removal' AND category='Candela Alexandrite - Women' AND procedure_name='Deep bikini' LIMIT 1;
    INSERT INTO reservations (client_code, procedure_name, procedure_code, technician_name, technician_code, date, start_time, end_time)
    VALUES (c_aynur, 'Deep bikini', p_code, 'Shahla Teymurzada', t_shahla, the_date, '09:00', '09:15');

    -- RESERVATION 14: Aynur - Legs half (Candela) with Natavan 09:30-09:45
    -- ** Sequential: Aynur goes from Shahla to Natavan **
    SELECT procedure_code INTO p_code FROM procedures 
        WHERE department='Laser Hair Removal' AND category='Candela Alexandrite - Women' AND procedure_name='Legs (half)' LIMIT 1;
    INSERT INTO reservations (client_code, procedure_name, procedure_code, technician_name, technician_code, date, start_time, end_time)
    VALUES (c_aynur, 'Legs (half)', p_code, 'Natavan Namazova', t_natavan, the_date, '09:30', '09:45');

    -- RESERVATION 15: Kamila - Face, throat (Candela combo) with Shahla 10:00-10:10
    SELECT procedure_code INTO p_code FROM procedures 
        WHERE department='Laser Hair Removal' AND category='Candela Alexandrite - Women' AND procedure_name='Face, throat' AND subcategory='Combo' LIMIT 1;
    INSERT INTO reservations (client_code, procedure_name, procedure_code, technician_name, technician_code, date, start_time, end_time)
    VALUES (c_kamila, 'Face, throat', p_code, 'Shahla Teymurzada', t_shahla, the_date, '10:00', '10:10');

    -- RESERVATION 16: Leyla - Waist (Alma) with Marina 11:00-11:15
    SELECT procedure_code INTO p_code FROM procedures 
        WHERE department='Laser Hair Removal' AND category='Alma Soprano Diode - Women' AND procedure_name='Waist' LIMIT 1;
    INSERT INTO reservations (client_code, procedure_name, procedure_code, technician_name, technician_code, date, start_time, end_time)
    VALUES (c_leyla, 'Waist', p_code, 'Marina Aliyeva', t_marina, the_date, '11:00', '11:15');

    -- RESERVATION 17: Gunel - Chin (Candela) with Natavan 10:00-10:05
    SELECT procedure_code INTO p_code FROM procedures 
        WHERE department='Laser Hair Removal' AND category='Candela Alexandrite - Women' AND procedure_name='Chin' LIMIT 1;
    INSERT INTO reservations (client_code, procedure_name, procedure_code, technician_name, technician_code, date, start_time, end_time)
    VALUES (c_gunel, 'Chin', p_code, 'Natavan Namazova', t_natavan, the_date, '10:00', '10:05');

    -- RESERVATION 18: Sabina - Above the lip (Candela) with Zumrud 10:00-10:05
    SELECT procedure_code INTO p_code FROM procedures 
        WHERE department='Laser Hair Removal' AND category='Candela Alexandrite - Women' AND procedure_name='Above the lip' LIMIT 1;
    INSERT INTO reservations (client_code, procedure_name, procedure_code, technician_name, technician_code, date, start_time, end_time)
    VALUES (c_sabina, 'Above the lip', p_code, 'Zumrud Pirizada', t_zumrud, the_date, '10:00', '10:05');

    -- RESERVATION 19: Nigar - Legs (Alma) with Ilaha 10:00-10:30
    SELECT procedure_code INTO p_code FROM procedures 
        WHERE department='Laser Hair Removal' AND category='Alma Soprano Diode - Women' AND procedure_name='Legs' LIMIT 1;
    INSERT INTO reservations (client_code, procedure_name, procedure_code, technician_name, technician_code, date, start_time, end_time)
    VALUES (c_nigar, 'Legs', p_code, 'Ilaha Yusifova', t_ilaha, the_date, '10:00', '10:30');

    -- RESERVATION 20: Aysel - Neck with shaping (Alma) with Marina 11:30-11:50
    SELECT procedure_code INTO p_code FROM procedures 
        WHERE department='Laser Hair Removal' AND category='Alma Soprano Diode - Women' AND procedure_name='Neck (with shaping)' LIMIT 1;
    INSERT INTO reservations (client_code, procedure_name, procedure_code, technician_name, technician_code, date, start_time, end_time)
    VALUES (c_aysel, 'Neck (with shaping)', p_code, 'Marina Aliyeva', t_marina, the_date, '11:30', '11:50');

    -- Update reservation counts
    UPDATE clients SET num_reservations = (SELECT COUNT(*) FROM reservations WHERE reservations.client_code = clients.client_code);

END $$;
