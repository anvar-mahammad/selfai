-- ═══════════════════════════════════════════════════════════
--  Fix NULL procedure_codes on imported reservations
--  Maps procedure_name to the procedures table
-- ═══════════════════════════════════════════════════════════

-- Hair procedures
UPDATE reservations SET procedure_code = (SELECT procedure_code FROM procedures WHERE procedure_name = 'Haircut' AND department = 'Hair' LIMIT 1) WHERE procedure_name LIKE '%Haircut%' AND procedure_code IS NULL;
UPDATE reservations SET procedure_code = (SELECT procedure_code FROM procedures WHERE procedure_name = 'Bangs haircut' AND department = 'Hair' LIMIT 1) WHERE procedure_name LIKE '%Bangs%' AND procedure_code IS NULL;
UPDATE reservations SET procedure_code = (SELECT procedure_code FROM procedures WHERE procedure_name = 'Split ends removal one by one' AND department = 'Hair' LIMIT 1) WHERE procedure_name LIKE '%Split ends%' AND procedure_code IS NULL;
UPDATE reservations SET procedure_code = (SELECT procedure_code FROM procedures WHERE procedure_name = 'Root coloring + color refresh' AND department = 'Hair' LIMIT 1) WHERE procedure_name LIKE 'Root coloring%' AND procedure_name NOT LIKE '%ammonia%' AND procedure_name NOT LIKE '%lightening%' AND procedure_code IS NULL;
UPDATE reservations SET procedure_code = (SELECT procedure_code FROM procedures WHERE procedure_name = 'Root coloring + color refresh (ammonia-free)' AND department = 'Hair' LIMIT 1) WHERE procedure_name LIKE '%ammonia%' AND procedure_code IS NULL;
UPDATE reservations SET procedure_code = (SELECT procedure_code FROM procedures WHERE procedure_name = 'Root coloring + color refresh (with lightening)' AND department = 'Hair' LIMIT 1) WHERE procedure_name LIKE '%lightening%' AND procedure_code IS NULL;
UPDATE reservations SET procedure_code = (SELECT procedure_code FROM procedures WHERE procedure_name = 'Tone refresh throughout length' AND department = 'Hair' LIMIT 1) WHERE procedure_name LIKE '%Tone refresh%' AND procedure_code IS NULL;
UPDATE reservations SET procedure_code = (SELECT procedure_code FROM procedures WHERE procedure_name = 'Color change throughout length' AND department = 'Hair' LIMIT 1) WHERE procedure_name LIKE 'Color change%' AND procedure_name NOT LIKE '%lightening%' AND procedure_code IS NULL;
UPDATE reservations SET procedure_code = (SELECT procedure_code FROM procedures WHERE procedure_name = 'Straight blowdry' AND department = 'Makeup & Hairstyle' LIMIT 1) WHERE procedure_name = 'Straight blowdry' AND procedure_code IS NULL;
UPDATE reservations SET procedure_code = (SELECT procedure_code FROM procedures WHERE procedure_name = 'Airy blowdry' AND department = 'Makeup & Hairstyle' LIMIT 1) WHERE procedure_name = 'Airy blowdry' AND procedure_code IS NULL;
UPDATE reservations SET procedure_code = (SELECT procedure_code FROM procedures WHERE procedure_name = 'Curls' AND department = 'Makeup & Hairstyle' LIMIT 1) WHERE procedure_name = 'Curls' AND procedure_code IS NULL;
UPDATE reservations SET procedure_code = (SELECT procedure_code FROM procedures WHERE procedure_name = 'Hollywood curls' AND department = 'Makeup & Hairstyle' LIMIT 1) WHERE procedure_name = 'Hollywood curls' AND procedure_code IS NULL;
UPDATE reservations SET procedure_code = (SELECT procedure_code FROM procedures WHERE procedure_name = 'Hairstyle' AND department = 'Makeup & Hairstyle' LIMIT 1) WHERE procedure_name = 'Hairstyle' AND procedure_code IS NULL;
UPDATE reservations SET procedure_code = (SELECT procedure_code FROM procedures WHERE procedure_name = 'Airtouch technique coloring' AND department = 'Hair' LIMIT 1) WHERE procedure_name LIKE '%Airtouch%' AND procedure_code IS NULL;
UPDATE reservations SET procedure_code = (SELECT procedure_code FROM procedures WHERE procedure_name = 'Balayage technique coloring' AND department = 'Hair' LIMIT 1) WHERE procedure_name LIKE '%Balayage%' AND procedure_code IS NULL;
UPDATE reservations SET procedure_code = (SELECT procedure_code FROM procedures WHERE procedure_name = 'Shatush technique coloring' AND department = 'Hair' LIMIT 1) WHERE procedure_name LIKE '%Shatush%' AND procedure_code IS NULL;
UPDATE reservations SET procedure_code = (SELECT procedure_code FROM procedures WHERE procedure_name = 'Ozone Therapy' AND department = 'Hair' LIMIT 1) WHERE procedure_name LIKE '%Ozone%' AND procedure_code IS NULL;
UPDATE reservations SET procedure_code = (SELECT procedure_code FROM procedures WHERE procedure_name = 'Hair Rescue (Alfaparf)' AND department = 'Hair' LIMIT 1) WHERE procedure_name LIKE '%Hair Rescue%' AND procedure_code IS NULL;
UPDATE reservations SET procedure_code = (SELECT procedure_code FROM procedures WHERE procedure_name = 'Deep Detox (Alfaparf)' AND department = 'Hair' LIMIT 1) WHERE procedure_name LIKE '%Deep Detox%' AND procedure_code IS NULL;
UPDATE reservations SET procedure_code = (SELECT procedure_code FROM procedures WHERE procedure_name = 'Radiant Repair (Framesi)' AND department = 'Hair' LIMIT 1) WHERE procedure_name LIKE '%Radiant Repair%' AND procedure_code IS NULL;
UPDATE reservations SET procedure_code = (SELECT procedure_code FROM procedures WHERE procedure_name = 'Fiber Restructure (Framesi)' AND department = 'Hair' LIMIT 1) WHERE procedure_name LIKE '%Fiber Restructure%' AND procedure_code IS NULL;
UPDATE reservations SET procedure_code = (SELECT procedure_code FROM procedures WHERE procedure_name = 'Keratin straightening' AND department = 'Hair' LIMIT 1) WHERE procedure_name LIKE '%Keratin%' AND procedure_code IS NULL;

-- Makeup
UPDATE reservations SET procedure_code = (SELECT procedure_code FROM procedures WHERE procedure_name = 'Makeup' AND department = 'Makeup & Hairstyle' LIMIT 1) WHERE procedure_name = 'Makeup' AND procedure_code IS NULL;
UPDATE reservations SET procedure_code = (SELECT procedure_code FROM procedures WHERE procedure_name = 'Eye makeup' AND department = 'Makeup & Hairstyle' LIMIT 1) WHERE procedure_name = 'Eye makeup' AND procedure_code IS NULL;

-- Brows & Lashes
UPDATE reservations SET procedure_code = (SELECT procedure_code FROM procedures WHERE procedure_name = 'Brow architecture' AND department = 'Brows & Lashes' LIMIT 1) WHERE procedure_name LIKE 'Brow architecture%' AND procedure_code IS NULL;
UPDATE reservations SET procedure_code = (SELECT procedure_code FROM procedures WHERE procedure_name = 'Brow colouring' AND department = 'Brows & Lashes' LIMIT 1) WHERE procedure_name LIKE 'Brow colouring%' AND procedure_name NOT LIKE '%lightening%' AND procedure_code IS NULL;
UPDATE reservations SET procedure_code = (SELECT procedure_code FROM procedures WHERE procedure_name = 'Brow colouring (with lightening)' AND department = 'Brows & Lashes' LIMIT 1) WHERE procedure_name LIKE '%Brow colouring%lightening%' AND procedure_code IS NULL;
UPDATE reservations SET procedure_code = (SELECT procedure_code FROM procedures WHERE procedure_name = 'Brow lamination' AND department = 'Brows & Lashes' LIMIT 1) WHERE procedure_name LIKE '%Brow lamination%' AND procedure_code IS NULL;
UPDATE reservations SET procedure_code = (SELECT procedure_code FROM procedures WHERE procedure_name = 'Correction (within 10-14 days)' AND department = 'Brows & Lashes' LIMIT 1) WHERE procedure_name LIKE '%Brow correction%' AND procedure_code IS NULL;
UPDATE reservations SET procedure_code = (SELECT procedure_code FROM procedures WHERE procedure_name = 'Muslim brow architecture' AND department = 'Brows & Lashes' LIMIT 1) WHERE procedure_name LIKE '%Muslim%' AND procedure_code IS NULL;
UPDATE reservations SET procedure_code = (SELECT procedure_code FROM procedures WHERE procedure_name = 'Lash lamination' AND department = 'Brows & Lashes' LIMIT 1) WHERE procedure_name = 'Lash lamination' AND procedure_code IS NULL;
UPDATE reservations SET procedure_code = (SELECT procedure_code FROM procedures WHERE procedure_name = 'Lash alignment' AND department = 'Brows & Lashes' LIMIT 1) WHERE procedure_name = 'Lash alignment' AND procedure_code IS NULL;
UPDATE reservations SET procedure_code = (SELECT procedure_code FROM procedures WHERE procedure_name = 'Lash care' AND department = 'Brows & Lashes' LIMIT 1) WHERE procedure_name = 'Lash care' AND procedure_code IS NULL;
UPDATE reservations SET procedure_code = (SELECT procedure_code FROM procedures WHERE procedure_name = 'Classic' AND department = 'Brows & Lashes' LIMIT 1) WHERE procedure_name LIKE 'Lash extension - Classic%' AND procedure_code IS NULL;
UPDATE reservations SET procedure_code = (SELECT procedure_code FROM procedures WHERE procedure_name = '1.5D volume' AND department = 'Brows & Lashes' LIMIT 1) WHERE procedure_name LIKE '%1.5D%' AND procedure_code IS NULL;
UPDATE reservations SET procedure_code = (SELECT procedure_code FROM procedures WHERE procedure_name = '2D volume' AND department = 'Brows & Lashes' LIMIT 1) WHERE procedure_name LIKE '%2D volume%' AND procedure_code IS NULL;
UPDATE reservations SET procedure_code = (SELECT procedure_code FROM procedures WHERE procedure_name = '2.5D volume' AND department = 'Brows & Lashes' LIMIT 1) WHERE procedure_name LIKE '%2.5D%' AND procedure_code IS NULL;
UPDATE reservations SET procedure_code = (SELECT procedure_code FROM procedures WHERE procedure_name = '3D volume' AND department = 'Brows & Lashes' LIMIT 1) WHERE procedure_name LIKE '%3D volume%' AND procedure_code IS NULL;
UPDATE reservations SET procedure_code = (SELECT procedure_code FROM procedures WHERE procedure_name = 'Removal of extension' AND department = 'Brows & Lashes' LIMIT 1) WHERE procedure_name LIKE '%Removal of extension%' AND procedure_code IS NULL;
UPDATE reservations SET procedure_code = (SELECT procedure_code FROM procedures WHERE procedure_name = 'Above the lip' AND department = 'Brows & Lashes' LIMIT 1) WHERE procedure_name = 'Above the lip' AND procedure_code IS NULL;
UPDATE reservations SET procedure_code = (SELECT procedure_code FROM procedures WHERE procedure_name = 'Chin' AND department = 'Brows & Lashes' LIMIT 1) WHERE procedure_name = 'Chin' AND procedure_code IS NULL;
UPDATE reservations SET procedure_code = (SELECT procedure_code FROM procedures WHERE procedure_name = 'Face' AND department = 'Brows & Lashes' LIMIT 1) WHERE procedure_name = 'Face threading' AND procedure_code IS NULL;

-- Nails
UPDATE reservations SET procedure_code = (SELECT procedure_code FROM procedures WHERE procedure_name = 'Manicure + gel polish coating (shellac)' AND department = 'Nails' LIMIT 1) WHERE procedure_name LIKE 'Manicure + gel polish%' AND procedure_code IS NULL;
UPDATE reservations SET procedure_code = (SELECT procedure_code FROM procedures WHERE procedure_name = 'Manicure + gel strengthening' AND department = 'Nails' LIMIT 1) WHERE procedure_name LIKE 'Manicure + gel strength%' AND procedure_code IS NULL;
UPDATE reservations SET procedure_code = (SELECT procedure_code FROM procedures WHERE procedure_name = 'Manicure + polish coating' AND department = 'Nails' LIMIT 1) WHERE procedure_name LIKE 'Manicure + polish%' AND procedure_code IS NULL;
UPDATE reservations SET procedure_code = (SELECT procedure_code FROM procedures WHERE procedure_name = 'Manicure + gel extension (lower forms)' AND department = 'Nails' LIMIT 1) WHERE procedure_name LIKE '%gel extension (lower%' AND procedure_code IS NULL;
UPDATE reservations SET procedure_code = (SELECT procedure_code FROM procedures WHERE procedure_name = 'Manicure + gel extension (upper forms)' AND department = 'Nails' LIMIT 1) WHERE procedure_name LIKE '%gel extension (upper%' AND procedure_code IS NULL;
UPDATE reservations SET procedure_code = (SELECT procedure_code FROM procedures WHERE procedure_name = 'Manicure + gel tips extension' AND department = 'Nails' LIMIT 1) WHERE procedure_name LIKE '%gel tips%' AND procedure_code IS NULL;
UPDATE reservations SET procedure_code = (SELECT procedure_code FROM procedures WHERE procedure_name = 'Manicure + extension refill' AND department = 'Nails' LIMIT 1) WHERE procedure_name LIKE '%extension refill%' AND procedure_code IS NULL;
UPDATE reservations SET procedure_code = (SELECT procedure_code FROM procedures WHERE procedure_name = 'Japanese manicure' AND department = 'Nails' LIMIT 1) WHERE procedure_name LIKE '%Japanese manicure%' AND procedure_code IS NULL;
UPDATE reservations SET procedure_code = (SELECT procedure_code FROM procedures WHERE procedure_name = 'Classic pedicure + polish coating' AND department = 'Nails' LIMIT 1) WHERE procedure_name LIKE 'Classic pedicure%' AND procedure_code IS NULL;
UPDATE reservations SET procedure_code = (SELECT procedure_code FROM procedures WHERE procedure_name = 'Pedicure + gel polish coating (shellac)' AND department = 'Nails' LIMIT 1) WHERE procedure_name LIKE 'Pedicure + gel polish%' AND procedure_code IS NULL;
UPDATE reservations SET procedure_code = (SELECT procedure_code FROM procedures WHERE procedure_name = 'Spa pedicure + polish coating' AND department = 'Nails' LIMIT 1) WHERE procedure_name LIKE 'Spa pedicure + polish%' AND procedure_code IS NULL;
UPDATE reservations SET procedure_code = (SELECT procedure_code FROM procedures WHERE procedure_name = 'Spa pedicure + gel polish coating (shellac)' AND department = 'Nails' LIMIT 1) WHERE procedure_name LIKE 'Spa pedicure + gel polish%' AND procedure_code IS NULL;
UPDATE reservations SET procedure_code = (SELECT procedure_code FROM procedures WHERE procedure_name = 'Therapeutic pedicure (difficult heels)' AND department = 'Nails' LIMIT 1) WHERE procedure_name LIKE 'Therapeutic pedicure%heels%' AND procedure_code IS NULL;
UPDATE reservations SET procedure_code = (SELECT procedure_code FROM procedures WHERE procedure_name = 'Therapeutic pedicure (ingrown toenails)' AND department = 'Nails' LIMIT 1) WHERE procedure_name LIKE 'Therapeutic pedicure%ingrown%' AND procedure_code IS NULL;
UPDATE reservations SET procedure_code = (SELECT procedure_code FROM procedures WHERE procedure_name = 'Japanese pedicure' AND department = 'Nails' LIMIT 1) WHERE procedure_name LIKE '%Japanese pedicure%' AND procedure_code IS NULL;
UPDATE reservations SET procedure_code = (SELECT procedure_code FROM procedures WHERE procedure_name = 'Paraffin care for hands' AND department = 'Nails' LIMIT 1) WHERE procedure_name LIKE '%Paraffin care for hands%' AND procedure_code IS NULL;
UPDATE reservations SET procedure_code = (SELECT procedure_code FROM procedures WHERE procedure_name = 'Paraffin care for feet' AND department = 'Nails' LIMIT 1) WHERE procedure_name LIKE '%Paraffin care for feet%' AND procedure_code IS NULL;
UPDATE reservations SET procedure_code = (SELECT procedure_code FROM procedures WHERE procedure_name = 'Removal of gel polish' AND department = 'Nails' LIMIT 1) WHERE procedure_name LIKE '%Removal of gel%' AND procedure_code IS NULL;
UPDATE reservations SET procedure_code = (SELECT procedure_code FROM procedures WHERE procedure_name = 'Nail recovery' AND department = 'Nails' LIMIT 1) WHERE procedure_name LIKE '%Nail recovery%' AND procedure_code IS NULL;

-- Cosmetology
UPDATE reservations SET procedure_code = (SELECT procedure_code FROM procedures WHERE procedure_name = 'Hydrafacial' AND department = 'Cosmetology' LIMIT 1) WHERE procedure_name LIKE '%Hydrafacial%' AND procedure_code IS NULL;
UPDATE reservations SET procedure_code = (SELECT procedure_code FROM procedures WHERE procedure_name = 'Babyface' AND department = 'Cosmetology' LIMIT 1) WHERE procedure_name LIKE '%Babyface%' AND procedure_code IS NULL;
UPDATE reservations SET procedure_code = (SELECT procedure_code FROM procedures WHERE procedure_name = 'Botox Allergan' AND department = 'Cosmetology' AND subcategory = 'mimic wrinkles' LIMIT 1) WHERE procedure_name LIKE '%Botox%' AND procedure_code IS NULL;
UPDATE reservations SET procedure_code = (SELECT procedure_code FROM procedures WHERE procedure_name = 'MyCell' AND department = 'Cosmetology' LIMIT 1) WHERE procedure_name LIKE '%Plazmolifting%MyCell%' AND procedure_code IS NULL;
UPDATE reservations SET procedure_code = (SELECT procedure_code FROM procedures WHERE procedure_name = 'T-lab' AND department = 'Cosmetology' LIMIT 1) WHERE procedure_name LIKE '%Plazmolifting%T-lab%' AND procedure_code IS NULL;
UPDATE reservations SET procedure_code = (SELECT procedure_code FROM procedures WHERE procedure_name = 'Dermaheal HL' AND department = 'Cosmetology' LIMIT 1) WHERE procedure_name LIKE '%Mesotherapy%Dermaheal HL%' AND procedure_code IS NULL;
UPDATE reservations SET procedure_code = (SELECT procedure_code FROM procedures WHERE procedure_name = 'Microdermabrasion (diamond peeling)' AND department = 'Cosmetology' LIMIT 1) WHERE procedure_name LIKE '%Microdermabrasion%' AND procedure_code IS NULL;
UPDATE reservations SET procedure_code = (SELECT procedure_code FROM procedures WHERE procedure_name = 'Microneedling' AND department = 'Cosmetology' LIMIT 1) WHERE procedure_name LIKE '%Microneedling%' AND procedure_code IS NULL;
UPDATE reservations SET procedure_code = (SELECT procedure_code FROM procedures WHERE procedure_name = 'RF lifting' AND department = 'Cosmetology' LIMIT 1) WHERE procedure_name LIKE '%RF lifting%' AND procedure_code IS NULL;

-- Piercing
UPDATE reservations SET procedure_code = (SELECT procedure_code FROM procedures WHERE procedure_name = 'Lobe (gun)' AND department = 'Piercing' LIMIT 1) WHERE procedure_name LIKE '%Lobe (gun)%' AND procedure_code IS NULL;
UPDATE reservations SET procedure_code = (SELECT procedure_code FROM procedures WHERE procedure_name = 'Lobe (needle)' AND department = 'Piercing' LIMIT 1) WHERE procedure_name LIKE '%Lobe (needle)%' AND procedure_code IS NULL;
UPDATE reservations SET procedure_code = (SELECT procedure_code FROM procedures WHERE procedure_name = 'Nose' AND department = 'Piercing' LIMIT 1) WHERE procedure_name LIKE '%Nose piercing%' AND procedure_code IS NULL;
UPDATE reservations SET procedure_code = (SELECT procedure_code FROM procedures WHERE procedure_name = 'Inspection after piercing' AND department = 'Piercing' LIMIT 1) WHERE procedure_name LIKE '%Inspection%piercing%' AND procedure_code IS NULL;
UPDATE reservations SET procedure_code = (SELECT procedure_code FROM procedures WHERE procedure_name = 'Earring replacement (own earring)' AND department = 'Piercing' LIMIT 1) WHERE procedure_name LIKE '%Earring replacement%' AND procedure_code IS NULL;

-- Laser - Candela Women (technicians: Zumrud, Shahla, Tarana A., Natavan)
UPDATE reservations r SET procedure_code = (SELECT procedure_code FROM procedures WHERE procedure_name = 'Full' AND category = 'Candela Alexandrite - Women' LIMIT 1)
WHERE r.procedure_name = 'Full' AND r.procedure_code IS NULL
AND r.technician_code IN (SELECT technician_code FROM technicians WHERE (name = 'Zumrud') OR (name = 'Shahla') OR (name = 'Tarana' AND surname = 'A.') OR (name = 'Natavan'));

UPDATE reservations r SET procedure_code = (SELECT procedure_code FROM procedures WHERE procedure_name = 'Standard' AND category = 'Candela Alexandrite - Women' LIMIT 1)
WHERE r.procedure_name = 'Standard' AND r.procedure_code IS NULL
AND r.technician_code IN (SELECT technician_code FROM technicians WHERE (name = 'Zumrud') OR (name = 'Shahla') OR (name = 'Tarana' AND surname = 'A.') OR (name = 'Natavan'));

UPDATE reservations r SET procedure_code = (SELECT procedure_code FROM procedures WHERE procedure_name = 'Face' AND category = 'Candela Alexandrite - Women' LIMIT 1)
WHERE r.procedure_name = 'Face' AND r.procedure_code IS NULL
AND r.technician_code IN (SELECT technician_code FROM technicians WHERE (name = 'Zumrud') OR (name = 'Shahla') OR (name = 'Tarana' AND surname = 'A.') OR (name = 'Natavan'));

UPDATE reservations r SET procedure_code = (SELECT procedure_code FROM procedures WHERE procedure_name = 'Armpits' AND category = 'Candela Alexandrite - Women' LIMIT 1)
WHERE r.procedure_name LIKE '%Armpits%' AND r.procedure_code IS NULL
AND r.technician_code IN (SELECT technician_code FROM technicians WHERE (name = 'Zumrud') OR (name = 'Shahla') OR (name = 'Tarana' AND surname = 'A.') OR (name = 'Natavan'));

UPDATE reservations r SET procedure_code = (SELECT procedure_code FROM procedures WHERE procedure_name = 'Deep bikini' AND category = 'Candela Alexandrite - Women' LIMIT 1)
WHERE r.procedure_name LIKE '%Deep bikini%' AND r.procedure_code IS NULL
AND r.technician_code IN (SELECT technician_code FROM technicians WHERE (name = 'Zumrud') OR (name = 'Shahla') OR (name = 'Tarana' AND surname = 'A.') OR (name = 'Natavan'));

UPDATE reservations r SET procedure_code = (SELECT procedure_code FROM procedures WHERE procedure_name = 'Bikini (top)' AND category = 'Candela Alexandrite - Women' LIMIT 1)
WHERE r.procedure_name LIKE '%Bikini (top)%' AND r.procedure_code IS NULL
AND r.technician_code IN (SELECT technician_code FROM technicians WHERE (name = 'Zumrud') OR (name = 'Shahla') OR (name = 'Tarana' AND surname = 'A.') OR (name = 'Natavan'));

UPDATE reservations r SET procedure_code = (SELECT procedure_code FROM procedures WHERE procedure_name = 'Legs' AND category = 'Candela Alexandrite - Women' LIMIT 1)
WHERE r.procedure_name LIKE '%Legs%' AND r.procedure_name NOT LIKE '%half%' AND r.procedure_code IS NULL
AND r.technician_code IN (SELECT technician_code FROM technicians WHERE (name = 'Zumrud') OR (name = 'Shahla') OR (name = 'Tarana' AND surname = 'A.') OR (name = 'Natavan'));

UPDATE reservations r SET procedure_code = (SELECT procedure_code FROM procedures WHERE procedure_name = 'Arms' AND category = 'Candela Alexandrite - Women' LIMIT 1)
WHERE r.procedure_name LIKE '%Arms%' AND r.procedure_name NOT LIKE '%half%' AND r.procedure_code IS NULL
AND r.technician_code IN (SELECT technician_code FROM technicians WHERE (name = 'Zumrud') OR (name = 'Shahla') OR (name = 'Tarana' AND surname = 'A.') OR (name = 'Natavan'));

UPDATE reservations r SET procedure_code = (SELECT procedure_code FROM procedures WHERE procedure_name = 'Above the lip' AND category = 'Candela Alexandrite - Women' LIMIT 1)
WHERE r.procedure_name = 'Above the lip' AND r.procedure_code IS NULL
AND r.technician_code IN (SELECT technician_code FROM technicians WHERE (name = 'Zumrud') OR (name = 'Shahla') OR (name = 'Tarana' AND surname = 'A.') OR (name = 'Natavan'));

UPDATE reservations r SET procedure_code = (SELECT procedure_code FROM procedures WHERE procedure_name = 'Chin' AND category = 'Candela Alexandrite - Women' LIMIT 1)
WHERE r.procedure_name = 'Chin' AND r.procedure_code IS NULL
AND r.technician_code IN (SELECT technician_code FROM technicians WHERE (name = 'Zumrud') OR (name = 'Shahla') OR (name = 'Tarana' AND surname = 'A.') OR (name = 'Natavan'));

UPDATE reservations r SET procedure_code = (SELECT procedure_code FROM procedures WHERE procedure_name = 'Neck' AND category = 'Candela Alexandrite - Women' LIMIT 1)
WHERE r.procedure_name LIKE '%Neck%' AND r.procedure_code IS NULL
AND r.technician_code IN (SELECT technician_code FROM technicians WHERE (name = 'Zumrud') OR (name = 'Shahla') OR (name = 'Tarana' AND surname = 'A.') OR (name = 'Natavan'));

-- Laser - Alma Soprano Diode Women (technicians: Marina, Ilaha)
UPDATE reservations r SET procedure_code = (SELECT procedure_code FROM procedures WHERE procedure_name = 'Full' AND category = 'Alma Soprano Diode - Women' LIMIT 1)
WHERE r.procedure_name = 'Full' AND r.procedure_code IS NULL
AND r.technician_code IN (SELECT technician_code FROM technicians WHERE name = 'Marina' OR name = 'Ilaha');

UPDATE reservations r SET procedure_code = (SELECT procedure_code FROM procedures WHERE procedure_name = 'Standard' AND category = 'Alma Soprano Diode - Women' LIMIT 1)
WHERE r.procedure_name = 'Standard' AND r.procedure_code IS NULL
AND r.technician_code IN (SELECT technician_code FROM technicians WHERE name = 'Marina' OR name = 'Ilaha');

UPDATE reservations r SET procedure_code = (SELECT procedure_code FROM procedures WHERE procedure_name = 'Face' AND category = 'Alma Soprano Diode - Women' LIMIT 1)
WHERE r.procedure_name = 'Face' AND r.procedure_code IS NULL
AND r.technician_code IN (SELECT technician_code FROM technicians WHERE name = 'Marina' OR name = 'Ilaha');

UPDATE reservations r SET procedure_code = (SELECT procedure_code FROM procedures WHERE procedure_name = 'Deep bikini' AND category = 'Alma Soprano Diode - Women' LIMIT 1)
WHERE r.procedure_name LIKE '%Deep bikini%' AND r.procedure_code IS NULL
AND r.technician_code IN (SELECT technician_code FROM technicians WHERE name = 'Marina' OR name = 'Ilaha');

UPDATE reservations r SET procedure_code = (SELECT procedure_code FROM procedures WHERE procedure_name = 'Armpits' AND category = 'Alma Soprano Diode - Women' LIMIT 1)
WHERE r.procedure_name LIKE '%Armpits%' AND r.procedure_code IS NULL
AND r.technician_code IN (SELECT technician_code FROM technicians WHERE name = 'Marina' OR name = 'Ilaha');

UPDATE reservations r SET procedure_code = (SELECT procedure_code FROM procedures WHERE procedure_name = 'Legs' AND category = 'Alma Soprano Diode - Women' LIMIT 1)
WHERE r.procedure_name LIKE '%Legs%' AND r.procedure_code IS NULL
AND r.technician_code IN (SELECT technician_code FROM technicians WHERE name = 'Marina' OR name = 'Ilaha');

UPDATE reservations r SET procedure_code = (SELECT procedure_code FROM procedures WHERE procedure_name = 'Arms' AND category = 'Alma Soprano Diode - Women' LIMIT 1)
WHERE r.procedure_name LIKE '%Arms%' AND r.procedure_code IS NULL
AND r.technician_code IN (SELECT technician_code FROM technicians WHERE name = 'Marina' OR name = 'Ilaha');

UPDATE reservations r SET procedure_code = (SELECT procedure_code FROM procedures WHERE procedure_name = 'Back' AND category = 'Alma Soprano Diode - Women' LIMIT 1)
WHERE r.procedure_name LIKE '%Back%' AND r.procedure_code IS NULL
AND r.technician_code IN (SELECT technician_code FROM technicians WHERE name = 'Marina' OR name = 'Ilaha');

UPDATE reservations r SET procedure_code = (SELECT procedure_code FROM procedures WHERE procedure_name = 'Chest' AND category = 'Alma Soprano Diode - Women' LIMIT 1)
WHERE r.procedure_name LIKE '%Chest%' AND r.procedure_code IS NULL
AND r.technician_code IN (SELECT technician_code FROM technicians WHERE name = 'Marina' OR name = 'Ilaha');

-- Generic catch-all: match by exact procedure_name
UPDATE reservations r SET procedure_code = p.procedure_code
FROM procedures p
WHERE r.procedure_code IS NULL
AND LOWER(r.procedure_name) = LOWER(p.procedure_name);

-- Report remaining unmatched
SELECT DISTINCT procedure_name, COUNT(*) FROM reservations WHERE procedure_code IS NULL GROUP BY procedure_name ORDER BY COUNT(*) DESC;
