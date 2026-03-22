-- ═══════════════════════════════════════════════════════════
--  Piercing Department - Dr. Rena
--  She already exists, just link to new department
-- ═══════════════════════════════════════════════════════════

INSERT INTO technician_departments (technician_code, department)
SELECT technician_code, 'Piercing' FROM technicians WHERE name = 'Rena' AND surname = 'Abdullayeva' LIMIT 1
ON CONFLICT (technician_code, department) DO NOTHING;

-- ═══════════════════════════════════════════════════════════
--  Piercing - Gun (standard steel earring included)
-- ═══════════════════════════════════════════════════════════

INSERT INTO procedures (department, category, subcategory, procedure_name, price, price_max, price_unit, duration_minutes, notes) VALUES
('Piercing', 'Piercing - Gun', NULL, 'Lobe (gun)', 15, NULL, NULL, 10, 'Standard steel earring included');

-- ═══════════════════════════════════════════════════════════
--  Piercing - Needle (titanium or steel earring included)
-- ═══════════════════════════════════════════════════════════

INSERT INTO procedures (department, category, subcategory, procedure_name, price, price_max, price_unit, duration_minutes, notes) VALUES
('Piercing', 'Piercing - Needle', NULL, 'Lobe (needle)', 25, NULL, NULL, 20, 'Titanium or steel earring included'),
('Piercing', 'Piercing - Needle', NULL, 'Helix', 35, NULL, NULL, 20, 'Titanium or steel earring included'),
('Piercing', 'Piercing - Needle', NULL, 'Tragus / Rook / Daith / Conch / Forward Helix', 45, NULL, NULL, 20, 'Titanium or steel earring included'),
('Piercing', 'Piercing - Needle', NULL, 'Industrial', 50, NULL, NULL, 20, 'Titanium or steel earring included'),
('Piercing', 'Piercing - Needle', NULL, 'Nose', 40, NULL, NULL, 20, 'Titanium or steel earring included'),
('Piercing', 'Piercing - Needle', NULL, 'Navel', 60, NULL, NULL, 20, 'Titanium or steel earring included');

-- ═══════════════════════════════════════════════════════════
--  Piercing - Aftercare & Extras
-- ═══════════════════════════════════════════════════════════

INSERT INTO procedures (department, category, subcategory, procedure_name, price, price_max, price_unit, duration_minutes, notes) VALUES
('Piercing', 'Piercing - Aftercare', NULL, 'Inspection after piercing', 0, NULL, NULL, 20, 'Free'),
('Piercing', 'Piercing - Aftercare', NULL, 'Care after piercing', 10, NULL, NULL, NULL, NULL),
('Piercing', 'Piercing - Aftercare', NULL, 'Earring removal', 10, NULL, NULL, 20, NULL),
('Piercing', 'Piercing - Aftercare', NULL, 'Earring replacement (own earring)', 10, NULL, NULL, 20, NULL),
('Piercing', 'Piercing - Aftercare', NULL, 'Earring replacement (with earring)', 20, 30, NULL, 20, 'Titanium or steel earring included'),
('Piercing', 'Piercing - Aftercare', NULL, 'Earring purchase', 10, 20, NULL, NULL, 'Titanium or steel');
