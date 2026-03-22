-- ═══════════════════════════════════════════════════════════
--  MARCH 28 (Saturday) - Altinci
-- ═══════════════════════════════════════════════════════════

-- XumarZ (Hair)
SELECT import_reservation('2026-03-28', '11:00', 'Leyla', 8476, 'Straight blowdry', 'Xumar', 'Z.', 30);
SELECT import_reservation('2026-03-28', '13:00', 'Lala', 6618, 'Haircut', 'Xumar', 'Z.', 45);
SELECT import_reservation('2026-03-28', '15:00', 'Jala', 7165, 'Balayage technique coloring', 'Xumar', 'Z.', 180, 0, TRUE, 'Pasha Bank');
SELECT import_reservation('2026-03-28', '17:30', 'Aysu', 9119, 'Haircut', 'Xumar', 'Z.', 45);

-- TaranaQ (Brows) - empty day

-- ToraX (Brows)
SELECT import_reservation('2026-03-28', '11:00', 'Nermin', 9726, 'Brow architecture', 'Tora', 'X.', 30);
SELECT import_reservation('2026-03-28', '12:00', 'Jala', 7165, 'Brow architecture', 'Tora', 'X.', 30, 0, TRUE, 'Pasha Bank');
SELECT import_reservation('2026-03-28', '13:00', 'Xumar', 5017, 'Brow architecture', 'Tora', 'X.', 30);

-- XalidaM (Brows & Lashes)
SELECT import_reservation('2026-03-28', '11:00', 'Hicran', 12163, 'Lash lamination', 'Xalida', 'M.', 60, 0, TRUE, 'Pasha Bank');
SELECT import_reservation('2026-03-28', '12:30', 'Jala', 7165, 'Lash lamination', 'Xalida', 'M.', 60, 0, TRUE, 'Pasha Bank');

-- AygulK (Brows & Lashes)
SELECT import_reservation('2026-03-28', '12:30', 'Jala', 7165, 'Lash lamination', 'Aygul', 'K.', 60, 0, TRUE, 'Pasha Bank');

-- RenaA (Cosmetology/Piercing)
SELECT import_reservation('2026-03-28', '11:00', 'Hafiza', 12636, 'Lobe (needle)', 'Rena', 'A.', 20);
SELECT import_reservation('2026-03-28', '13:00', 'Fidan', 7190, 'Mesotherapy - Dermaheal HL', 'Rena', 'A.', 60, 0, TRUE, 'Pasha Bank', FALSE, FALSE, FALSE, 'sac mezo pb 1083/1144');

-- GulmiraM (Nails)
SELECT import_reservation('2026-03-28', '10:00', 'Vefa', 3651, 'Manicure + gel polish coating', 'Gulmira', 'M.', 90);
SELECT import_reservation('2026-03-28', '12:00', 'Lala', 6618, 'Manicure + gel strengthening', 'Gulmira', 'M.', 90);
SELECT import_reservation('2026-03-28', '13:30', 'Jala', 7165, 'Manicure + gel strengthening', 'Gulmira', 'M.', 90, 0, TRUE, 'Pasha Bank');
SELECT import_reservation('2026-03-28', '15:00', 'Fidan', 5523, 'Manicure + gel polish coating', 'Gulmira', 'M.', 90);

-- AyselA (Nails)
SELECT import_reservation('2026-03-28', '10:00', 'Asmar', 5364, 'Manicure + polish coating', 'Aysel', 'A.', 30);
SELECT import_reservation('2026-03-28', '10:30', 'Narmin', 9810, 'Manicure + gel polish coating', 'Aysel', 'A.', 90);
SELECT import_reservation('2026-03-28', '16:30', 'Natalya', 12058, 'Manicure + gel polish coating', 'Aysel', 'A.', 90);

-- NargizZ (Nails)
SELECT import_reservation('2026-03-28', '11:30', 'Nermin', 9726, 'Manicure + polish coating', 'Nargiz', 'Z.', 30);

-- KonulD (Nails)
SELECT import_reservation('2026-03-28', '11:30', 'Vefa', 3651, 'Pedicure + gel polish coating', 'Konul', 'D.', 60);
SELECT import_reservation('2026-03-28', '13:30', 'Xumar', 5017, 'Manicure + gel polish coating', 'Konul', 'D.', 90);

-- TaranaA (Laser - Candela Women)
SELECT import_reservation('2026-03-28', '12:00', 'Maryam', 2800, 'Deep bikini', 'Tarana', 'A.', 15, 0, FALSE, NULL, FALSE, FALSE, FALSE, 'zimmer');
SELECT import_reservation('2026-03-28', '14:00', 'Fidan', 5523, 'Full', 'Tarana', 'A.', 60);
SELECT import_reservation('2026-03-28', '17:00', 'Rahila', NULL, 'Standard', 'Tarana', 'A.', 50);

-- NatavanN (Laser - Candela Women)
SELECT import_reservation('2026-03-28', '11:30', 'Jala', 7165, 'Face', 'Natavan', 'N.', 10, 0, TRUE, 'Pasha Bank');
SELECT import_reservation('2026-03-28', '12:00', 'Xumar', 5017, 'Full', 'Natavan', 'N.', 60);

-- IlahaY (Laser - Alma Diode Women)
SELECT import_reservation('2026-03-28', '10:00', 'Hafiza', 12636, 'Standard', 'Ilaha', 'Y.', 60);

-- ═══════════════════════════════════════════════════════════
--  MARCH 29 (Sunday) - Bazar
-- ═══════════════════════════════════════════════════════════

-- KamilaM (Hair)
SELECT import_reservation('2026-03-29', '13:30', 'Leman', 4723, 'Haircut', 'Kamila', 'M.', 45);
SELECT import_reservation('2026-03-29', '15:00', 'Sevda', 3746, 'Hair treatment + Haircut', 'Kamila', 'M.', 120);

-- TaranaQ (Brows)
SELECT import_reservation('2026-03-29', '10:00', 'Tamam', 3515, 'Brow architecture', 'Tarana', 'Q.', 30);

-- XalidaM (Brows & Lashes)
SELECT import_reservation('2026-03-29', '13:00', 'Nigar', 5218, 'Lash extension - Classic', 'Xalida', 'M.', 90);

-- GulmiraM (Nails)
SELECT import_reservation('2026-03-29', '10:30', 'Tamam', 3515, 'Manicure + gel strengthening', 'Gulmira', 'M.', 90);
SELECT import_reservation('2026-03-29', '12:00', 'Leman', 4723, 'Manicure + gel polish coating', 'Gulmira', 'M.', 90);
SELECT import_reservation('2026-03-29', '13:30', 'Elena', 11941, 'Manicure + gel polish coating', 'Gulmira', 'M.', 90);
SELECT import_reservation('2026-03-29', '15:00', 'Sabina', 7879, 'Manicure + gel polish coating', 'Gulmira', 'M.', 90);
SELECT import_reservation('2026-03-29', '16:30', 'Sevda', 3746, 'Manicure + gel strengthening', 'Gulmira', 'M.', 90);

-- AyselA (Nails)
SELECT import_reservation('2026-03-29', '12:00', 'Afsana', 5836, 'Manicure + gel polish coating', 'Aysel', 'A.', 90);
SELECT import_reservation('2026-03-29', '13:30', 'Nurana', 8262, 'Manicure + polish coating', 'Aysel', 'A.', 30);
SELECT import_reservation('2026-03-29', '14:00', 'Seadet', 6257, 'Manicure + gel polish coating', 'Aysel', 'A.', 90);
SELECT import_reservation('2026-03-29', '15:30', 'Besti', 9945, 'Manicure + gel strengthening', 'Aysel', 'A.', 90, 0, TRUE, 'Pasha Bank');
SELECT import_reservation('2026-03-29', '17:00', 'Leyla', 7503, 'Spa pedicure + gel polish coating', 'Aysel', 'A.', 90);

-- ElnaraS (Nails)
SELECT import_reservation('2026-03-29', '12:00', 'Leyla', 4723, 'Manicure + gel polish coating', 'Elnara', 'S.', 90);
SELECT import_reservation('2026-03-29', '15:00', 'Aysel', 10527, 'Manicure + polish coating', 'Elnara', 'S.', 30);

-- Solarium
SELECT import_reservation('2026-03-29', '13:30', 'Afsana', 5836, '5 min session', 'Megasun Tower', 'Optima 2025', 7);

-- ZumrudP (Laser - Candela Women)
SELECT import_reservation('2026-03-29', '12:30', 'Ayshe', 12569, 'Face', 'Zumrud', 'P.', 5);
SELECT import_reservation('2026-03-29', '12:40', 'Dinara', 12569, 'Face', 'Zumrud', 'P.', 5);

-- ShahlaT (Laser - Candela Women)
SELECT import_reservation('2026-03-29', '11:00', 'Fatima', 4441, 'Full', 'Shahla', 'T.', 60);

-- ═══════════════════════════════════════════════════════════
--  MARCH 30 (Monday) - Birinci
-- ═══════════════════════════════════════════════════════════

-- XumarZ (Hair)
SELECT import_reservation('2026-03-30', '13:00', 'Sevda', 9855, 'Root coloring + color refresh', 'Xumar', 'Z.', 90);
SELECT import_reservation('2026-03-30', '14:30', 'Narmin', 9726, 'Ozone Therapy', 'Xumar', 'Z.', 60, 0, FALSE, NULL, FALSE, FALSE, FALSE, 'session 4');
SELECT import_reservation('2026-03-30', '16:00', 'Aysel', 2310, 'Haircut', 'Xumar', 'Z.', 45);

-- TaranaQ (Brows)
SELECT import_reservation('2026-03-30', '11:30', 'Narmina', 7464, 'Brow architecture', 'Tarana', 'Q.', 30, 0, TRUE, 'Pasha Bank');

-- CamilaD (Nails)
SELECT import_reservation('2026-03-30', '10:30', 'Kamilla', 10381, 'Manicure + polish coating', 'Camila', 'D.', 30);
SELECT import_reservation('2026-03-30', '15:00', 'Ayten', NULL, 'Manicure + gel strengthening + Classic pedicure', 'Camila', 'D.', 180);

-- AyselA (Nails)
SELECT import_reservation('2026-03-30', '10:30', 'Sabina', 5709, 'Manicure + gel strengthening', 'Aysel', 'A.', 90);
SELECT import_reservation('2026-03-30', '12:00', 'Narmina', 7464, 'Manicure + gel polish coating', 'Aysel', 'A.', 90, 0, TRUE, 'Pasha Bank');

-- ElnaraS (Nails)
SELECT import_reservation('2026-03-30', '16:00', 'Giyafet', 10061, 'Manicure + gel polish coating', 'Elnara', 'S.', 90);

-- TaranaA (Laser - Candela Women)
SELECT import_reservation('2026-03-30', '10:12', 'Kamila', 10381, 'Above the lip', 'Tarana', 'A.', 5);

-- NatavanN (Laser - Candela Women)
SELECT import_reservation('2026-03-30', '14:00', 'Nigar', 6076, 'Full', 'Natavan', 'N.', 60);

-- ═══════════════════════════════════════════════════════════
--  MARCH 31 (Tuesday) - Ikinci
-- ═══════════════════════════════════════════════════════════

-- XumarZ (Hair)
SELECT import_reservation('2026-03-31', '14:00', 'Fidan', 9123, 'Hair treatment', 'Xumar', 'Z.', 60);

-- ToraX (Brows)
SELECT import_reservation('2026-03-31', '13:00', 'Nermin', 9726, 'Brow architecture', 'Tora', 'X.', 30);

-- XalidaM (Brows & Lashes)
SELECT import_reservation('2026-03-31', '12:00', 'Aytac', 4532, 'Lash extension - Classic', 'Xalida', 'M.', 90, 55);

-- RenaA (Cosmetology)
SELECT import_reservation('2026-03-31', '15:00', 'Aytac', 12710, 'Babyface', 'Rena', 'A.', 120);

-- AyselA (Nails)
SELECT import_reservation('2026-03-31', '11:30', 'Vusala', 5504, 'Manicure + gel strengthening', 'Aysel', 'A.', 120);

-- NargizZ (Nails)
SELECT import_reservation('2026-03-31', '13:30', 'Nermin', 9726, 'Manicure + gel polish coating', 'Nargiz', 'Z.', 90);

-- NatavanN (Laser - Candela Women)
SELECT import_reservation('2026-03-31', '15:00', 'Shelale', 5731, 'Full', 'Natavan', 'N.', 60);
