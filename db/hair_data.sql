-- ═══════════════════════════════════════════════════════════
--  Link Xumar and Kamila to Hair department
--  Both already exist from Makeup & Hairstyle
-- ═══════════════════════════════════════════════════════════

INSERT INTO technician_departments (technician_code, department)
SELECT technician_code, 'Hair' FROM technicians WHERE name = 'Xumar' LIMIT 1
ON CONFLICT (technician_code, department) DO NOTHING;

INSERT INTO technician_departments (technician_code, department)
SELECT technician_code, 'Hair' FROM technicians WHERE name = 'Kamila' AND surname = '' ORDER BY technician_code DESC LIMIT 1
ON CONFLICT (technician_code, department) DO NOTHING;

-- ═══════════════════════════════════════════════════════════
--  Hair - Haircut
-- ═══════════════════════════════════════════════════════════

INSERT INTO procedures (department, category, subcategory, procedure_name, price, price_max, price_unit, duration_minutes, notes) VALUES
('Hair', 'Haircut', NULL, 'Bangs haircut', 10, 20, NULL, 15, '15 min (Xumar), 30 min (Kamila)'),
('Hair', 'Haircut', NULL, 'Haircut', 50, NULL, NULL, 45, '45 min (Xumar), 1.5h (Kamila). 40 AZN when combined with other procedures'),
('Hair', 'Haircut', NULL, 'Split ends removal one by one', 100, NULL, NULL, 180, '3h. With haircut: 130 AZN. Includes hair ends treatment and cut');

-- ═══════════════════════════════════════════════════════════
--  Hair - Coloring
-- ═══════════════════════════════════════════════════════════

INSERT INTO procedures (department, category, subcategory, procedure_name, price, price_max, price_unit, duration_minutes, notes) VALUES
('Hair', 'Coloring', NULL, 'Root coloring + color refresh', 70, NULL, NULL, 90, '15+45+30 min (Xumar), 2h (Kamila)'),
('Hair', 'Coloring', NULL, 'Root coloring + color refresh (ammonia-free)', 80, NULL, NULL, 90, 'Xumar only'),
('Hair', 'Coloring', NULL, 'Root coloring + color refresh (with lightening)', 100, 120, NULL, 180, '3h both'),
('Hair', 'Coloring', NULL, 'Tone refresh throughout length', 40, 50, NULL, 60, '1h (Xumar), 1.5h (Kamila)'),
('Hair', 'Coloring', NULL, 'Color change throughout length', 100, 120, NULL, 90, '1.5h (Xumar), 2-3h (Kamila)'),
('Hair', 'Coloring', NULL, 'Color change (with lightening)', 150, 200, NULL, 180, '3h both'),
('Hair', 'Coloring', NULL, 'Color wash', 50, 70, NULL, NULL, NULL),
('Hair', 'Coloring', NULL, 'Selective gray hair coloring', 70, 100, NULL, 90, '1.5-2h. Xumar only'),
('Hair', 'Coloring', NULL, 'Balayage technique coloring', 150, 200, NULL, 180, '2-3h (Xumar), 3-6h (Kamila)'),
('Hair', 'Coloring', NULL, 'Shatush technique coloring', 200, 250, NULL, 180, '2-3h (Xumar), 3-6h (Kamila)'),
('Hair', 'Coloring', NULL, 'Ombre technique coloring', 200, 250, NULL, 180, '2-3h (Xumar), 3-6h (Kamila)'),
('Hair', 'Coloring', NULL, 'Airtouch technique coloring', 200, 300, NULL, 180, '2-3h (Xumar), 3-6h (Kamila)'),
('Hair', 'Coloring', NULL, 'Facelight technique coloring', 50, 80, NULL, 90, '1.5h both'),
('Hair', 'Coloring', NULL, 'Gray Hair Blending technique', 300, 500, NULL, 360, '5-7h (Xumar)');

-- ═══════════════════════════════════════════════════════════
--  Hair - Treatment (for hair)
-- ═══════════════════════════════════════════════════════════

INSERT INTO procedures (department, category, subcategory, procedure_name, price, price_max, price_unit, duration_minutes, notes) VALUES
('Hair', 'Treatment', NULL, 'Radiant Repair (Framesi)', 50, 60, NULL, 60, 'Kamila only. For dry and dull hair. 30/40 AZN when combined with coloring'),
('Hair', 'Treatment', NULL, 'Hair Rescue (Alfaparf)', 50, 60, NULL, 60, 'Xumar only. For all hair types'),
('Hair', 'Treatment', NULL, 'Fiber Restructure (Framesi)', 70, 80, NULL, 60, 'Kamila only. For weakened and bleached hair. Reconstructs hair structure. With vaporizer. 40/50 AZN with coloring'),
('Hair', 'Treatment', NULL, 'Hyper Hydration (Alfaparf)', 100, 120, NULL, 60, 'Xumar only. For very dry, thick hair. Repairs damaged hair. With thermostimulation'),
('Hair', 'Treatment', NULL, 'Soft Touch (Estel)', 30, 40, NULL, 60, 'Xumar only. For fine, non-dyed hair'),
('Hair', 'Treatment', NULL, 'Silky Smooth (Alfaparf Milano)', 70, 80, NULL, 60, 'Xumar only. For curly hair, damaged hair');

-- ═══════════════════════════════════════════════════════════
--  Hair - Treatment (for scalp)
-- ═══════════════════════════════════════════════════════════

INSERT INTO procedures (department, category, subcategory, procedure_name, price, price_max, price_unit, duration_minutes, notes) VALUES
('Hair', 'Scalp Treatment', NULL, 'Detox Spa Ritual (Framesi)', 60, NULL, NULL, 60, 'Kamila only. Prevents dandruff, seborrhea, skin irritation'),
('Hair', 'Scalp Treatment', NULL, 'Deep Detox (Alfaparf)', 60, NULL, NULL, 60, 'Xumar only. Prevents dandruff, seborrhea, skin irritation');

-- ═══════════════════════════════════════════════════════════
--  Hair - Therapy (hair loss prevention)
-- ═══════════════════════════════════════════════════════════

INSERT INTO procedures (department, category, subcategory, procedure_name, price, price_max, price_unit, duration_minutes, notes) VALUES
('Hair', 'Therapy', NULL, 'Ozone Therapy', 200, NULL, NULL, 60, 'Xumar only. 5 procedure course: 200 AZN. Only spring and autumn. 10+30+20 min per session'),
('Hair', 'Therapy', NULL, 'Root Revival Therapy', 500, NULL, NULL, 60, 'Kamila only. 12 procedure course: 500 AZN. Each session includes blowdry');

-- ═══════════════════════════════════════════════════════════
--  Hair - Long-lasting texture procedures
-- ═══════════════════════════════════════════════════════════

INSERT INTO procedures (department, category, subcategory, procedure_name, price, price_max, price_unit, duration_minutes, notes) VALUES
('Hair', 'Long-lasting Texture', NULL, 'Keratin straightening', 150, 300, NULL, 210, 'Kamila only. 3-4h. Consultation required'),
('Hair', 'Long-lasting Texture', NULL, 'Permanent curling', 150, 300, NULL, 210, 'Kamila only. 3-4h. Consultation required'),
('Hair', 'Long-lasting Texture', NULL, 'Afro braids', 250, 500, NULL, 420, 'Xumar: 7-8h. Consultation required');
