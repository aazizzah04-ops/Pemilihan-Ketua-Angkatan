-- Buat tabel pemilih
CREATE TABLE pemilih (
    id SERIAL PRIMARY KEY,
    nama TEXT NOT NULL,
    npm TEXT UNIQUE NOT NULL,
    kode_unik TEXT UNIQUE NOT NULL,
    sudah_memilih BOOLEAN DEFAULT FALSE
);

-- Buat tabel kandidat
CREATE TABLE kandidat (
    id SERIAL PRIMARY KEY,
    nama TEXT NOT NULL,
    foto_url TEXT,
    visi TEXT,
    misi TEXT
);

-- Buat tabel suara
CREATE TABLE suara (
    id SERIAL PRIMARY KEY,
    pemilih_id INT REFERENCES pemilih(id),
    kandidat_id INT REFERENCES kandidat(id),
    waktu TIMESTAMP DEFAULT NOW(),
    CONSTRAINT unique_pemilih UNIQUE (pemilih_id)
);
