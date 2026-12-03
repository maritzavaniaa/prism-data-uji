-- Dump struktur dan data tabel users
-- Generated: 2024-11-15 09:42:11

CREATE TABLE IF NOT EXISTS users (
  id INT PRIMARY KEY,
  full_name VARCHAR(100),
  identity_number VARCHAR(20),
  mobile VARCHAR(20),
  email_addr VARCHAR(100),
  created_at TIMESTAMP
);

INSERT INTO users (id, full_name, identity_number, mobile, email_addr, created_at) VALUES
(1, 'Agus Salim', '3174012509870000', '08125553456', 'agus.salim.uji@gmail.com', '2023-01-12 08:15:00'),
(2, 'Fitriani Dewi', '3275016508900000', '+628135559012', 'fitriani.dewi.uji@yahoo.com', '2023-02-03 14:22:11'),
(3, 'Bambang Sutrisno', '3579011505720000', '628145557890', 'bambang.sutrisno.uji@outlook.com', '2023-03-18 11:05:33'),
(4, 'Sari Indah', '1472014509930000', '0815-555-2345', 'sari.indah.uji@gmail.com', '2023-04-09 16:40:00');

-- Data tambahan dari migrasi lama
INSERT INTO users VALUES (5, 'Rudi Hartono', '5172012504850000', '0812 555 6780', 'rudi.hartono.uji@icloud.com', '2023-05-21 09:12:45');
INSERT INTO users VALUES (6, 'Nina Wulandari', '1272016509940000', '0813.555.9011', 'nina.wulandari.uji@protonmail.com', '2023-06-14 13:55:02');

-- Catatan: nomor rekening bank bukan NIK
-- rekening: 1234567890123456
-- id transaksi: TRX2024111500012345
-- hash: 9f86d081884c7d659a2feaa0c55ad015
