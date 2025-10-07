CREATE DATABASE sekolah;
USE sekolah;
CREATE TABLE siswa (
    id INT AUTO_INCREMENT PRIMARY KEY,
    nama VARCHAR(100) NOT NULL,
    umur INT,
    jurusan VARCHAR(10)
);
CREATE TABLE nilai (
    id INT AUTO_INCREMENT PRIMARY KEY,
    id_siswa INT,
    mata_pelajaran VARCHAR(50),
    nilai INT,
    FOREIGN KEY (id_siswa) REFERENCES siswa(id)
);
INSERT INTO siswa (nama, umur, jurusan) VALUES
('Andi', 16, 'IPA'),
('Budi', 17, 'IPS'),
('Citra', 16, 'IPA'),
('Dewi', 17, 'IPS'),
('Rayhan', 17, 'IPA');
INSERT INTO nilai (id_siswa, mata_pelajaran, nilai) VALUES
(1, 'Matematika', 85),
(1, 'Fisika', 90),
(2, 'Sejarah', 88),
(2, 'Geografi', 92),
(3, 'Biologi', 80),
(3, 'Kimia', 78),
(4, 'Ekonomi', 84),
(4, 'Sosiologi', 89),
(5, 'Matematika', 95),
(5, 'Fisika', 93);
SELECT * FROM siswa;
SELECT * FROM nilai;    
SELECT s.nama, n.mata_pelajaran, n.nilai
FROM siswa s
JOIN nilai n ON s.id = n.id_siswa;
SELECT s.nama, AVG(n.nilai) AS rata_rata_nilai
FROM siswa s
JOIN nilai n ON s.id = n.id_siswa
GROUP BY s.id, s.nama;
SELECT s.jurusan, AVG(n.nilai) AS rata_rata_nilai
FROM siswa s
JOIN nilai n ON s.id = n.id_siswa
GROUP BY s.jurusan;
SELECT s.nama, n.mata_pelajaran, n.nilai
FROM siswa s
JOIN nilai n ON s.id = n.id_siswa
WHERE n.nilai > 90;
UPDATE jurusan SET nama = 'Bahasa' WHERE id = 1;
DELETE FROM nilai WHERE id = 3;