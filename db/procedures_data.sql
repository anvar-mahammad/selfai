-- Run this AFTER: DELETE FROM procedures;

-- ─── Facial Cleansing ───────────────────────────────────
INSERT INTO procedures (department, category, subcategory, procedure_name, price, price_max, price_unit, duration_minutes, notes) VALUES
('Cosmetology', 'Facial cleansing', NULL, 'Babyface', 90, NULL, NULL, 120, '9 phased complex cleansing with Babor products'),
('Cosmetology', 'Facial cleansing', NULL, 'Hydrafacial', 120, NULL, NULL, 120, '10 phased combi vacuum cleansing with Babor products');

-- ─── Peeling ────────────────────────────────────────────
INSERT INTO procedures (department, category, subcategory, procedure_name, price, price_max, price_unit, duration_minutes, notes) VALUES
('Cosmetology', 'Peeling', NULL, 'Christina Rose de Mer', 100, NULL, NULL, 45, NULL),
('Cosmetology', 'Peeling', NULL, 'Time Code (retinol)', 70, NULL, NULL, 30, NULL),
('Cosmetology', 'Peeling', 'all-season (no peel)', 'Biorepeel', 80, NULL, NULL, 45, NULL),
('Cosmetology', 'Peeling', 'all-season (no peel)', 'Eldermafill PLL', 100, NULL, NULL, 45, NULL),
('Cosmetology', 'Peeling', 'all-season (no peel)', 'PMP', 90, NULL, NULL, 45, NULL),
('Cosmetology', 'Peeling', 'all-season (no peel)', 'PRX T33', 90, NULL, NULL, 45, NULL);

-- ─── Device-based cosmetology ───────────────────────────
INSERT INTO procedures (department, category, subcategory, procedure_name, price, price_max, price_unit, duration_minutes, notes) VALUES
('Cosmetology', 'Device-based cosmetology', NULL, 'Microdermabrasion (diamond peeling)', 50, NULL, NULL, 40, NULL),
('Cosmetology', 'Device-based cosmetology', NULL, 'Microneedling', 60, NULL, NULL, 75, NULL),
('Cosmetology', 'Device-based cosmetology', NULL, 'RF lifting', 50, NULL, NULL, NULL, 'Course-based, every other day');

-- ─── Electrocoagulation ─────────────────────────────────
INSERT INTO procedures (department, category, subcategory, procedure_name, price, price_max, price_unit, duration_minutes, notes) VALUES
('Cosmetology', 'Electrocoagulation', NULL, 'Papilloma removal', 10, NULL, 'per piece', 30, NULL),
('Cosmetology', 'Electrocoagulation', NULL, 'Papilloma removal (intimate area)', 40, NULL, 'per piece', 30, NULL),
('Cosmetology', 'Electrocoagulation', NULL, 'Moles removal', 20, NULL, 'per piece', 30, NULL),
('Cosmetology', 'Electrocoagulation', NULL, 'Xanthelasma removal', 40, 60, NULL, 30, NULL),
('Cosmetology', 'Electrocoagulation', NULL, 'Wen removal', 20, NULL, NULL, 30, NULL);

-- ─── Plazmolifting (PRP) ────────────────────────────────
INSERT INTO procedures (department, category, subcategory, procedure_name, price, price_max, price_unit, duration_minutes, notes) VALUES
('Cosmetology', 'Plazmolifting', NULL, 'MyCell', 110, NULL, NULL, 60, '4 procedure course: 400 AZN'),
('Cosmetology', 'Plazmolifting', NULL, 'T-lab', 70, NULL, NULL, 60, '4 procedure course: 240 AZN');

-- ─── Mesotherapy ────────────────────────────────────────
INSERT INTO procedures (department, category, subcategory, procedure_name, price, price_max, price_unit, duration_minutes, notes) VALUES
('Cosmetology', 'Mesotherapy', 'for hair', 'Dermaheal HL', 70, NULL, NULL, 60, '5 procedure course: 300 AZN'),
('Cosmetology', 'Mesotherapy', 'for hair', 'Mesohyal biotin', 70, NULL, NULL, 60, '5 procedure course: 300 AZN'),
('Cosmetology', 'Mesotherapy', 'for face', 'Dermaheal SR', 60, NULL, NULL, 60, NULL),
('Cosmetology', 'Mesotherapy', 'for face', 'Dermaheal HSR', 80, NULL, NULL, 60, NULL),
('Cosmetology', 'Mesotherapy', 'for face', 'Neofound', 80, NULL, NULL, 60, NULL),
('Cosmetology', 'Mesotherapy', 'for face', 'Skin Repair', 80, NULL, NULL, 60, NULL);

-- ─── Lipolysis ──────────────────────────────────────────
INSERT INTO procedures (department, category, subcategory, procedure_name, price, price_max, price_unit, duration_minutes, notes) VALUES
('Cosmetology', 'Lipolysis', NULL, 'Lipolysis (fat breakdown)', 100, 250, NULL, NULL, 'Areas: second chin, arms, belly, legs');

-- ─── Biorevitalization ──────────────────────────────────
INSERT INTO procedures (department, category, subcategory, procedure_name, price, price_max, price_unit, duration_minutes, notes) VALUES
('Cosmetology', 'Biorevitalization', NULL, 'Aquashine', 170, NULL, NULL, 60, NULL),
('Cosmetology', 'Biorevitalization', NULL, 'Aquashine BR', 170, NULL, NULL, 60, NULL),
('Cosmetology', 'Biorevitalization', NULL, 'Aquashine BTX', 200, NULL, NULL, 60, NULL),
('Cosmetology', 'Biorevitalization', NULL, 'Cytocare 715', 250, NULL, NULL, 60, NULL),
('Cosmetology', 'Biorevitalization', NULL, 'Dives Forte', 230, NULL, NULL, 60, NULL),
('Cosmetology', 'Biorevitalization', NULL, 'Dives Forte 7-V-Lift', 250, NULL, NULL, 60, NULL),
('Cosmetology', 'Biorevitalization', NULL, 'Gemvous', 130, NULL, NULL, 60, NULL),
('Cosmetology', 'Biorevitalization', NULL, 'Hytrosen', 120, NULL, NULL, 60, NULL),
('Cosmetology', 'Biorevitalization', NULL, 'Hyalual 1.1', 160, NULL, NULL, 60, NULL),
('Cosmetology', 'Biorevitalization', NULL, 'Hyalual 1.8', 180, NULL, NULL, 60, NULL),
('Cosmetology', 'Biorevitalization', NULL, 'Hyalual 2.2', 195, NULL, NULL, 60, NULL),
('Cosmetology', 'Biorevitalization', NULL, 'Infini F5', 360, NULL, NULL, 60, NULL),
('Cosmetology', 'Biorevitalization', NULL, 'JeuDerm Crystal PDRN', 120, NULL, NULL, 60, NULL),
('Cosmetology', 'Biorevitalization', NULL, 'Juvederm Volite', 400, NULL, NULL, 60, NULL),
('Cosmetology', 'Biorevitalization', NULL, 'Neauvia Hydro Deluxe', 170, NULL, NULL, 60, NULL),
('Cosmetology', 'Biorevitalization', NULL, 'Novacutan BioPRO', 300, NULL, NULL, 60, NULL),
('Cosmetology', 'Biorevitalization', NULL, 'Profhilo', 300, NULL, NULL, 60, NULL),
('Cosmetology', 'Biorevitalization', NULL, 'Restylane Vital Lite', 240, NULL, NULL, 60, NULL),
('Cosmetology', 'Biorevitalization', NULL, 'Restylane Vital', 280, NULL, NULL, 60, NULL),
('Cosmetology', 'Biorevitalization', NULL, 'Revi Style (2ml)', 280, NULL, NULL, 60, NULL),
('Cosmetology', 'Biorevitalization', NULL, 'Revi Silk (2ml)', 320, NULL, NULL, 60, NULL),
('Cosmetology', 'Biorevitalization', NULL, 'Revi Strong (2ml)', 350, NULL, NULL, 60, NULL),
('Cosmetology', 'Biorevitalization', NULL, 'Sappire', 100, NULL, NULL, 60, NULL),
('Cosmetology', 'Biorevitalization', NULL, 'Teosyal Redensity 1 (1ml)', 150, NULL, NULL, 60, NULL),
('Cosmetology', 'Biorevitalization', NULL, 'Teosyal Redensity 1 (2ml)', 280, NULL, NULL, 60, NULL),
('Cosmetology', 'Biorevitalization', NULL, 'TWAC 2', 250, NULL, NULL, 60, NULL),
('Cosmetology', 'Biorevitalization', NULL, 'TWAC 3', 300, NULL, NULL, 60, NULL),
('Cosmetology', 'Biorevitalization', 'for area around eyes', 'Infini Eyebooster', 240, NULL, NULL, 60, NULL),
('Cosmetology', 'Biorevitalization', 'for area around eyes', 'Revi Eye', 230, NULL, NULL, 60, NULL),
('Cosmetology', 'Biorevitalization', 'for area around eyes', 'TWAC Eyes', 180, NULL, NULL, 60, NULL),
('Cosmetology', 'Biorevitalization', 'for hair', 'Infini Hairmax', 100, NULL, NULL, 60, NULL),
('Cosmetology', 'Biorevitalization', 'collagen stimulating', 'Aesthefill', 900, NULL, NULL, 60, NULL),
('Cosmetology', 'Biorevitalization', 'collagen stimulating', 'Olidia', 750, NULL, NULL, 60, NULL),
('Cosmetology', 'Biorevitalization', 'collagen stimulating', 'Radiesse', 1000, NULL, NULL, 60, NULL),
('Cosmetology', 'Biorevitalization', 'exosome preparations', 'Dives Exosomes (6ml)', 300, NULL, NULL, 60, 'For: pigmentation, scars, stretch marks, hair loss, uneven skin tone'),
('Cosmetology', 'Biorevitalization', 'exosome preparations', 'Simildiet eXos (6ml)', 700, NULL, NULL, 60, 'For: pigmentation, scars, stretch marks, hair loss, uneven skin tone');

-- ─── Contour plastic ────────────────────────────────────
INSERT INTO procedures (department, category, subcategory, procedure_name, price, price_max, price_unit, duration_minutes, notes) VALUES
('Cosmetology', 'Contour plastic', NULL, 'Aessoa Global', 180, NULL, NULL, 60, NULL),
('Cosmetology', 'Contour plastic', NULL, 'Aessoa Deep', 185, NULL, NULL, 60, NULL),
('Cosmetology', 'Contour plastic', NULL, 'Aessoa Ultra', 190, NULL, NULL, 60, NULL),
('Cosmetology', 'Contour plastic', NULL, 'Amalian SF16', 220, NULL, NULL, 60, NULL),
('Cosmetology', 'Contour plastic', NULL, 'Amalian SF20', 230, NULL, NULL, 60, NULL),
('Cosmetology', 'Contour plastic', NULL, 'Amalian SF24', 240, NULL, NULL, 60, NULL),
('Cosmetology', 'Contour plastic', NULL, 'Beads Max', 180, NULL, NULL, 60, NULL),
('Cosmetology', 'Contour plastic', NULL, 'EPTQ', 210, NULL, NULL, 60, NULL),
('Cosmetology', 'Contour plastic', NULL, 'Haderm (2ml)', 300, NULL, NULL, 60, NULL),
('Cosmetology', 'Contour plastic', NULL, 'Infini S', 245, NULL, NULL, 60, NULL),
('Cosmetology', 'Contour plastic', NULL, 'Infini M', 260, NULL, NULL, 60, NULL),
('Cosmetology', 'Contour plastic', NULL, 'Infini L', 280, NULL, NULL, 60, NULL),
('Cosmetology', 'Contour plastic', NULL, 'Juvederm 2', 230, NULL, NULL, 60, NULL),
('Cosmetology', 'Contour plastic', NULL, 'Juvederm 3', 310, NULL, NULL, 60, NULL),
('Cosmetology', 'Contour plastic', NULL, 'Juvederm 4', 310, NULL, NULL, 60, NULL),
('Cosmetology', 'Contour plastic', NULL, 'Juvederm Smile (0.5ml)', 240, NULL, NULL, 60, NULL),
('Cosmetology', 'Contour plastic', NULL, 'Juvederm Volbella', 350, NULL, NULL, 60, NULL),
('Cosmetology', 'Contour plastic', NULL, 'Juvederm Volift', 350, NULL, NULL, 60, NULL),
('Cosmetology', 'Contour plastic', NULL, 'Juvederm Voluma', 350, NULL, NULL, 60, NULL),
('Cosmetology', 'Contour plastic', NULL, 'Mixo', 180, NULL, NULL, 60, NULL),
('Cosmetology', 'Contour plastic', NULL, 'Restylane Vital Lite', 240, NULL, NULL, 60, NULL),
('Cosmetology', 'Contour plastic', NULL, 'Restylane Vital', 280, NULL, NULL, 60, NULL),
('Cosmetology', 'Contour plastic', NULL, 'Restylane Kysse', 330, NULL, NULL, 60, NULL),
('Cosmetology', 'Contour plastic', NULL, 'Restylane Defyne', 330, NULL, NULL, 60, NULL),
('Cosmetology', 'Contour plastic', NULL, 'Restylane Lift', 330, NULL, NULL, 60, NULL),
('Cosmetology', 'Contour plastic', NULL, 'Restylane Voluma', 330, NULL, NULL, 60, NULL),
('Cosmetology', 'Contour plastic', NULL, 'Skinfill Silver', 215, NULL, NULL, 60, NULL),
('Cosmetology', 'Contour plastic', NULL, 'Skinfill Gold', 220, NULL, NULL, 60, NULL),
('Cosmetology', 'Contour plastic', NULL, 'Skinfill Diamond', 230, NULL, NULL, 60, NULL),
('Cosmetology', 'Contour plastic', NULL, 'Stylage S', 245, NULL, NULL, 60, NULL),
('Cosmetology', 'Contour plastic', NULL, 'Stylage M', 270, NULL, NULL, 60, NULL),
('Cosmetology', 'Contour plastic', NULL, 'Stylage L', 280, NULL, NULL, 60, NULL),
('Cosmetology', 'Contour plastic', NULL, 'Stylage XL', 300, NULL, NULL, 60, NULL),
('Cosmetology', 'Contour plastic', NULL, 'Teosyal Redensity 2', 330, NULL, NULL, 60, NULL),
('Cosmetology', 'Contour plastic', NULL, 'Timless', 170, NULL, NULL, 60, NULL);

-- ─── Filler removal ─────────────────────────────────────
INSERT INTO procedures (department, category, subcategory, procedure_name, price, price_max, price_unit, duration_minutes, notes) VALUES
('Cosmetology', 'Filler removal', NULL, 'Filler removal', 50, NULL, 'per zone', 30, NULL);

-- ─── Botulinotherapy ────────────────────────────────────
INSERT INTO procedures (department, category, subcategory, procedure_name, price, price_max, price_unit, duration_minutes, notes) VALUES
('Cosmetology', 'Botulinotherapy', 'mimic wrinkles', 'Botox Allergan', 7, NULL, 'per unit', 30, 'Typical: 12-16u (interference), 20-30u (+ forehead), 30-45u (+ eyes)'),
('Cosmetology', 'Botulinotherapy', 'mimic wrinkles', 'Cunox', 5, NULL, 'per unit', 30, 'Typical: 12-16u (interference), 20-30u (+ forehead), 30-45u (+ eyes)'),
('Cosmetology', 'Botulinotherapy', 'hyperhidrosis', 'Botox Allergan (hyperhidrosis)', 450, NULL, NULL, 60, 'Areas: armpits, hands, feet'),
('Cosmetology', 'Botulinotherapy', 'hyperhidrosis', 'Cunox (hyperhidrosis)', 350, NULL, NULL, 60, 'Areas: armpits, hands, feet');

-- ─── Thread lifting ─────────────────────────────────────
INSERT INTO procedures (department, category, subcategory, procedure_name, price, price_max, price_unit, duration_minutes, notes) VALUES
('Cosmetology', 'Thread lifting', NULL, 'Mono', 7, NULL, 'per unit', 90, NULL),
('Cosmetology', 'Thread lifting', NULL, 'COG', 30, NULL, 'per unit', 90, NULL),
('Cosmetology', 'Thread lifting', NULL, 'COG 6D', 40, NULL, 'per unit', 90, NULL),
('Cosmetology', 'Thread lifting', NULL, 'APTOS', 300, 1500, NULL, 90, NULL),
('Cosmetology', 'Thread lifting', 'liquid threads', 'Derma Shape Active', 270, NULL, NULL, 90, NULL),
('Cosmetology', 'Thread lifting', 'liquid threads', 'Derma Shape Force', 300, NULL, NULL, 90, NULL),
('Cosmetology', 'Thread lifting', NULL, 'Restylane', 330, NULL, NULL, 90, NULL);
