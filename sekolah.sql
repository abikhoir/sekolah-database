create database sekolah;

-- Membuat tabel siswa
CREATE TABLE siswa (
    id SERIAL PRIMARY KEY,
    nama VARCHAR(100) NOT NULL,
    umur INT,
    jurusan VARCHAR(50)
);

-- Membuat tabel nilai
CREATE TABLE nilai (
    id SERIAL PRIMARY KEY,
    siswa_id INT REFERENCES siswa(id) ON DELETE CASCADE,
    mata_pelajaran VARCHAR(100),
    nilai INT
);

-- Tambahkan data siswa
INSERT INTO siswa (nama, umur, jurusan)
VALUES
('Andi', 16, 'IPA'),
('Budi', 17, 'IPS'),
('Citra', 16, 'IPA'),
('Doni', 17, 'Bahasa'),
('Eka', 16, 'IPS');

-- Tambahkan nilai (minimal 1 mata pelajaran per siswa)
INSERT INTO nilai (siswa_id, mata_pelajaran, nilai)
VALUES
(1, 'Matematika', 85),
(1, 'Fisika', 80),
(2, 'Ekonomi', 90),
(3, 'Biologi', 88),
(4, 'Bahasa Inggris', 92),
(5, 'Sosiologi', 75);
