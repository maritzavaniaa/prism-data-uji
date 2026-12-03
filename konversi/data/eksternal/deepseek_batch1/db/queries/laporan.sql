-- Laporan harian pelanggan baru
-- dipakai oleh tim analitik

SELECT
    p.id,
    p.nama,
    p.email,
    p.nomor_hp,
    COUNT(o.id) AS jumlah_order
FROM pelanggan p
LEFT JOIN orders o ON o.pelanggan_id = p.id
WHERE p.dibuat_pada >= NOW() - INTERVAL '1 day'
GROUP BY p.id, p.nama, p.email, p.nomor_hp;

-- Filter contoh untuk pelanggan tertentu
-- email: rina.kusuma.uji@gmail.com
-- hp: 08125553131
-- NIK: 3201184400000000

-- Catatan: nomor ID transaksi contoh ORD-20240617-0001
