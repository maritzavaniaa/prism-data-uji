-- Skema awal basis data pelanggan (contoh)
CREATE TABLE pelanggan (
    id BIGSERIAL PRIMARY KEY,
    nama VARCHAR(120) NOT NULL,
    email VARCHAR(160),
    nomor_hp VARCHAR(20),
    nik CHAR(16),
    dibuat_pada TIMESTAMP DEFAULT NOW()
);

INSERT INTO pelanggan (nama, email, nomor_hp, nik) VALUES
('Andi Wijaya', 'andi.w.uji@gmail.com', '08125552727', '3201140000000000'),
('Dewi Lestari', 'dewi.lestari.uji@yahoo.com', '+62 813 555 2828', '3201155500000000'),
('Fajar Nugroho', 'fajar.n.uji@icloud.com', '628125552929', '3201160000000000'),
('Gita Permata', 'gita.p.uji@gmail.com', '0813 555 3030', '3201175500000000');

-- contoh nomor rekening (bukan data pribadi)
-- rekening: 9876543210123456
-- nomor kartu: 4111 1111 1111 1111
