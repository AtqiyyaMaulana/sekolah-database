-- 1. Membuat database
CREATE DATABASE sekolah;

-- 2. Membuat tabel siswa dan nilai
CREATE TABLE siswa (
    id SERIAL PRIMARY KEY,
    nama VARCHAR(100) NOT NULL,
    umur INT,
    jurusan VARCHAR(50)
);

CREATE TABLE nilai (
    id SERIAL PRIMARY KEY,
    siswa_id INT REFERENCES siswa(id) ON DELETE CASCADE,
    mata_pelajaran VARCHAR(100),
    nilai INT
);

-- 3. Mengisi data siswa dan nilai
INSERT INTO siswa (nama, umur, jurusan)
VALUES
('Andi', 16, 'IPA'),
('Budi', 17, 'IPS'),
('Citra', 16, 'IPA'),
('Dewi', 17, 'Bahasa'),
('Eko', 16, 'IPS');

INSERT INTO nilai (siswa_id, mata_pelajaran, nilai)
VALUES
(1, 'Matematika', 85),
(1, 'Bahasa Inggris', 88),
(2, 'Matematika', 90),
(2, 'Ekonomi', 80),
(3, 'Fisika', 92),
(3, 'Kimia', 89),
(4, 'Bahasa Indonesia', 94),
(4, 'Sejarah', 88),
(5, 'Sosiologi', 75),
(5, 'Ekonomi', 78);

-- 4. Query (SELECT)
SELECT * FROM siswa;

SELECT nama FROM siswa WHERE jurusan = 'IPA';

SELECT siswa.nama, AVG(nilai.nilai) AS rata_nilai
FROM siswa
JOIN nilai ON siswa.id = nilai.siswa_id
GROUP BY siswa.nama
ORDER BY rata_nilai DESC;

-- 5. Update & Delete
UPDATE siswa
SET jurusan = 'IPA'
WHERE nama = 'Budi';

DELETE FROM nilai
WHERE siswa_id = 5 AND mata_pelajaran = 'Ekonomi';