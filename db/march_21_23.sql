-- ═══════════════════════════════════════════════════════════
--  Helper function for importing reservations
-- ═══════════════════════════════════════════════════════════

CREATE OR REPLACE FUNCTION import_reservation(
    p_date DATE,
    p_time TIME,
    p_client_name VARCHAR,
    p_client_code INT,
    p_procedure_name VARCHAR,
    p_technician_name VARCHAR,
    p_technician_surname VARCHAR,
    p_duration INT DEFAULT 30,
    p_prepayment INT DEFAULT 0,
    p_is_corporate BOOLEAN DEFAULT FALSE,
    p_corporate_name VARCHAR DEFAULT NULL,
    p_is_foreign BOOLEAN DEFAULT FALSE,
    p_is_demanding BOOLEAN DEFAULT FALSE,
    p_is_late BOOLEAN DEFAULT FALSE,
    p_notes TEXT DEFAULT NULL
) RETURNS VOID AS $$
DECLARE
    v_client_code INT;
    v_tech_code INT;
    v_end_time TIME;
    v_tech_full_name VARCHAR;
BEGIN
    IF p_client_code IS NULL OR p_client_code <= 0 THEN RETURN; END IF;

    SELECT client_code INTO v_client_code FROM clients WHERE client_code = p_client_code;
    IF v_client_code IS NULL THEN
        INSERT INTO clients (client_code, name, surname, phone_num, age, birthday, num_reservations, characteristics_flag, num_problems, late_time, is_corporate, corporate_name, is_foreign, is_demanding)
        VALUES (p_client_code, p_client_name, '', 'TBD', 0, NULL, 0, 'Regular', 0, 0, p_is_corporate, p_corporate_name, p_is_foreign, p_is_demanding);
        v_client_code := p_client_code;
    ELSE
        IF p_is_corporate THEN UPDATE clients SET is_corporate = TRUE, corporate_name = p_corporate_name WHERE client_code = v_client_code; END IF;
        IF p_is_foreign THEN UPDATE clients SET is_foreign = TRUE WHERE client_code = v_client_code; END IF;
        IF p_is_demanding THEN UPDATE clients SET is_demanding = TRUE WHERE client_code = v_client_code; END IF;
    END IF;

    SELECT technician_code INTO v_tech_code FROM technicians WHERE name = p_technician_name AND surname = p_technician_surname LIMIT 1;
    IF v_tech_code IS NULL THEN
        RAISE NOTICE 'Tech not found: % %', p_technician_name, p_technician_surname;
        RETURN;
    END IF;

    v_tech_full_name := p_technician_name || ' ' || p_technician_surname;
    v_end_time := p_time + (p_duration || ' minutes')::INTERVAL;

    INSERT INTO reservations (client_code, procedure_name, procedure_code, technician_name, technician_code, date, start_time, end_time, prepayment, is_corporate, corporate_name, is_foreign, is_demanding, is_late, notes)
    VALUES (v_client_code, p_procedure_name, NULL, v_tech_full_name, v_tech_code, p_date, p_time, v_end_time, p_prepayment, p_is_corporate, p_corporate_name, p_is_foreign, p_is_demanding, p_is_late, p_notes);

    UPDATE clients SET num_reservations = num_reservations + 1 WHERE client_code = v_client_code;
END;
$$ LANGUAGE plpgsql;

-- ═══════════════════════════════════════════════════════════
--  MARCH 21 (Saturday) - Altinci
-- ═══════════════════════════════════════════════════════════

-- XumarZ (Hair)
SELECT import_reservation('2026-03-21', '10:00', 'Calala', 6274, 'Haircut', 'Xumar', 'Z.', 45);
SELECT import_reservation('2026-03-21', '10:00', 'Sayad', 6274, 'Haircut', 'Xumar', 'Z.', 45);
SELECT import_reservation('2026-03-21', '11:00', 'Ulker', 4138, 'Hair Rescue (Alfaparf) + Haircut', 'Xumar', 'Z.', 120);
SELECT import_reservation('2026-03-21', '12:00', 'Arzu', 7214, 'Root coloring + color refresh', 'Xumar', 'Z.', 90);
SELECT import_reservation('2026-03-21', '12:15', 'Aygun', 12708, 'Consultation', 'Xumar', 'Z.', 30, 0, FALSE, NULL, FALSE, FALSE, FALSE, 'airtouch dib boya 3 saat 300');
SELECT import_reservation('2026-03-21', '13:30', 'Leyla', 8476, 'Airtouch technique coloring', 'Xumar', 'Z.', 180);
SELECT import_reservation('2026-03-21', '15:00', 'Lala', 1320, 'Bangs haircut', 'Xumar', 'Z.', 15);
SELECT import_reservation('2026-03-21', '16:30', 'Vefa', 12324, 'Ozone Therapy', 'Xumar', 'Z.', 60, 0, TRUE, 'Pasha Bank', FALSE, FALSE, FALSE, 'pb 1106,1152 session 3');
SELECT import_reservation('2026-03-21', '17:00', 'Sariyya', 4772, 'Haircut', 'Xumar', 'Z.', 45);
SELECT import_reservation('2026-03-21', '17:45', 'Gulmayil', 7166, 'Root coloring + color refresh', 'Xumar', 'Z.', 90, 0, TRUE, 'Pasha Bank', FALSE, FALSE, FALSE, 'pb902/1178/1204');
SELECT import_reservation('2026-03-21', '18:00', 'Camila', 10697, 'Straight blowdry', 'Xumar', 'Z.', 30);

-- TaranaQ (Brows & Lashes)
SELECT import_reservation('2026-03-21', '10:00', 'Benovshe', 5010, 'Brow architecture', 'Tarana', 'Q.', 30, 0, FALSE, 'ABB Bank', FALSE, FALSE, FALSE, 'abb');
SELECT import_reservation('2026-03-21', '11:00', 'Sayad', 6274, 'Brow architecture', 'Tarana', 'Q.', 30);
SELECT import_reservation('2026-03-21', '12:00', 'Nesrin', 12696, 'Brow architecture + Face threading', 'Tarana', 'Q.', 60);
SELECT import_reservation('2026-03-21', '13:00', 'Rafiqa', 10977, 'Brow architecture', 'Tarana', 'Q.', 30);
SELECT import_reservation('2026-03-21', '13:30', 'Leyla', 3702, 'Brow architecture', 'Tarana', 'Q.', 30);
SELECT import_reservation('2026-03-21', '14:00', 'Aynur', 7823, 'Brow architecture', 'Tarana', 'Q.', 30);
SELECT import_reservation('2026-03-21', '15:00', 'Xuraman', 8516, 'Brow architecture', 'Tarana', 'Q.', 30);
SELECT import_reservation('2026-03-21', '15:30', 'Guntac', 5765, 'Brow architecture', 'Tarana', 'Q.', 30);
SELECT import_reservation('2026-03-21', '16:00', 'Gulay', 4153, 'Brow architecture', 'Tarana', 'Q.', 30, 0, FALSE, 'ABB Bank');
SELECT import_reservation('2026-03-21', '18:00', 'Kifayet', 5706, 'Brow colouring', 'Tarana', 'Q.', 15, 0, FALSE, NULL, FALSE, FALSE, FALSE, 'hediyye');

-- ToraX (Brows & Lashes)
SELECT import_reservation('2026-03-21', '11:00', 'Madina', 4473, 'Brow architecture + Brow colouring', 'Tora', 'X.', 45, 0, FALSE, NULL, FALSE, FALSE, FALSE, 'hediyye');
SELECT import_reservation('2026-03-21', '12:00', 'Fidan', 7426, 'Brow architecture', 'Tora', 'X.', 30);
SELECT import_reservation('2026-03-21', '12:30', 'Tunzale', 7426, 'Brow architecture', 'Tora', 'X.', 30);
SELECT import_reservation('2026-03-21', '13:00', 'Naila', 5763, 'Brow architecture', 'Tora', 'X.', 30);
SELECT import_reservation('2026-03-21', '13:30', 'Zahra', 7429, 'Brow architecture', 'Tora', 'X.', 30);
SELECT import_reservation('2026-03-21', '14:00', 'Nazrin', 7517, 'Brow architecture + Brow colouring + Brow lamination', 'Tora', 'X.', 60);
SELECT import_reservation('2026-03-21', '15:30', 'Aynur', 7652, 'Brow architecture', 'Tora', 'X.', 30);
SELECT import_reservation('2026-03-21', '16:00', 'Aydan', 5724, 'Brow architecture', 'Tora', 'X.', 30);
SELECT import_reservation('2026-03-21', '16:30', 'Nigar', 12723, 'Brow architecture + Brow lamination', 'Tora', 'X.', 45);
SELECT import_reservation('2026-03-21', '17:00', 'Rahila', NULL, 'Brow correction', 'Tora', 'X.', 20);

-- XalidaM (Brows & Lashes)
SELECT import_reservation('2026-03-21', '10:30', 'Benovshe', 5010, 'Lash extension - 3D volume', 'Xalida', 'M.', 90, 0, FALSE, NULL, FALSE, FALSE, FALSE, 'qash lami');
SELECT import_reservation('2026-03-21', '12:00', 'Sabina', 10673, 'Lash extension correction', 'Xalida', 'M.', 90, 0, FALSE, NULL, FALSE, FALSE, FALSE, '5.3 olub');
SELECT import_reservation('2026-03-21', '12:30', 'Aygun', 12708, 'Lash lamination', 'Xalida', 'M.', 60, 0, TRUE, 'Pasha Bank', FALSE, FALSE, FALSE, 'pb 1212');
SELECT import_reservation('2026-03-21', '13:30', 'Fatima', 4147, 'Lash extension - Classic', 'Xalida', 'M.', 90, 0, FALSE, NULL, FALSE, FALSE, FALSE, 'cox seliqeli hediyye');
SELECT import_reservation('2026-03-21', '15:00', 'Xayala', 12663, 'Lash extension correction', 'Xalida', 'M.', 90, 0, FALSE, NULL, FALSE, FALSE, TRUE, '25 deq gecikdi');
SELECT import_reservation('2026-03-21', '15:30', 'Narmin', 4714, 'Lash extension - 1.5D volume', 'Xalida', 'M.', 90);
SELECT import_reservation('2026-03-21', '17:00', 'Nigar', 12723, 'Lash lamination', 'Xalida', 'M.', 60);
SELECT import_reservation('2026-03-21', '18:30', 'Kifayet', 5706, 'Lash extension - Classic', 'Xalida', 'M.', 90, 50);
SELECT import_reservation('2026-03-21', '20:00', 'Xayala', 12663, 'Lash extension correction', 'Xalida', 'M.', 60, 0, FALSE, NULL, FALSE, FALSE, TRUE, '25 deq gecikdi');

-- AygulK (Brows & Lashes)
SELECT import_reservation('2026-03-21', '12:00', 'Fidan', 6957, 'Lash extension - Classic', 'Aygul', 'K.', 120, 0, FALSE, NULL, FALSE, FALSE, FALSE, '5ci gun');
SELECT import_reservation('2026-03-21', '15:00', 'Gulustan', 5536, 'Lash extension - Classic', 'Aygul', 'K.', 120);

-- RenaA (Cosmetology/Piercing)
SELECT import_reservation('2026-03-21', '11:00', 'Narin', 798, 'Hydrafacial', 'Rena', 'A.', 120);
SELECT import_reservation('2026-03-21', '13:00', 'Fidan', 7190, 'Mesotherapy - Dermaheal HL', 'Rena', 'A.', 60, 0, TRUE, 'Pasha Bank', FALSE, FALSE, FALSE, 'sac mezo pb 1083/1144');
SELECT import_reservation('2026-03-21', '14:00', 'Roya', 3127, 'Lobe (gun)', 'Rena', 'A.', 10, 0, FALSE, NULL, FALSE, FALSE, FALSE, 'usaq pirsing');
SELECT import_reservation('2026-03-21', '15:00', 'Leyla', 6522, 'Hydrafacial', 'Rena', 'A.', 120);

-- IlkanaQ (Nails)
SELECT import_reservation('2026-03-21', '10:00', 'Gulya', 12384, 'Manicure + gel polish coating', 'Ilkana', 'Q.', 90, 0, FALSE, NULL, FALSE, FALSE, FALSE, 'chix yapon manik');
SELECT import_reservation('2026-03-21', '13:00', 'Narin', 798, 'Manicure + polish coating + Paraffin care for hands', 'Ilkana', 'Q.', 60);
SELECT import_reservation('2026-03-21', '14:00', 'Fidan', 6957, 'Manicure + gel polish coating', 'Ilkana', 'Q.', 90, 0, TRUE, 'Pasha Bank', FALSE, FALSE, FALSE, 'berkitme pb1205');
SELECT import_reservation('2026-03-21', '16:00', 'Gunel', 12294, 'Manicure + gel strengthening', 'Ilkana', 'Q.', 90, 0, FALSE, NULL, FALSE, FALSE, FALSE, 'french');

-- GulmiraM (Nails)
SELECT import_reservation('2026-03-21', '10:00', 'Firuza', 7460, 'Manicure + gel polish coating', 'Gulmira', 'M.', 90, 0, FALSE, NULL, FALSE, FALSE, FALSE, 'cix sade manik');
SELECT import_reservation('2026-03-21', '11:30', 'Ulviyye', 9710, 'Manicure + gel strengthening', 'Gulmira', 'M.', 90, 0, FALSE, NULL, FALSE, FALSE, FALSE, '2d berpa');
SELECT import_reservation('2026-03-21', '11:30', 'Jale', 8636, 'Manicure + polish coating', 'Gulmira', 'M.', 30, 0, FALSE, NULL, FALSE, FALSE, FALSE, 'cixarta');
SELECT import_reservation('2026-03-21', '13:00', 'Maryam', 5460, 'Manicure + gel polish coating', 'Gulmira', 'M.', 90, 0, FALSE, NULL, FALSE, FALSE, FALSE, 'vtirka french');
SELECT import_reservation('2026-03-21', '14:30', 'Ruhiyye', 1512, 'Manicure + gel polish coating', 'Gulmira', 'M.', 90, 0, FALSE, NULL, FALSE, FALSE, FALSE, 'berkitme');
SELECT import_reservation('2026-03-21', '16:00', 'Rozalina', 4867, 'Manicure + gel strengthening', 'Gulmira', 'M.', 90, 0, FALSE, NULL, FALSE, FALSE, FALSE, 'ombre');
SELECT import_reservation('2026-03-21', '18:30', 'Turkan', 7712, 'Manicure + polish coating', 'Gulmira', 'M.', 30);
SELECT import_reservation('2026-03-21', '17:30', 'Fatima', 11729, 'Manicure + polish coating', 'Gulmira', 'M.', 30);

-- AyselA (Nails)
SELECT import_reservation('2026-03-21', '09:30', 'Semra', 7654, 'Manicure + polish coating + Spa pedicure', 'Aysel', 'A.', 120, 55);
SELECT import_reservation('2026-03-21', '11:00', 'Nazrin', 4676, 'Manicure + gel strengthening + Spa pedicure + gel polish', 'Aysel', 'A.', 150, 0, FALSE, NULL, FALSE, FALSE, FALSE, 'vtirka 2x');
SELECT import_reservation('2026-03-21', '14:00', 'Aygun', 3006, 'Manicure + gel polish coating', 'Aysel', 'A.', 90, 0, FALSE, NULL, FALSE, FALSE, FALSE, 'berkitme vtirka');
SELECT import_reservation('2026-03-21', '15:30', 'Ulviyye', 3486, 'Manicure + gel polish coating', 'Aysel', 'A.', 90, 0, FALSE, NULL, FALSE, FALSE, FALSE, 'qaynaq vtirka');
SELECT import_reservation('2026-03-21', '17:00', 'Gulustan', 5536, 'Manicure + gel strengthening', 'Aysel', 'A.', 90);
SELECT import_reservation('2026-03-21', '17:00', 'Tutu', 3207, 'Manicure + gel strengthening', 'Aysel', 'A.', 90, 0, FALSE, NULL, FALSE, TRUE, FALSE, 'cox seliqeli ozu ustadir sade manikur');

-- NargizZ (Nails)
SELECT import_reservation('2026-03-21', '11:00', 'Tunzale', 7426, 'Manicure + gel polish coating', 'Nargiz', 'Z.', 90);
SELECT import_reservation('2026-03-21', '12:30', 'Fidan', 7426, 'Manicure + gel polish coating', 'Nargiz', 'Z.', 90);
SELECT import_reservation('2026-03-21', '14:00', 'Ilknura', 10401, 'Manicure + gel polish coating', 'Nargiz', 'Z.', 90, 0, FALSE, NULL, FALSE, FALSE, FALSE, 'berkitme dizayn');
SELECT import_reservation('2026-03-21', '15:30', 'Nargiz', 2776, 'Classic pedicure + polish coating', 'Nargiz', 'Z.', 60, 0, TRUE, 'Pasha Bank', FALSE, FALSE, FALSE, 'pb1063');
SELECT import_reservation('2026-03-21', '16:30', 'Aydan', 5724, 'Manicure + polish coating', 'Nargiz', 'Z.', 30);
SELECT import_reservation('2026-03-21', '17:00', 'Ulker', 11962, 'Spa pedicure + polish coating', 'Nargiz', 'Z.', 60, 0, TRUE, 'Pasha Bank', FALSE, FALSE, FALSE, 'pb1171');

-- KonulD (Nails)
SELECT import_reservation('2026-03-21', '12:00', 'Benovshe', 5010, 'Manicure + gel strengthening', 'Konul', 'D.', 90, 0, FALSE, NULL, FALSE, FALSE, FALSE, 'vtirka pb');
SELECT import_reservation('2026-03-21', '14:00', 'Gul', 12722, 'Manicure + gel strengthening', 'Konul', 'D.', 90);
SELECT import_reservation('2026-03-21', '17:00', 'Xana', 3207, 'Spa pedicure + polish coating', 'Konul', 'D.', 60);

-- ElnaraS (Nails)
SELECT import_reservation('2026-03-21', '11:30', 'Samira', 7635, 'Manicure + gel polish coating', 'Elnara', 'S.', 90, 0, FALSE, NULL, FALSE, FALSE, FALSE, 'berkitme french');
SELECT import_reservation('2026-03-21', '14:00', 'Narmin', 5695, 'Manicure + polish coating', 'Elnara', 'S.', 30);
SELECT import_reservation('2026-03-21', '14:30', 'Nigar', 12723, 'Manicure + polish coating', 'Elnara', 'S.', 30);
SELECT import_reservation('2026-03-21', '15:00', 'Aynur', 7652, 'Manicure + polish coating', 'Elnara', 'S.', 30);
SELECT import_reservation('2026-03-21', '15:30', 'Lala', 1320, 'Manicure + polish coating', 'Elnara', 'S.', 30);
SELECT import_reservation('2026-03-21', '16:00', 'Fidan', 12507, 'Manicure + gel polish coating', 'Elnara', 'S.', 90, 0, FALSE, NULL, FALSE, FALSE, FALSE, 'berkitme');
SELECT import_reservation('2026-03-21', '17:00', 'Farida', 3207, 'Manicure + gel polish coating + Paraffin care for hands + Paraffin care for feet', 'Elnara', 'S.', 120, 0, FALSE, NULL, FALSE, FALSE, FALSE, 'ayaq parafin 20');
SELECT import_reservation('2026-03-21', '18:00', 'Xana', 3207, 'Manicure + polish coating', 'Elnara', 'S.', 30);

-- TutuM (Nails)
SELECT import_reservation('2026-03-21', '12:00', 'Gulya', 12384, 'Pedicure + gel polish coating', 'Tutu', 'M.', 60, 0, FALSE, NULL, FALSE, FALSE, FALSE, 'spa');
SELECT import_reservation('2026-03-21', '14:00', 'Lala', 1320, 'Classic pedicure + polish coating', 'Tutu', 'M.', 60);
SELECT import_reservation('2026-03-21', '14:00', 'Leyli', 1320, 'Classic pedicure + polish coating', 'Tutu', 'M.', 60);
SELECT import_reservation('2026-03-21', '15:00', 'Nigar', 12723, 'Spa pedicure + polish coating', 'Tutu', 'M.', 60);

-- TaranaA (Laser - Candela Alexandrite Women)
SELECT import_reservation('2026-03-21', '09:00', 'Selcan', 1767, 'Full', 'Tarana', 'A.', 60, 70);
SELECT import_reservation('2026-03-21', '10:00', 'Ulviyye', 7980, 'Bikini (top)', 'Tarana', 'A.', 10);
SELECT import_reservation('2026-03-21', '10:00', 'Nazrin', 6402, 'Full', 'Tarana', 'A.', 60, 0, FALSE, NULL, FALSE, FALSE, FALSE, 'uzsuz');
SELECT import_reservation('2026-03-21', '11:00', 'Fidan', 6957, 'Full', 'Tarana', 'A.', 60, 0, TRUE, 'Pasha Bank', FALSE, FALSE, FALSE, 'kureksiz pb1205');
SELECT import_reservation('2026-03-21', '12:00', 'Shafiqa', 6279, 'Full', 'Tarana', 'A.', 60, 0, FALSE, NULL, FALSE, FALSE, FALSE, '1 zimmer');
SELECT import_reservation('2026-03-21', '13:00', 'Elmira', 11736, 'Standard', 'Tarana', 'A.', 50, 0, FALSE, NULL, FALSE, FALSE, FALSE, '1 zimmer');
SELECT import_reservation('2026-03-21', '14:00', 'Zeyneb', 12728, 'Deep bikini', 'Tarana', 'A.', 15, 0, FALSE, NULL, FALSE, FALSE, FALSE, '1 zimmer');
SELECT import_reservation('2026-03-21', '14:12', 'Gulnar', 6255, 'Above the lip + Deep bikini', 'Tarana', 'A.', 20, 0, FALSE, NULL, FALSE, FALSE, FALSE, 'zimmer');
SELECT import_reservation('2026-03-21', '15:00', 'Shahla', 8844, 'Full', 'Tarana', 'A.', 60);
SELECT import_reservation('2026-03-21', '15:24', 'Leyla', 2671, 'Face + Neck + Throat + Armpits', 'Tarana', 'A.', 20);
SELECT import_reservation('2026-03-21', '16:00', 'Ilahe', 4648, 'Full', 'Tarana', 'A.', 60, 0, FALSE, NULL, FALSE, FALSE, FALSE, 'kureksiz');
SELECT import_reservation('2026-03-21', '17:00', 'Ayna', 11188, 'Standard', 'Tarana', 'A.', 50);

-- NatavanN (Laser - Candela Alexandrite Women)
SELECT import_reservation('2026-03-21', '10:00', 'Aysel', 2771, 'Full', 'Natavan', 'N.', 60);
SELECT import_reservation('2026-03-21', '10:00', 'Jale', 8636, 'Full', 'Natavan', 'N.', 60);
SELECT import_reservation('2026-03-21', '11:00', 'Narmin', 8309, 'Standard', 'Natavan', 'N.', 50);
SELECT import_reservation('2026-03-21', '12:00', 'Semra', 12377, 'Full', 'Natavan', 'N.', 60, 0, FALSE, NULL, FALSE, FALSE, FALSE, 'kureksiz 1 zimmer');
SELECT import_reservation('2026-03-21', '13:00', 'Nazrin', 3441, 'Full', 'Natavan', 'N.', 60, 0, FALSE, NULL, FALSE, FALSE, FALSE, '1 zimmer');
SELECT import_reservation('2026-03-21', '14:30', 'Narmin', 5695, 'Face + Deep bikini + Zimmer correction', 'Natavan', 'N.', 20, 0, FALSE, NULL, FALSE, FALSE, FALSE, 'olmadi');
SELECT import_reservation('2026-03-21', '14:30', 'Shahla', 11252, 'Armpits', 'Natavan', 'N.', 10);
SELECT import_reservation('2026-03-21', '15:00', 'Ilknur', 999, 'Standard', 'Natavan', 'N.', 50);
SELECT import_reservation('2026-03-21', '15:30', 'Ilknura', 10401, 'Consultation', 'Natavan', 'N.', 15);
SELECT import_reservation('2026-03-21', '16:00', 'Fatya', 10245, 'Armpits + Belly', 'Natavan', 'N.', 20);
SELECT import_reservation('2026-03-21', '16:15', 'Shefeq', 12442, 'Legs + Arms', 'Natavan', 'N.', 30);
SELECT import_reservation('2026-03-21', '17:00', 'Narmina', 12694, 'Bikini (top) + Legs + Armpits', 'Natavan', 'N.', 30, 0, FALSE, NULL, FALSE, FALSE, FALSE, 'ayaq olmadi');

-- IlahaY (Laser - Alma Soprano Diode Women)
SELECT import_reservation('2026-03-21', '10:00', 'Lala', 7614, 'Full', 'Ilaha', 'Y.', 120);
SELECT import_reservation('2026-03-21', '10:00', 'Nazrin', 6402, 'Chest', 'Ilaha', 'Y.', 15);
SELECT import_reservation('2026-03-21', '10:00', 'Jale', 8636, 'Back + Arms', 'Ilaha', 'Y.', 40, 0, FALSE, NULL, FALSE, FALSE, FALSE, 'boyun bel hediyye');
SELECT import_reservation('2026-03-21', '12:00', 'Nazrin', 11615, 'Full', 'Ilaha', 'Y.', 120);
SELECT import_reservation('2026-03-21', '12:00', 'Semra', 12377, 'Legs', 'Ilaha', 'Y.', 30);
SELECT import_reservation('2026-03-21', '14:00', 'Nazrin', 3441, 'Full', 'Ilaha', 'Y.', 120);
SELECT import_reservation('2026-03-21', '16:00', 'Ilknura', 10401, 'Full', 'Ilaha', 'Y.', 120);
SELECT import_reservation('2026-03-21', '16:00', 'Leyla', 2671, 'Deep bikini', 'Ilaha', 'Y.', 20);

-- ═══════════════════════════════════════════════════════════
--  MARCH 22 (Sunday) - Bazar
-- ═══════════════════════════════════════════════════════════

-- KamilaM (Hair)
SELECT import_reservation('2026-03-22', '11:00', 'Vusala', 12677, 'Haircut', 'Kamila', 'M.', 45);
SELECT import_reservation('2026-03-22', '12:30', 'Jale', 3109, 'Hair treatment + Haircut', 'Kamila', 'M.', 120);

-- TaranaQ (Brows) - BAGLAYIB 16:30
SELECT import_reservation('2026-03-22', '10:00', 'Solmaz', 4918, 'Brow architecture', 'Tarana', 'Q.', 30);
SELECT import_reservation('2026-03-22', '10:30', 'Narmin', 9153, 'Brow architecture', 'Tarana', 'Q.', 30);
SELECT import_reservation('2026-03-22', '11:00', 'Solmaz', 7168, 'Brow architecture', 'Tarana', 'Q.', 30);
SELECT import_reservation('2026-03-22', '12:30', 'Nargiz', 4375, 'Brow architecture', 'Tarana', 'Q.', 30);
SELECT import_reservation('2026-03-22', '13:00', 'Ofeliya', 10565, 'Brow architecture + Face threading', 'Tarana', 'Q.', 60);
SELECT import_reservation('2026-03-22', '14:00', 'Adila', 4939, 'Brow architecture', 'Tarana', 'Q.', 30);
SELECT import_reservation('2026-03-22', '15:00', 'Seadet', 4762, 'Brow architecture', 'Tarana', 'Q.', 30);
SELECT import_reservation('2026-03-22', '15:30', 'Lale', 11461, 'Brow architecture', 'Tarana', 'Q.', 30);
SELECT import_reservation('2026-03-22', '16:00', 'Sovket', 7102, 'Brow architecture', 'Tarana', 'Q.', 30);

-- XalidaM (Brows & Lashes)
SELECT import_reservation('2026-03-22', '10:00', 'Robab', 12726, 'Lash extension - Classic', 'Xalida', 'M.', 90, 0, FALSE, NULL, TRUE);
SELECT import_reservation('2026-03-22', '11:30', 'Aysel', 3090, 'Lash extension - Classic', 'Xalida', 'M.', 90, 0, FALSE, 'ABB Bank');
SELECT import_reservation('2026-03-22', '13:00', 'Narmin', 5027, 'Lash lamination', 'Xalida', 'M.', 60);
SELECT import_reservation('2026-03-22', '14:00', 'Nihal', 4388, 'Lash extension - Classic', 'Xalida', 'M.', 90);
SELECT import_reservation('2026-03-22', '15:30', 'Fidan', 1798, 'Lash extension - Classic', 'Xalida', 'M.', 90);

-- RenaA (Cosmetology) - ACIB
SELECT import_reservation('2026-03-22', '11:00', 'Leyla', 6522, 'Hydrafacial', 'Rena', 'A.', 120);
SELECT import_reservation('2026-03-22', '13:00', 'Fidan', 7190, 'Mesotherapy - Dermaheal HL', 'Rena', 'A.', 60, 0, TRUE, 'Pasha Bank', FALSE, FALSE, FALSE, 'sac mezo pb 1083/1144');
SELECT import_reservation('2026-03-22', '13:30', 'Ulker', 10440, 'Inspection after piercing', 'Rena', 'A.', 20);
SELECT import_reservation('2026-03-22', '14:00', 'Roya', 3127, 'Lobe (gun)', 'Rena', 'A.', 10, 0, FALSE, NULL, FALSE, FALSE, FALSE, 'usaq pirsing');
SELECT import_reservation('2026-03-22', '14:30', 'Vefa', 11935, 'Contour plastic - lip correction', 'Rena', 'A.', 60);
SELECT import_reservation('2026-03-22', '15:00', 'Jamila', 11457, 'Botox Allergan', 'Rena', 'A.', 30);
SELECT import_reservation('2026-03-22', '16:00', 'Yenigul', 12706, 'Biorevitalization + Botox', 'Rena', 'A.', 60);

-- IlkanaQ (Nails)
SELECT import_reservation('2026-03-22', '10:00', 'Blete', 12014, 'Manicure + gel strengthening', 'Ilkana', 'Q.', 90, 0, FALSE, NULL, TRUE);
SELECT import_reservation('2026-03-22', '12:00', 'Robab', 12726, 'Manicure + gel extension (lower forms) + Designs', 'Ilkana', 'Q.', 150, 0, FALSE, NULL, TRUE);
SELECT import_reservation('2026-03-22', '18:30', 'Guler', 12489, 'Manicure + gel strengthening', 'Ilkana', 'Q.', 90, 40);

-- GulmiraM (Nails)
SELECT import_reservation('2026-03-22', '11:30', 'Fatima', 11729, 'Manicure + polish coating', 'Gulmira', 'M.', 30);
SELECT import_reservation('2026-03-22', '12:00', 'Nigar', 2748, 'Manicure + gel strengthening', 'Gulmira', 'M.', 90);
SELECT import_reservation('2026-03-22', '14:00', 'Nigar', 7562, 'Manicure + gel strengthening', 'Gulmira', 'M.', 90);
SELECT import_reservation('2026-03-22', '16:00', 'Nurana', 9089, 'Manicure + gel polish coating', 'Gulmira', 'M.', 90);

-- AyselA (Nails)
SELECT import_reservation('2026-03-22', '09:00', 'Zahira', 12303, 'Manicure + gel polish coating', 'Aysel', 'A.', 90, 35);
SELECT import_reservation('2026-03-22', '10:30', 'Qemer', 9259, 'Manicure + gel strengthening', 'Aysel', 'A.', 90);
SELECT import_reservation('2026-03-22', '12:00', 'Jale', 6539, 'Manicure + gel strengthening + Spa pedicure + gel polish', 'Aysel', 'A.', 150);
SELECT import_reservation('2026-03-22', '15:00', 'Gunay', 7916, 'Manicure + gel polish coating', 'Aysel', 'A.', 90);
SELECT import_reservation('2026-03-22', '16:30', 'Aliya', 5530, 'Manicure + gel strengthening', 'Aysel', 'A.', 90);
SELECT import_reservation('2026-03-22', '18:00', 'Kamala', 11827, 'Manicure + polish coating', 'Aysel', 'A.', 30);

-- NargizZ (Nails) - ACIB
SELECT import_reservation('2026-03-22', '12:00', 'Amina', 980, 'Manicure + gel polish coating', 'Nargiz', 'Z.', 90);
SELECT import_reservation('2026-03-22', '14:00', 'Laman', 10417, 'Manicure + polish coating', 'Nargiz', 'Z.', 30);
SELECT import_reservation('2026-03-22', '15:00', 'Firuza', 8084, 'Manicure + gel strengthening + Spa pedicure + gel polish', 'Nargiz', 'Z.', 150);

-- KonulD (Nails)
SELECT import_reservation('2026-03-22', '12:30', 'Fidan', 5055, 'Manicure + gel polish coating', 'Konul', 'D.', 90);
SELECT import_reservation('2026-03-22', '14:30', 'Nilufer', 12383, 'Manicure + gel strengthening + Pedicure + gel polish', 'Konul', 'D.', 150);

-- ElnaraS (Nails) - BAGLIYIB
SELECT import_reservation('2026-03-22', '14:00', 'Hilal', 7383, 'Manicure + gel polish coating', 'Elnara', 'S.', 90);

-- TutuM (Nails)
SELECT import_reservation('2026-03-22', '14:30', 'Nurana', 9089, 'Spa pedicure + polish coating', 'Tutu', 'M.', 60);

-- ZumrudP (Laser - Candela Women)
SELECT import_reservation('2026-03-22', '12:00', 'Elnara', 9067, 'Full', 'Zumrud', 'P.', 60, 70, FALSE, NULL, FALSE, FALSE, FALSE, '5 azn elave');
SELECT import_reservation('2026-03-22', '14:00', 'Jamila', 11457, 'Full', 'Zumrud', 'P.', 60, 0, FALSE, NULL, FALSE, FALSE, FALSE, 'bikini zimmer');
SELECT import_reservation('2026-03-22', '15:00', 'Lala', 4528, 'Standard', 'Zumrud', 'P.', 50);
SELECT import_reservation('2026-03-22', '15:30', 'Gunel', 10916, 'Face', 'Zumrud', 'P.', 5);
SELECT import_reservation('2026-03-22', '16:00', 'Gulu', 2725, 'Face + Deep bikini', 'Zumrud', 'P.', 15);

-- ShahlaT (Laser - Candela Women)
SELECT import_reservation('2026-03-22', '12:00', 'Fidan', 5055, 'Face + Deep bikini', 'Shahla', 'T.', 15);
SELECT import_reservation('2026-03-22', '13:00', 'Nargiz', 4375, 'Full', 'Shahla', 'T.', 60);
SELECT import_reservation('2026-03-22', '14:00', 'Leman', 6549, 'Standard', 'Shahla', 'T.', 50);
SELECT import_reservation('2026-03-22', '14:30', 'Seadet', 4762, 'Armpits', 'Shahla', 'T.', 10);
SELECT import_reservation('2026-03-22', '15:00', 'Maryam', 9854, 'Standard + Belly', 'Shahla', 'T.', 50);
SELECT import_reservation('2026-03-22', '18:00', 'Fidan', 9718, 'Arms + Deep bikini + Zimmer + Waist', 'Shahla', 'T.', 30);

-- MarinaA (Laser - Alma Soprano Diode Women)
SELECT import_reservation('2026-03-22', '11:00', 'Aida', 9809, 'Full', 'Marina', 'A.', 120);
SELECT import_reservation('2026-03-22', '14:00', 'Dilara', 12733, 'Standard', 'Marina', 'A.', 60);
SELECT import_reservation('2026-03-22', '15:00', 'Ulya', 1569, 'Standard', 'Marina', 'A.', 60);
SELECT import_reservation('2026-03-22', '16:00', 'Gunel', 10916, 'Face', 'Marina', 'A.', 10);

-- ═══════════════════════════════════════════════════════════
--  MARCH 23 (Monday) - Birinci
-- ═══════════════════════════════════════════════════════════

-- XumarZ (Hair)
SELECT import_reservation('2026-03-23', '10:00', 'Ulker', 10440, 'Shatush technique coloring', 'Xumar', 'Z.', 180, 0, TRUE, 'Pasha Bank', FALSE, FALSE, FALSE, 'pb1062');
SELECT import_reservation('2026-03-23', '12:30', 'Leyla', 2671, 'Hairstyle', 'Xumar', 'Z.', 60, 0, FALSE, NULL, FALSE, FALSE, FALSE, 'nisan paket icaze ile');
SELECT import_reservation('2026-03-23', '13:10', 'Aydan', 5724, 'Straight blowdry', 'Xumar', 'Z.', 30);
SELECT import_reservation('2026-03-23', '13:30', 'Naiba', 11314, 'Ozone Therapy', 'Xumar', 'Z.', 60, 40, FALSE, NULL, FALSE, FALSE, FALSE, 'session 1');
SELECT import_reservation('2026-03-23', '14:00', 'Fidan', 12625, 'Curls', 'Xumar', 'Z.', 45, 0, TRUE, 'Pasha Bank', FALSE, FALSE, FALSE, 'pb1040');
SELECT import_reservation('2026-03-23', '14:30', 'Narmin', 9726, 'Ozone Therapy', 'Xumar', 'Z.', 60, 0, FALSE, NULL, FALSE, FALSE, FALSE, 'session 1');
SELECT import_reservation('2026-03-23', '14:40', 'Arzu', 7214, 'Haircut', 'Xumar', 'Z.', 45);
SELECT import_reservation('2026-03-23', '15:00', 'Vefa', 12324, 'Ozone Therapy', 'Xumar', 'Z.', 60, 0, TRUE, 'Pasha Bank', FALSE, FALSE, FALSE, 'pb 1106,1152 session 4');
SELECT import_reservation('2026-03-23', '15:30', 'Aysu', 11675, 'Root coloring + color refresh', 'Xumar', 'Z.', 90);
SELECT import_reservation('2026-03-23', '15:45', 'Aynur', 7652, 'Haircut', 'Xumar', 'Z.', 45);
SELECT import_reservation('2026-03-23', '17:00', 'Narin', 798, 'Balayage technique coloring', 'Xumar', 'Z.', 120, 150);
SELECT import_reservation('2026-03-23', '17:00', 'Aziza', 9936, 'Hair treatment', 'Xumar', 'Z.', 60);

-- SamaQ (Makeup)
SELECT import_reservation('2026-03-23', '10:30', 'Leyla', 2671, 'Makeup', 'Sama', 'Q.', 120, 0, FALSE, NULL, FALSE, FALSE, FALSE, 'nisan paket');
SELECT import_reservation('2026-03-23', '14:45', 'Fidan', 12625, 'Makeup', 'Sama', 'Q.', 120, 0, TRUE, 'Pasha Bank', FALSE, FALSE, FALSE, 'pb1040');

-- TaranaQ (Brows)
SELECT import_reservation('2026-03-23', '10:00', 'Naila', 5763, 'Brow architecture', 'Tarana', 'Q.', 30);
SELECT import_reservation('2026-03-23', '10:30', 'Per', 11763, 'Brow architecture', 'Tarana', 'Q.', 30);
SELECT import_reservation('2026-03-23', '13:30', 'Aziza', 9936, 'Brow architecture', 'Tarana', 'Q.', 30);
SELECT import_reservation('2026-03-23', '16:30', 'Hilale', 7689, 'Brow architecture', 'Tarana', 'Q.', 30);

-- XalidaM (Brows & Lashes)
SELECT import_reservation('2026-03-23', '10:30', 'Naila', 5763, 'Lash extension - Classic', 'Xalida', 'M.', 90);
SELECT import_reservation('2026-03-23', '12:00', 'Aysel', 11972, 'Lash extension - Classic', 'Xalida', 'M.', 90, 0, FALSE, 'ABB Bank');
SELECT import_reservation('2026-03-23', '13:30', 'Mahizar', 9091, 'Lash extension - Classic', 'Xalida', 'M.', 90);
SELECT import_reservation('2026-03-23', '15:00', 'Xadica', 12676, 'Lash lamination', 'Xalida', 'M.', 60);
SELECT import_reservation('2026-03-23', '16:00', 'Zarina', 5308, 'Lash lamination', 'Xalida', 'M.', 60);
SELECT import_reservation('2026-03-23', '17:30', 'Vasile', 6420, 'Lash extension - Classic', 'Xalida', 'M.', 90);

-- AygulK (Brows & Lashes)
SELECT import_reservation('2026-03-23', '12:00', 'Aysel', 11972, 'Lash extension - Classic', 'Aygul', 'K.', 120, 0, FALSE, 'ABB Bank');
SELECT import_reservation('2026-03-23', '14:00', 'Aziza', 9936, 'Lash extension - Classic', 'Aygul', 'K.', 120);

-- IlkanaQ (Nails)
SELECT import_reservation('2026-03-23', '10:00', 'Caitlin', 12717, 'Spa pedicure + gel polish coating', 'Ilkana', 'Q.', 90);
SELECT import_reservation('2026-03-23', '12:00', 'Aytekin', 2276, 'Manicure + gel strengthening', 'Ilkana', 'Q.', 90);
SELECT import_reservation('2026-03-23', '14:00', 'Aysel', 7452, 'Spa pedicure + gel polish coating', 'Ilkana', 'Q.', 90, 0, TRUE, 'Pasha Bank', FALSE, FALSE, FALSE, 'pb1196');
SELECT import_reservation('2026-03-23', '16:00', 'Gunel', 12328, 'Manicure + gel polish coating', 'Ilkana', 'Q.', 90);
SELECT import_reservation('2026-03-23', '18:30', 'Guler', 12489, 'Classic pedicure + polish coating', 'Ilkana', 'Q.', 60, 35);

-- CamilaD (Nails)
SELECT import_reservation('2026-03-23', '10:00', 'Gulay', 9409, 'Manicure + gel strengthening + Classic pedicure + gel polish', 'Camila', 'D.', 180, 0, FALSE, NULL, FALSE, FALSE, FALSE, 'french');
SELECT import_reservation('2026-03-23', '14:00', 'Sabina', 9407, 'Manicure + gel polish coating', 'Camila', 'D.', 90, 0, TRUE, 'Pasha Bank');
SELECT import_reservation('2026-03-23', '15:30', 'Aytac', 4123, 'Manicure + polish coating + Classic pedicure', 'Camila', 'D.', 90);
SELECT import_reservation('2026-03-23', '17:00', 'Zulfiyya', NULL, 'Manicure + gel strengthening', 'Camila', 'D.', 90);

-- AyselA (Nails)
SELECT import_reservation('2026-03-23', '09:00', 'Narmin', 5537, 'Manicure + gel polish coating', 'Aysel', 'A.', 90, 35);
SELECT import_reservation('2026-03-23', '10:30', 'Gunel', 12098, 'Manicure + gel strengthening', 'Aysel', 'A.', 90);
SELECT import_reservation('2026-03-23', '12:00', 'Aysu', 11675, 'Manicure + gel strengthening', 'Aysel', 'A.', 90);
SELECT import_reservation('2026-03-23', '13:30', 'Gular', 2961, 'Pedicure + gel polish coating', 'Aysel', 'A.', 60, 35);
SELECT import_reservation('2026-03-23', '14:30', 'Ilaha', 1911, 'Manicure + polish coating + Spa pedicure', 'Aysel', 'A.', 90);
SELECT import_reservation('2026-03-23', '16:00', 'Nermin', 4570, 'Manicure + gel polish coating', 'Aysel', 'A.', 90);
SELECT import_reservation('2026-03-23', '17:30', 'Narmin', 4714, 'Therapeutic pedicure (difficult heels)', 'Aysel', 'A.', 90);

-- ElnaraS (Nails)
SELECT import_reservation('2026-03-23', '10:00', 'Ashlee', 12717, 'Spa pedicure + gel polish coating', 'Elnara', 'S.', 90);
SELECT import_reservation('2026-03-23', '12:00', 'Aytekin', 2276, 'Manicure + gel strengthening', 'Elnara', 'S.', 90);
SELECT import_reservation('2026-03-23', '14:00', 'Hilal', 7383, 'Manicure + gel polish coating', 'Elnara', 'S.', 90, 36);
SELECT import_reservation('2026-03-23', '15:30', 'Maryam', 9162, 'Manicure + polish coating + Classic pedicure', 'Elnara', 'S.', 90);
SELECT import_reservation('2026-03-23', '17:00', 'Hilale', 7689, 'Spa pedicure + gel polish coating', 'Elnara', 'S.', 90);

-- TaranaA (Laser - Candela Women)
SELECT import_reservation('2026-03-23', '12:00', 'Sofiya', 5791, 'Standard', 'Tarana', 'A.', 50);
SELECT import_reservation('2026-03-23', '14:00', 'Aytekin', 2276, 'Above the lip', 'Tarana', 'A.', 5);
SELECT import_reservation('2026-03-23', '15:00', 'Shahla', 8844, 'Full', 'Tarana', 'A.', 60);
SELECT import_reservation('2026-03-23', '18:00', 'Ulviyye', 12485, 'Full', 'Tarana', 'A.', 60, 0, FALSE, NULL, FALSE, FALSE, FALSE, 'bikini zimmer');

-- NatavanN (Laser - Candela Women)
SELECT import_reservation('2026-03-23', '08:06', 'Narmin', 8309, 'Standard', 'Natavan', 'N.', 50, 0, FALSE, NULL, FALSE, FALSE, FALSE, 'istisna yerinde');
SELECT import_reservation('2026-03-23', '10:00', 'Sabina', 3779, 'Deep bikini + Armpits + Zimmer', 'Natavan', 'N.', 20);
SELECT import_reservation('2026-03-23', '11:00', 'Aygun', 7684, 'Full', 'Natavan', 'N.', 60);
SELECT import_reservation('2026-03-23', '12:00', 'Elif', 3551, 'Full', 'Natavan', 'N.', 60);
SELECT import_reservation('2026-03-23', '16:00', 'Aziza', 9936, 'Standard', 'Natavan', 'N.', 50);

-- IlahaY (Laser - Alma Soprano Diode Women)
SELECT import_reservation('2026-03-23', '11:00', 'Nurtac', 5531, 'Face', 'Ilaha', 'Y.', 15);
SELECT import_reservation('2026-03-23', '12:00', 'Zumrud', 12051, 'Face + Armpits + Neck', 'Ilaha', 'Y.', 30);
SELECT import_reservation('2026-03-23', '14:00', 'Aytac', 4123, 'Standard', 'Ilaha', 'Y.', 60);
