=== BERKAS: export/pelanggan_aktif.csv ===
```
id,nama,nik,telepon,email,kota,status,catatan
1001,Budi Santoso,[[nik|nik_polos|3171012509900000]],[[hp|hp_awalan_0|08125551234]],[[email|email_gmail|budi.santoso.uji@gmail.com]],Jakarta,aktif,verifikasi selesai
1002,Siti Rahayu,[[nik|nik_polos|3273016508850000]],[[hp|hp_strip|0812-555-6789]],[[email|email_yahoo|siti.rahayu.uji@yahoo.com]],Bandung,aktif,
1003,Ahmad Fauzi,[[nik|nik_polos|3578011505750000]],[[hp|hp_spasi|0813 555 9012]],[[email|email_outlook|ahmad.fauzi.uji@outlook.com]],Surabaya,nonaktif,pindah
1004,Dewi Lestari,[[nik|nik_polos|1471014509920000]],[[hp|hp_plus62|+628145551234]],[[email|email_gmail|dewi.lestari.uji@gmail.com]],Pekanbaru,aktif,
1005,Rina Marlina,[[nik|nik_polos|5171012504880000]],[[hp|hp_62|628155556789]],[[email|email_icloud|rina.marlina.uji@icloud.com]],Denpasar,aktif,prioritas
1006,Joko Widodo,[[nik|nik_polos|3314010101700000]],[[hp|hp_tanpa_awalan|8125553456]],[[email|email_proton|joko.widodo.uji@proton.me]],Solo,aktif,
ref_transaksi,[[!nik|uuid|a1b2c3d4e5f6789012345678]],nominal,[[!hp|nominal_uang|1500000]],keterangan
1007,Maya Sari,[[nik|nik_polos|1271016509930000]],[[hp|hp_titik|0812.555.7890]],[[email|email_hotmail|maya.sari.uji@hotmail.com]],Medan,aktif,
1008,Andi Pratama,[[nik|nik_polos|7371012509860000]],[[hp|hp_awalan_0|08575552345]],[[email|email_gmail|andi.pratama.uji@gmail.com]],Makassar,nonaktif,duplicate
1009,Lina Kusuma,[[nik|nik_polos|1671014509910000]],[[hp|hp_strip|0816-555-4567]],[[email|email_yahoo|lina.kusuma.uji@yahoo.co.id]],Palembang,aktif,
1010,Hendra Gunawan,[[nik|nik_polos|3276011505800000]],[[hp|hp_spasi|0878 555 1122]],[[email|email_outlook|hendra.gunawan.uji@outlook.co.id]],Bogor,aktif,
```

=== BERKAS: dumps/users_backup.sql ===
```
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
(1, 'Agus Salim', '[[nik|nik_polos|3174012509870000]]', '[[hp|hp_awalan_0|08125553456]]', '[[email|email_gmail|agus.salim.uji@gmail.com]]', '2023-01-12 08:15:00'),
(2, 'Fitriani Dewi', '[[nik|nik_polos|3275016508900000]]', '[[hp|hp_plus62|+628135559012]]', '[[email|email_yahoo|fitriani.dewi.uji@yahoo.com]]', '2023-02-03 14:22:11'),
(3, 'Bambang Sutrisno', '[[nik|nik_polos|3579011505720000]]', '[[hp|hp_62|628145557890]]', '[[email|email_outlook|bambang.sutrisno.uji@outlook.com]]', '2023-03-18 11:05:33'),
(4, 'Sari Indah', '[[nik|nik_polos|1472014509930000]]', '[[hp|hp_strip|0815-555-2345]]', '[[email|email_gmail|sari.indah.uji@gmail.com]]', '2023-04-09 16:40:00');

-- Data tambahan dari migrasi lama
INSERT INTO users VALUES (5, 'Rudi Hartono', '[[nik|nik_polos|5172012504850000]]', '[[hp|hp_spasi|0812 555 6780]]', '[[email|email_icloud|rudi.hartono.uji@icloud.com]]', '2023-05-21 09:12:45');
INSERT INTO users VALUES (6, 'Nina Wulandari', '[[nik|nik_polos|1272016509940000]]', '[[hp|hp_titik|0813.555.9011]]', '[[email|email_proton|nina.wulandari.uji@protonmail.com]]', '2023-06-14 13:55:02');

-- Catatan: nomor rekening bank bukan NIK
-- rekening: [[!nik|rekening|1234567890123456]]
-- id transaksi: [[!nik|id_transaksi|TRX2024111500012345]]
-- hash: [[!nik|hash|9f86d081884c7d659a2feaa0c55ad015]]
```

=== BERKAS: data/kontak_pelanggan.tsv ===
```
nama	nik	hp	email	sumber	catatan
Budi Hartono	[[nik|nik_polos|3171022509910000]]	[[hp|hp_awalan_0|08125554567]]	[[email|email_gmail|budi.hartono.uji@gmail.com]]	form_web	verifikasi OK
Siti Aminah	[[nik|nik_polos|3273026508860000]]	[[hp|hp_strip|0812-555-8901]]	[[email|email_yahoo|siti.aminah.uji@yahoo.com]]	import_csv	
Ahmad Yani	[[nik|nik_polos|3578021505760000]]	[[hp|hp_spasi|0813 555 2345]]	[[email|email_outlook|ahmad.yani.uji@outlook.com]]	api	prioritas tinggi
Dewi Anggraini	[[nik|nik_polos|1471024509940000]]	[[hp|hp_plus62|+628145556789]]	[[email|email_gmail|dewi.anggraini.uji@gmail.com]]	form_web	
Rina Oktaviani	[[nik|nik_polos|5171022504890000]]	[[hp|hp_62|628155557890]]	[[email|email_icloud|rina.oktaviani.uji@icloud.com]]	import_csv	
Joko Susilo	[[nik|nik_polos|3314020101710000]]	[[hp|hp_tanpa_awalan|8125556789]]	[[email|email_proton|joko.susilo.uji@proton.me]]	api	
Maya Putri	[[nik|nik_polos|1271026509950000]]	[[hp|hp_titik|0812.555.3456]]	[[email|email_hotmail|maya.putri.uji@hotmail.com]]	form_web	
Andi Wijaya	[[nik|nik_polos|7371022509870000]]	[[hp|hp_awalan_0|08575553456]]	[[email|email_gmail|andi.wijaya.uji@gmail.com]]	import_csv	
Lina Sari	[[nik|nik_polos|1671024509920000]]	[[hp|hp_strip|0816-555-9012]]	[[email|email_yahoo|lina.sari.uji@yahoo.co.id]]	api	
Hendra Kusuma	[[nik|nik_polos|3276021505810000]]	[[hp|hp_spasi|0878 555 4567]]	[[email|email_outlook|hendra.kusuma.uji@outlook.co.id]]	form_web	
ref_uuid	[[!nik|uuid|550e8400e29b41d4a716446655440000]]	
nominal	[[!hp|nominal_uang|2500000]]	
```

=== BERKAS: export/order_history.json ===
```
[
  {
    "order_id": "ORD-2024-001",
    "customer": {
      "name": "Budi Santoso",
      "nik": "[[nik|nik_json|3171032509920000]]",
      "phone": "[[hp|hp_json|08125556789]]",
      "email": "[[email|email_gmail|budi.santoso2.uji@gmail.com]]"
    },
    "total": 1250000,
    "status": "completed"
  },
  {
    "order_id": "ORD-2024-002",
    "customer": {
      "name": "Siti Rahayu",
      "nik": "[[nik|nik_json|3273036508870000]]",
      "phone": "[[hp|hp_json|+628125559012]]",
      "email": "[[email|email_yahoo|siti.rahayu2.uji@yahoo.com]]"
    },
    "total": 890000,
    "status": "pending"
  },
  {
    "order_id": "ORD-2024-003",
    "customer": {
      "name": "Ahmad Fauzi",
      "nik": "[[nik|nik_json|3578031505770000]]",
      "phone": "[[hp|hp_json|0813-555-3456]]",
      "email": "[[email|email_outlook|ahmad.fauzi2.uji@outlook.com]]"
    },
    "total": 2100000,
    "status": "completed"
  },
  {
    "order_id": "ORD-2024-004",
    "customer": {
      "name": "Dewi Lestari",
      "nik": "[[nik|nik_json|1471034509950000]]",
      "phone": "[[hp|hp_json|628145558901]]",
      "email": "[[email|email_gmail|dewi.lestari2.uji@gmail.com]]"
    },
    "total": 450000,
    "status": "cancelled"
  },
  {
    "meta": {
      "export_id": "[[!nik|id_export|EXP2024111500001234]]",
      "batch": "[[!nik|batch_id|BATCH-9876543210123456]]",
      "checksum": "[[!nik|hash|e3b0c44298fc1c149afbf4c8996fb924]]"
    }
  }
]
```

=== BERKAS: config/user_seed.yaml ===
```
# Seed data untuk environment staging
users:
  - id: 101
    name: Agus Salim
    identity: "[[nik|nik_yaml|3171042509880000]]"
    phone: "[[hp|hp_yaml|08125557890]]"
    email: "[[email|email_gmail|agus.salim2.uji@gmail.com]]"
    role: admin
  - id: 102
    name: Fitriani Dewi
    identity: "[[nik|nik_yaml|3275046508910000]]"
    phone: "[[hp|hp_yaml|0812-555-1234]]"
    email: "[[email|email_yahoo|fitriani.dewi2.uji@yahoo.com]]"
    role: user
  - id: 103
    name: Bambang Sutrisno
    identity: "[[nik|nik_yaml|3579041505730000]]"
    phone: "[[hp|hp_yaml|+628135556789]]"
    email: "[[email|email_outlook|bambang.sutrisno2.uji@outlook.com]]"
    role: user
  - id: 104
    name: Sari Indah
    identity: "[[nik|nik_yaml|1472044509960000]]"
    phone: "[[hp|hp_yaml|0815 555 9012]]"
    email: "[[email|email_gmail|sari.indah2.uji@gmail.com]]"
    role: user
  - id: 105
    name: Rudi Hartono
    identity: "[[nik|nik_yaml|5172042504860000]]"
    phone: "[[hp|hp_yaml|628155559012]]"
    email: "[[email|email_icloud|rudi.hartono2.uji@icloud.com]]"
    role: moderator

# Pengecoh internal
system:
  session_id: "[[!nik|session_id|sess_9f86d081884c7d659a2feaa0]]"
  api_key_ref: "[[!nik|api_key|ak_live_51Hb2Y2eZvKYlo2C0a1b2c3d]]"
  internal_phone: "[[!hp|telepon_kantor|0215551234]]"
  support_email: "[[!email|email_sistem|noreply@perusahaan.internal]]"
```

=== BERKAS: dumps/customer_dump.sql ===
```
-- MySQL dump 10.13  Distrib 8.0.36
-- Host: localhost    Database: crm_prod
-- ------------------------------------------------------

LOCK TABLES `customers` WRITE;
/*!40000 ALTER TABLE `customers` DISABLE KEYS */;
INSERT INTO `customers` VALUES
(2001,'Budi Hartono','[[nik|nik_sql|3171052509930000]]','[[hp|hp_sql|08125559012]]','[[email|email_gmail|budi.hartono2.uji@gmail.com]]','Jakarta','2023-07-01'),
(2002,'Siti Aminah','[[nik|nik_sql|3273056508880000]]','[[hp|hp_sql|0812-555-3456]]','[[email|email_yahoo|siti.aminah2.uji@yahoo.com]]','Bandung','2023-07-15'),
(2003,'Ahmad Yani','[[nik|nik_sql|3578051505780000]]','[[hp|hp_sql|0813 555 6789]]','[[email|email_outlook|ahmad.yani2.uji@outlook.com]]','Surabaya','2023-08-02'),
(2004,'Dewi Anggraini','[[nik|nik_sql|1471054509970000]]','[[hp|hp_sql|+628145551234]]','[[email|email_gmail|dewi.anggraini2.uji@gmail.com]]','Pekanbaru','2023-08-20'),
(2005,'Rina Oktaviani','[[nik|nik_sql|5171052504900000]]','[[hp|hp_sql|628155556789]]','[[email|email_icloud|rina.oktaviani2.uji@icloud.com]]','Denpasar','2023-09-05'),
(2006,'Joko Susilo','[[nik|nik_sql|3314050101720000]]','[[hp|hp_sql|8125559012]]','[[email|email_proton|joko.susilo2.uji@proton.me]]','Solo','2023-09-18');
/*!40000 ALTER TABLE `customers` ENABLE KEYS */;
UNLOCK TABLES;

-- Dummy values for testing
-- card_number: [[!nik|kartu_kredit|4111111111111111]]
-- account_number: [[!nik|rekening|9876543210987654]]
-- version: [[!hp|versi|1.2.555]]
```

=== BERKAS: export/laporan_kontak.csv ===
```
no,nama_lengkap,no_ktp,no_hp,alamat_email,tanggal_daftar,status
1,Maya Putri,[[nik|nik_polos|1271056509960000]],[[hp|hp_awalan_0|08125551234]],[[email|email_gmail|maya.putri2.uji@gmail.com]],2024-01-10,aktif
2,Andi Wijaya,[[nik|nik_polos|7371052509880000]],[[hp|hp_strip|0857-555-6789]],[[email|email_yahoo|andi.wijaya2.uji@yahoo.com]],2024-01-12,aktif
3,Lina Sari,[[nik|nik_polos|1671054509930000]],[[hp|hp_spasi|0816 555 9012]],[[email|email_outlook|lina.sari2.uji@outlook.com]],2024-01-15,nonaktif
4,Hendra Kusuma,[[nik|nik_polos|3276051505820000]],[[hp|hp_plus62|+628785551234]],[[email|email_gmail|hendra.kusuma2.uji@gmail.com]],2024-01-18,aktif
5,Rina Marlina,[[nik|nik_polos|5171062504910000]],[[hp|hp_62|628125556789]],[[email|email_icloud|rina.marlina2.uji@icloud.com]],2024-01-20,aktif
6,Agus Salim,[[nik|nik_polos|3171062509890000]],[[hp|hp_titik|0813.555.3456]],[[email|email_proton|agus.salim3.uji@proton.me]],2024-01-22,aktif
7,Fitriani Dewi,[[nik|nik_polos|3275066508920000]],[[hp|hp_awalan_0|0814-555-7890]],[[email|email_hotmail|fitriani.dewi3.uji@hotmail.com]],2024-01-25,aktif
ref,[[!nik|timestamp|1700000000000000]],[[!hp|kode_pos|55123]],[[!email|email_kantor|support@perusahaan.co.id]]
```

=== BERKAS: data/seed_contacts.json ===
```
{
  "generated_at": "2024-11-20T10:00:00Z",
  "count": 8,
  "contacts": [
    {
      "id": "C001",
      "full_name": "Bambang Sutrisno",
      "ktp": "[[nik|nik_json|3579061505740000]]",
      "mobile": "[[hp|hp_json|08125552345]]",
      "email": "[[email|email_gmail|bambang.sutrisno3.uji@gmail.com]]"
    },
    {
      "id": "C002",
      "full_name": "Sari Indah",
      "ktp": "[[nik|nik_json|1472064509980000]]",
      "mobile": "[[hp|hp_json|0812-555-9012]]",
      "email": "[[email|email_yahoo|sari.indah3.uji@yahoo.com]]"
    },
    {
      "id": "C003",
      "full_name": "Rudi Hartono",
      "ktp": "[[nik|nik_json|5172062504870000]]",
      "mobile": "[[hp|hp_json|0813 555 4567]]",
      "email": "[[email|email_outlook|rudi.hartono3.uji@outlook.com]]"
    },
    {
      "id": "C004",
      "full_name": "Nina Wulandari",
      "ktp": "[[nik|nik_json|1272066509970000]]",
      "mobile": "[[hp|hp_json|+628145557890]]",
      "email": "[[email|email_gmail|nina.wulandari3.uji@gmail.com]]"
    },
    {
      "id": "C005",
      "full_name": "Budi Santoso",
      "ktp": "[[nik|nik_json|3171072509940000]]",
      "mobile": "[[hp|hp_json|628155551234]]",
      "email": "[[email|email_icloud|budi.santoso3.uji@icloud.com]]"
    }
  ],
  "decoy": {
    "serial": "[[!nik|nomor_seri|SN-9876543210123456]]",
    "internal_id": "[[!nik|id_internal|INT-2024-00000001]]",
    "fax": "[[!hp|fax|0215559876]]",
    "docs_email": "[[!email|email_dokumentasi|example@domain.com]]"
  }
}
```

=== BERKAS: dumps/orders_with_customer.sql ===
```
-- Combined dump for reporting
CREATE TABLE order_customer_view AS
SELECT o.order_id, o.amount, c.nik, c.phone, c.email
FROM orders o
JOIN customers c ON o.customer_id = c.id;

-- Sample data insert
INSERT INTO order_customer_view (order_id, amount, nik, phone, email) VALUES
('ORD-9001', 750000, '[[nik|nik_sql|3171082509950000]]', '[[hp|hp_sql|08125553456]]', '[[email|email_gmail|budi.santoso4.uji@gmail.com]]'),
('ORD-9002', 1200000, '[[nik|nik_sql|3273086508890000]]', '[[hp|hp_sql|0812-555-6789]]', '[[email|email_yahoo|siti.rahayu4.uji@yahoo.com]]'),
('ORD-9003', 450000, '[[nik|nik_sql|3578081505790000]]', '[[hp|hp_sql|0813 555 9012]]', '[[email|email_outlook|ahmad.fauzi4.uji@outlook.com]]'),
('ORD-9004', 2100000, '[[nik|nik_sql|1471084509990000]]', '[[hp|hp_sql|+628145552345]]', '[[email|email_gmail|dewi.lestari4.uji@gmail.com]]'),
('ORD-9005', 890000, '[[nik|nik_sql|5171082504920000]]', '[[hp|hp_sql|628155558901]]', '[[email|email_icloud|rina.marlina4.uji@icloud.com]]');

-- Additional notes
-- transaction_ref: [[!nik|ref_transaksi|TRX-20241120-00001234]]
-- amount_str: [[!hp|nominal_uang|15000000]]
-- system_mail: [[!email|email_sistem|admin@system.local]]
```

=== BERKAS: export/member_list.tsv ===
```
member_id	full_name	identity_no	contact_phone	contact_email	join_date	tier
M001	Joko Susilo	[[nik|nik_polos|3314060101730000]]	[[hp|hp_awalan_0|08125554567]]	[[email|email_gmail|joko.susilo3.uji@gmail.com]]	2023-10-01	gold
M002	Maya Putri	[[nik|nik_polos|1271076509980000]]	[[hp|hp_strip|0812-555-8901]]	[[email|email_yahoo|maya.putri3.uji@yahoo.com]]	2023-10-05	silver
M003	Andi Wijaya	[[nik|nik_polos|7371072509890000]]	[[hp|hp_spasi|0857 555 2345]]	[[email|email_outlook|andi.wijaya3.uji@outlook.com]]	2023-10-10	bronze
M004	Lina Sari	[[nik|nik_polos|1671074509940000]]	[[hp|hp_plus62|+628165556789]]	[[email|email_gmail|lina.sari3.uji@gmail.com]]	2023-10-15	gold
M005	Hendra Kusuma	[[nik|nik_polos|3276071505830000]]	[[hp|hp_62|628785559012]]	[[email|email_icloud|hendra.kusuma3.uji@icloud.com]]	2023-10-20	silver
M006	Rina Marlina	[[nik|nik_polos|5171092504930000]]	[[hp|hp_titik|0812.555.3456]]	[[email|email_proton|rina.marlina5.uji@proton.me]]	2023-10-25	gold
M007	Agus Salim	[[nik|nik_polos|3171092509900000]]	[[hp|hp_awalan_0|0813-555-6789]]	[[email|email_hotmail|agus.salim4.uji@hotmail.com]]	2023-11-01	silver
extra	[[!nik|uuid|6ba7b8109dad11d180b400c04fd430c8]]	[[!hp|kode_area|021]]	[[!email|email_sekolah|siswa@sekolah.sch.id]]
```

=== BERKAS: data/fixture_users.yaml ===
```
# Fixture untuk unit test
fixtures:
  valid_users:
    - name: Fitriani Dewi
      nik: "[[nik|nik_yaml|3275096508930000]]"
      hp: "[[hp|hp_yaml|08125556789]]"
      email: "[[email|email_gmail|fitriani.dewi4.uji@gmail.com]]"
    - name: Bambang Sutrisno
      nik: "[[nik|nik_yaml|3579091505750000]]"
      hp: "[[hp|hp_yaml|0812-555-1234]]"
      email: "[[email|email_yahoo|bambang.sutrisno4.uji@yahoo.com]]"
    - name: Sari Indah
      nik: "[[nik|nik_yaml|1472094509900000]]"
      hp: "[[hp|hp_yaml|0813 555 4567]]"
      email: "[[email|email_outlook|sari.indah4.uji@outlook.com]]"
    - name: Rudi Hartono
      nik: "[[nik|nik_yaml|5172092504880000]]"
      hp: "[[hp|hp_yaml|+628145559012]]"
      email: "[[email|email_gmail|rudi.hartono4.uji@gmail.com]]"
    - name: Nina Wulandari
      nik: "[[nik|nik_yaml|1272096509990000]]"
      hp: "[[hp|hp_yaml|628155551234]]"
      email: "[[email|email_icloud|nina.wulandari4.uji@icloud.com]]"

  decoys:
    card: "[[!nik|kartu_debit|6011000990139424]]"
    internal_phone: "[[!hp|telepon_rumah|0215554321]]"
    docs: "[[!email|email_contoh|user@example.com]]"
    serial: "[[!nik|nomor_seri|DEV-2024-00000001]]"
```

=== BERKAS: export/aktivitas_user.csv ===
```
timestamp,user_id,action,nik_ref,phone_ref,email_ref,ip
2024-11-01 08:12:33,U1001,login,[[nik|nik_polos|3171102509960000]],[[hp|hp_awalan_0|08125557890]],[[email|email_gmail|budi.santoso5.uji@gmail.com]],10.0.0.15
2024-11-01 09:05:11,U1002,update_profile,[[nik|nik_polos|3273106508900000]],[[hp|hp_strip|0812-555-3456]],[[email|email_yahoo|siti.rahayu5.uji@yahoo.com]],10.0.0.22
2024-11-01 10:22:45,U1003,payment,[[nik|nik_polos|3578101505800000]],[[hp|hp_spasi|0813 555 6789]],[[email|email_outlook|ahmad.fauzi5.uji@outlook.com]],10.0.0.31
2024-11-01 11:40:02,U1004,logout,[[nik|nik_polos|1471104509910000]],[[hp|hp_plus62|+628145556789]],[[email|email_gmail|dewi.lestari5.uji@gmail.com]],10.0.0.44
2024-11-01 13:15:18,U1005,login,[[nik|nik_polos|5171102504940000]],[[hp|hp_62|628155559012]],[[email|email_icloud|rina.marlina6.uji@icloud.com]],10.0.0.55
2024-11-01 14:50:00,U1006,export,[[nik|nik_polos|3314100101740000]],[[hp|hp_titik|0812.555.9012]],[[email|email_proton|joko.susilo4.uji@proton.me]],10.0.0.66
ref_id,[[!nik|id_sesi|SES-2024110114500000]],amount,[[!hp|nominal_uang|500000]],sysmail,[[!email|email_sistem|log@internal.system]]
```

=== BERKAS: dumps/legacy_customers.sql ===
```
-- Legacy data from old system (migrated)
INSERT INTO legacy_customers (legacy_id, name, ktp_number, phone_number, email_address) VALUES
(L001, 'Maya Putri', '[[nik|nik_sql|1271106510000000]]', '[[hp|hp_sql|08125559012]]', '[[email|email_gmail|maya.putri4.uji@gmail.com]]'),
(L002, 'Andi Wijaya', '[[nik|nik_sql|7371102509900000]]', '[[hp|hp_sql|0857-555-2345]]', '[[email|email_yahoo|andi.wijaya4.uji@yahoo.com]]'),
(L003, 'Lina Sari', '[[nik|nik_sql|1671104509950000]]', '[[hp|hp_sql|0816 555 6789]]', '[[email|email_outlook|lina.sari4.uji@outlook.com]]'),
(L004, 'Hendra Kusuma', '[[nik|nik_sql|3276101505840000]]', '[[hp|hp_sql|+628785551234]]', '[[email|email_gmail|hendra.kusuma4.uji@gmail.com]]'),
(L005, 'Rina Marlina', '[[nik|nik_sql|5171112504950000]]', '[[hp|hp_sql|628125556789]]', '[[email|email_icloud|rina.marlina7.uji@icloud.com]]'),
(L006, 'Agus Salim', '[[nik|nik_sql|3171112509910000]]', '[[hp|hp_sql|0813.555.3456]]', '[[email|email_proton|agus.salim5.uji@proton.me]]');

-- Non personal
-- old_card: [[!nik|kartu_lama|1234567890123456]]
-- old_phone: [[!hp|telepon_kantor|0215558765]]
-- old_mail: [[!email|email_kantor|info@perusahaan-lama.co.id]]
```

=== BERKAS: export/summary_kontak.json ===
```
{
  "report_date": "2024-11-25",
  "total_records": 6,
  "records": [
    {
      "name": "Fitriani Dewi",
      "identity": "[[nik|nik_json|3275116508940000]]",
      "contact": "[[hp|hp_json|08125551234]]",
      "mail": "[[email|email_gmail|fitriani.dewi5.uji@gmail.com]]"
    },
    {
      "name": "Bambang Sutrisno",
      "identity": "[[nik|nik_json|3579111505760000]]",
      "contact": "[[hp|hp_json|0812-555-6789]]",
      "mail": "[[email|email_yahoo|bambang.sutrisno5.uji@yahoo.com]]"
    },
    {
      "name": "Sari Indah",
      "identity": "[[nik|nik_json|1472114509920000]]",
      "contact": "[[hp|hp_json|0813 555 9012]]",
      "mail": "[[email|email_outlook|sari.indah5.uji@outlook.com]]"
    },
    {
      "name": "Rudi Hartono",
      "identity": "[[nik|nik_json|5172112504890000]]",
      "contact": "[[hp|hp_json|+628145553456]]",
      "mail": "[[email|email_gmail|rudi.hartono5.uji@gmail.com]]"
    },
    {
      "name": "Nina Wulandari",
      "identity": "[[nik|nik_json|1272116510010000]]",
      "contact": "[[hp|hp_json|628155557890]]",
      "mail": "[[email|email_icloud|nina.wulandari5.uji@icloud.com]]"
    },
    {
      "name": "Budi Santoso",
      "identity": "[[nik|nik_json|3171122509970000]]",
      "contact": "[[hp|hp_json|0812.555.1234]]",
      "mail": "[[email|email_proton|budi.santoso6.uji@proton.me]]"
    }
  ],
  "metadata": {
    "batch_hash": "[[!nik|hash|d41d8cd98f00b204e9800998ecf8427e]]",
    "export_ref": "[[!nik|id_export|EXP-SUM-20241125000001]]",
    "dummy_phone": "[[!hp|versi|v2.5.55]]",
    "dummy_mail": "[[!email|email_dokumentasi|test@example.org]]"
  }
}
```

=== BERKAS: data/contacts_export.tsv ===
```
id	nama	no_identitas	no_kontak	alamat_surel	status
T001	Joko Susilo	[[nik|nik_polos|3314120101750000]]	[[hp|hp_awalan_0|08125553456]]	[[email|email_gmail|joko.susilo5.uji@gmail.com]]	aktif
T002	Maya Putri	[[nik|nik_polos|1271126510020000]]	[[hp|hp_strip|0812-555-7890]]	[[email|email_yahoo|maya.putri5.uji@yahoo.com]]	aktif
T003	Andi Wijaya	[[nik|nik_polos|7371122509910000]]	[[hp|hp_spasi|0857 555 9012]]	[[email|email_outlook|andi.wijaya5.uji@outlook.com]]	nonaktif
T004	Lina Sari	[[nik|nik_polos|1671124509960000]]	[[hp|hp_plus62|+628165551234]]	[[email|email_gmail|lina.sari5.uji@gmail.com]]	aktif
T005	Hendra Kusuma	[[nik|nik_polos|3276121505850000]]	[[hp|hp_62|628785556789]]	[[email|email_icloud|hendra.kusuma5.uji@icloud.com]]	aktif
T006	Rina Marlina	[[nik|nik_polos|5171122504960000]]	[[hp|hp_titik|0812.555.3456]]	[[email|email_proton|rina.marlina8.uji@proton.me]]	aktif
T007	Agus Salim	[[nik|nik_polos|3171132509920000]]	[[hp|hp_awalan_0|0813-555-6789]]	[[email|email_hotmail|agus.salim6.uji@hotmail.com]]	aktif
T008	Fitriani Dewi	[[nik|nik_polos|3275126508950000]]	[[hp|hp_spasi|0814 555 0123]]	[[email|email_gmail|fitriani.dewi6.uji@gmail.com]]	aktif
decoy_row	[[!nik|uuid|f47ac10b58cc4372a5670e02b2c3d479]]	[[!hp|kode_pos|40123]]	[[!email|email_sekolah|guru@sekolah.sch.id]]
```

=== BERKAS: dumps/audit_log.sql ===
```
-- Audit log dengan referensi data pelanggan
INSERT INTO audit_log (event_time, actor, target_nik, target_phone, target_email, action) VALUES
('2024-11-26 08:00:00', 'system', '[[nik|nik_sql|3171142509980000]]', '[[hp|hp_sql|08125554567]]', '[[email|email_gmail|budi.santoso7.uji@gmail.com]]', 'view'),
('2024-11-26 08:15:22', 'admin', '[[nik|nik_sql|3273136508910000]]', '[[hp|hp_sql|0812-555-8901]]', '[[email|email_yahoo|siti.rahayu6.uji@yahoo.com]]', 'update'),
('2024-11-26 09:02:11', 'user', '[[nik|nik_sql|3578131505810000]]', '[[hp|hp_sql|0813 555 2345]]', '[[email|email_outlook|ahmad.fauzi6.uji@outlook.com]]', 'export'),
('2024-11-26 09:45:00', 'system', '[[nik|nik_sql|1471134509930000]]', '[[hp|hp_sql|+628145557890]]', '[[email|email_gmail|dewi.lestari6.uji@gmail.com]]', 'login'),
('2024-11-26 10:30:45', 'admin', '[[nik|nik_sql|5171132504970000]]', '[[hp|hp_sql|628155551234]]', '[[email|email_icloud|rina.marlina9.uji@icloud.com]]', 'delete_request');

-- Non-PII fields for testing false positives
-- session: [[!nik|session_id|sess_abcdef1234567890]]
-- amount: [[!hp|nominal_uang|9999999]]
-- noreply: [[!email|email_sistem|noreply@audit.system]]
```

=== BERKAS: export/pelanggan_baru.csv ===
```
kode,nama,nik,telepon,email,sumber
P001,Bambang Sutrisno,[[nik|nik_polos|3579141505770000]],[[hp|hp_awalan_0|08125556789]],[[email|email_gmail|bambang.sutrisno6.uji@gmail.com]],web
P002,Sari Indah,[[nik|nik_polos|1472144509940000]],[[hp|hp_strip|0812-555-1234]],[[email|email_yahoo|sari.indah6.uji@yahoo.com]],import
P003,Rudi Hartono,[[nik|nik_polos|5172142504900000]],[[hp|hp_spasi|0813 555 4567]],[[email|email_outlook|rudi.hartono6.uji@outlook.com]],api
P004,Nina Wulandari,[[nik|nik_polos|1272146510030000]],[[hp|hp_plus62|+628145559012]],[[email|email_gmail|nina.wulandari6.uji@gmail.com]],web
P005,Joko Susilo,[[nik|nik_polos|3314140101760000]],[[hp|hp_62|628155553456]],[[email|email_icloud|joko.susilo6.uji@icloud.com]],import
P006,Maya Putri,[[nik|nik_polos|1272156510040000]],[[hp|hp_titik|0812.555.6789]],[[email|email_proton|maya.putri6.uji@proton.me]],api
P007,Andi Wijaya,[[nik|nik_polos|7371152509920000]],[[hp|hp_awalan_0|0857-555-9012]],[[email|email_hotmail|andi.wijaya6.uji@hotmail.com]],web
ref,[[!nik|id_transaksi|TRX-NEW-20241126000001]],[[!hp|telepon_rumah|0215553456]],[[!email|email_kantor|cs@perusahaan.co.id]]
```

=== BERKAS: data/seed_data.yaml ===
```
# Seed untuk development environment
seed:
  customers:
    - name: Lina Sari
      nik: "[[nik|nik_yaml|1671154509970000]]"
      phone: "[[hp|hp_yaml|08125557890]]"
      email: "[[email|email_gmail|lina.sari6.uji@gmail.com]]"
    - name: Hendra Kusuma
      nik: "[[nik|nik_yaml|3276151505860000]]"
      phone: "[[hp|hp_yaml|0812-555-3456]]"
      email: "[[email|email_yahoo|hendra.kusuma6.uji@yahoo.com]]"
    - name: Rina Marlina
      nik: "[[nik|nik_yaml|5171152504980000]]"
      phone: "[[hp|hp_yaml|0813 555 6789]]"
      email: "[[email|email_outlook|rina.marlina10.uji@outlook.com]]"
    - name: Agus Salim
      nik: "[[nik|nik_yaml|3171152509930000]]"
      phone: "[[hp|hp_yaml|+628145551234]]"
      email: "[[email|email_gmail|agus.salim7.uji@gmail.com]]"
    - name: Fitriani Dewi
      nik: "[[nik|nik_yaml|3275156508960000]]"
      phone: "[[hp|hp_yaml|628155556789]]"
      email: "[[email|email_icloud|fitriani.dewi7.uji@icloud.com]]"

  decoys:
    - type: serial
      value: "[[!nik|nomor_seri|SN-DEV-2024-00000002]]"
    - type: fax
      value: "[[!hp|fax|0215556543]]"
    - type: docs
      value: "[[!email|email_contoh|demo@example.net]]"
```

=== BERKAS: dumps/full_export.sql ===
```
-- Full export snapshot
INSERT INTO full_customer_export (id, name, nik, hp, email, created) VALUES
(3001, 'Bambang Sutrisno', '[[nik|nik_sql|3579151505780000]]', '[[hp|hp_sql|08125559012]]', '[[email|email_gmail|bambang.sutrisno7.uji@gmail.com]]', '2024-01-01'),
(3002, 'Sari Indah', '[[nik|nik_sql|1472154509950000]]', '[[hp|hp_sql|0812-555-2345]]', '[[email|email_yahoo|sari.indah7.uji@yahoo.com]]', '2024-01-05'),
(3003, 'Rudi Hartono', '[[nik|nik_sql|5172152504910000]]', '[[hp|hp_sql|0813 555 7890]]', '[[email|email_outlook|rudi.hartono7.uji@outlook.com]]', '2024-01-10'),
(3004, 'Nina Wulandari', '[[nik|nik_sql|1272166510050000]]', '[[hp|hp_sql|+628145552345]]', '[[email|email_gmail|nina.wulandari7.uji@gmail.com]]', '2024-01-15'),
(3005, 'Joko Susilo', '[[nik|nik_sql|3314160101770000]]', '[[hp|hp_sql|628155557890]]', '[[email|email_icloud|joko.susilo7.uji@icloud.com]]', '2024-01-20'),
(3006, 'Maya Putri', '[[nik|nik_sql|1272176510060000]]', '[[hp|hp_sql|0812.555.9012]]', '[[email|email_proton|maya.putri7.uji@proton.me]]', '2024-01-25');

-- Decoy values
-- hash_ref: [[!nik|hash|5e884898da28047151d0e56f8dc62927]]
-- version_str: [[!hp|versi|3.1.555]]
-- system_email: [[!email|email_sistem|backup@system.local]]
```

=== BERKAS: export/final_kontak.tsv ===
```
no	nama	nik	hp	email	catatan
1	Andi Wijaya	[[nik|nik_polos|7371162509930000]]	[[hp|hp_awalan_0|08125551234]]	[[email|email_gmail|andi.wijaya7.uji@gmail.com]]	verifikasi
2	Lina Sari	[[nik|nik_polos|1671164509980000]]	[[hp|hp_strip|0816-555-6789]]	[[email|email_yahoo|lina.sari7.uji@yahoo.com]]	
3	Hendra Kusuma	[[nik|nik_polos|3276161505870000]]	[[hp|hp_spasi|0878 555 9012]]	[[email|email_outlook|hendra.kusuma7.uji@outlook.com]]	prioritas
4	Rina Marlina	[[nik|nik_polos|5171162504990000]]	[[hp|hp_plus62|+628125553456]]	[[email|email_gmail|rina.marlina11.uji@gmail.com]]	
5	Agus Salim	[[nik|nik_polos|3171162509940000]]	[[hp|hp_62|628135556789]]	[[email|email_icloud|agus.salim8.uji@icloud.com]]	
6	Fitriani Dewi	[[nik|nik_polos|3275166508970000]]	[[hp|hp_titik|0814.555.0123]]	[[email|email_proton|fitriani.dewi8.uji@proton.me]]	
7	Bambang Sutrisno	[[nik|nik_polos|3579161505790000]]	[[hp|hp_awalan_0|0812-555-3456]]	[[email|email_hotmail|bambang.sutrisno8.uji@hotmail.com]]	
8	Sari Indah	[[nik|nik_polos|1472164509960000]]	[[hp|hp_spasi|0813 555 6789]]	[[email|email_gmail|sari.indah8.uji@gmail.com]]	
decoy	[[!nik|rekening|1122334455667788]]	[[!hp|kode_area|031]]	[[!email|email_dokumentasi|sample@domain.example]]
```

SELESAI: 20 berkas, 120 positif, 45 pengecoh