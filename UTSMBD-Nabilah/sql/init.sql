-----------------------------------------------------------
-- 1. SCHEMA
-----------------------------------------------------------
CREATE SCHEMA salam;

-----------------------------------------------------------
-- 2. TABEL mahasiswas
-----------------------------------------------------------
CREATE TABLE salam.mahasiswas (
    nim VARCHAR(15) PRIMARY KEY,
    nama VARCHAR(100) UNIQUE,
    umur INT CHECK (umur > 16)
);

-----------------------------------------------------------
-- 3. USER BARU
-----------------------------------------------------------

-- a. backend_dev → CRUD semua tabel
CREATE USER backend_dev WITH PASSWORD 'backend123';
GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA salam TO backend_dev;

-- b. bi_dev → hanya read/select semua tabel/view
CREATE USER bi_dev WITH PASSWORD 'bi123';
GRANT SELECT ON ALL TABLES IN SCHEMA salam TO bi_dev;

-- c. data_engineer → CREATE, MODIFY, DROP semua objects + CRUD
CREATE USER data_engineer WITH PASSWORD 'engineer123';
GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA salam TO data_engineer;
GRANT CREATE, USAGE ON SCHEMA salam TO data_engineer;
