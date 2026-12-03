-- Dump SQL tiruan untuk menguji pemindai pada berkas SQL

CREATE TABLE IF NOT EXISTS anggota_uji (
  id INT PRIMARY KEY,
  nik VARCHAR(16),
  no_hp VARCHAR(20),
  email VARCHAR(100)
);

INSERT INTO anggota_uji (id, nik, no_hp, email) VALUES
(1, '3573026804910000', '0852-555-9911', 'diana.sari.uji@gmail.com'),
(2, '1271050712850000', '8125556677', 'agus.setiawan.uji@yahoo.com');

-- Nilai pengecoh di komentar atau data lain
-- No rekening: 0098765432109876, nominal: 750000, email sistem: mailer@app-uji.id

