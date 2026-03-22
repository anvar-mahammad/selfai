-- ═══════════════════════════════════════════════════════════
--  Link technicians to departments they work in
-- ═══════════════════════════════════════════════════════════

CREATE TABLE IF NOT EXISTS technician_departments (
    id SERIAL PRIMARY KEY,
    technician_code INT NOT NULL REFERENCES technicians(technician_code),
    department VARCHAR(100) NOT NULL,
    UNIQUE(technician_code, department)
);

GRANT ALL PRIVILEGES ON TABLE technician_departments TO selfai_user;
GRANT ALL PRIVILEGES ON SEQUENCE technician_departments_id_seq TO selfai_user;

-- ═══════════════════════════════════════════════════════════
--  Insert department assignments
-- ═══════════════════════════════════════════════════════════

-- Dr. Rena → Cosmetology
INSERT INTO technician_departments (technician_code, department)
SELECT technician_code, 'Cosmetology' FROM technicians WHERE name = 'Rena' AND surname = 'Abdullayeva';

-- Laser technicians
INSERT INTO technician_departments (technician_code, department)
SELECT technician_code, 'Laser Hair Removal' FROM technicians WHERE name = 'Natavan' AND surname = 'Namazova';
INSERT INTO technician_departments (technician_code, department)
SELECT technician_code, 'Laser Hair Removal' FROM technicians WHERE name = 'Zumrud' AND surname = 'Pirizada';
INSERT INTO technician_departments (technician_code, department)
SELECT technician_code, 'Laser Hair Removal' FROM technicians WHERE name = 'Shahla' AND surname = 'Teymurzada';
INSERT INTO technician_departments (technician_code, department)
SELECT technician_code, 'Laser Hair Removal' FROM technicians WHERE name = 'Tarana' AND surname = 'Ahmadova';
INSERT INTO technician_departments (technician_code, department)
SELECT technician_code, 'Laser Hair Removal' FROM technicians WHERE name = 'Ilaha' AND surname = 'Yusifova';
INSERT INTO technician_departments (technician_code, department)
SELECT technician_code, 'Laser Hair Removal' FROM technicians WHERE name = 'Marina' AND surname = 'Aliyeva';

-- Nails technicians
INSERT INTO technician_departments (technician_code, department)
SELECT technician_code, 'Nails' FROM technicians WHERE name = 'Camila';
INSERT INTO technician_departments (technician_code, department)
SELECT technician_code, 'Nails' FROM technicians WHERE name = 'Sama';
INSERT INTO technician_departments (technician_code, department)
SELECT technician_code, 'Nails' FROM technicians WHERE name = 'Gulmira';
INSERT INTO technician_departments (technician_code, department)
SELECT technician_code, 'Nails' FROM technicians WHERE name = 'Ilkana';
INSERT INTO technician_departments (technician_code, department)
SELECT technician_code, 'Nails' FROM technicians WHERE name = 'Elnara';
INSERT INTO technician_departments (technician_code, department)
SELECT technician_code, 'Nails' FROM technicians WHERE name = 'Nargiz';
INSERT INTO technician_departments (technician_code, department)
SELECT technician_code, 'Nails' FROM technicians WHERE name = 'Tutu';
INSERT INTO technician_departments (technician_code, department)
SELECT technician_code, 'Nails' FROM technicians WHERE name IN ('Aysel') AND surname = '';
INSERT INTO technician_departments (technician_code, department)
SELECT technician_code, 'Nails' FROM technicians WHERE name = 'Konul';
