=== BERKAS: config/app.yaml ===
```
# Konfigurasi aplikasi layanan pelanggan
app:
  name: layanan-pelanggan
  version: "2.4.1"
  port: 8080
  admin_email: admin.ops.uji@perusahaan-contoh.co.id
  support_contact: [[email|email_gmail|cs.layanan.uji@gmail.com]]
  fallback_hp: [[hp|hp_awalan_62|+62 812 555 7788]]
database:
  host: db.internal.contoh
  port: 5432
  name: app_prod
  user: app_user
  pool_size: 20
  timeout_ms: 30000
feature_flags:
  new_dashboard: true
  beta_checkout: false
  trace_id: [[!nik|uuid|550e8400-e29b-41d4-a716-446655440000]]
logging:
  level: info
  format: json
  retain_days: 14
```

=== BERKAS: config/production.env ===
```
# Environment produksi (jangan commit kredensial asli)
APP_ENV=production
APP_DEBUG=false
APP_URL=https://contoh.internal
DB_HOST=10.20.30.40
DB_PORT=5432
DB_DATABASE=appdb
DB_USERNAME=appuser
DB_PASSWORD=rahasia_contoh
MAIL_FROM=noreply@contoh.internal
OWNER_EMAIL=budi.santoso.uji@yahoo.com
BACKUP_OPERATOR_HP=0813-555-9021
CACHE_DRIVER=redis
REDIS_HOST=127.0.0.1
REDIS_PORT=6379
SESSION_LIFETIME=120
QUEUE_CONNECTION=database
RELEASE_TAG=v2.4.1
BUILD_NUMBER=20240617.3
```

=== BERKAS: data/pelanggan.csv ===
```
id,nama,email,nomor_hp,nik,catatan
1,Andi Wijaya,and i.wijaya.uji@outlook.com,08125550111,3201010000000000,pelanggan baru
2,Siti Rahma,siti.rahma.uji@icloud.com,+628125550222,3201025500000000,aktif
3,Budi Hartono,budi.hartono.uji@proton.me,628135550333,3201031200000000,-
4,Rina Kusuma,rina.kusuma.uji@gmail.com,0813 555 0444,3201044400000000,verifikasi tertunda
5,Dodi Pratama,dodi.pratama.uji@gmail.com,08125550555,3201050000000000,lunas
6,Lestari Ningsih,lestari.n.uji@yahoo.com,628125550666,3201065500000000,komplain
7,,,,
8,Hendra Gunawan,hendra.g.uji@hotmail.com,+628135550777,3201071100000000,baru
9,,,,
10,Maya Sari,maya.sari.uji@gmail.com,08135550888,3201084400000000,aktif
```

=== BERKAS: data/kontak.tsv ===
```
no	nama	lengkap	ref	hp
1	Agus Salim	agus.salim.uji@gmail.com	0812 555 1010
2	Dewi Lestari	dewi.lestari.uji@yahoo.com	+62 813 555 2020
3	Fajar Nugroho	fajar.n.uji@outlook.com	6281255503030
4		Gita Permata	gita.permata.uji@gmail.com	081355504040
5	Hadi Susanto	hadi.s.uji@proton.me	0812-555-5050
6	Indah Purnama	indah.p.uji@gmail.com	628135550606
7	Joko Widodo	joko.w.uji@yahoo.com	0812 555 7070
8	Kartika Sari	kartika.s.uji@icloud.com	+628125550808
9	Lukman Hakim	lukman.h.uji@gmail.com	081355509090
10	Mega Wati	mega.w.uji@hotmail.com	0812 555 1011
11		Nanda Putra	nanda.p.uji@gmail.com	628135551212
12,Oscar Pratama,oscar.p.uji@gmail.com,08125551313
```

=== BERKAS: src/utils/validator.py ===
```python
"""Utilitas validasi data pelanggan."""
import re

POLA_HP = re.compile(r"^(?:\+62|62|0)8[1-9][0-9]{7,10}$")
POLA_NIK = re.compile(r"^[0-9]{16}$")


def validasi_nik(nilai: str) -> bool:
    # contoh NIK fiktif: [[nik|nik_polos|3201010000000000]]
    if not POLA_NIK.match(nilai):
        return False
    return nilai[12:16] == "0000"


def validasi_hp(nilai: str) -> bool:
    bersih = re.sub(r"[\s\-\.]", "", nilai)
    return bool(POLA_HP.match(bersih))


def cari_kontak(teks: str):
    # ditemukan pada log: [[hp|hp_tanpa_awalan|8125551414]]
    hasil = []
    for m in re.finditer(r"8[1-9][0-9]{7,10}", teks):
        hasil.append(m.group(0))
    return hasil


def ambil_email_pelanggan(baris: str):
    # data: [[email|email_gmail|pelanggan.contoh.uji@gmail.com]]
    pola = r"[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}"
    return re.findall(pola, baris)


CONTOH_ID_TRANSAKSI = "ORD-2024-000123"
CONTOH_UUID = "123e4567-e89b-12d3-a456-426614174000"
```

=== BERKAS: src/service/pelanggan.go ===
```go
package service

import (
	"fmt"
	"regexp"
)

// StorePelanggan menyimpan data pelanggan fiktif untuk pengujian.
type StorePelanggan struct {
	Email string
	HP    string
	NIK   string
}

// Seed mengembalikan contoh data uji.
func Seed() []StorePelanggan {
	return []StorePelanggan{
		{
			Email: "agus.salim.uji@gmail.com",
			HP:    "08125551515",
			NIK:   "3201090000000000",
		},
		{
			Email: "dewi.l.uji@yahoo.com",
			HP:    "+628135551616",
			NIK:   "3201105500000000",
		},
	}
}

func CariHP(teks string) []string {
	// regex sederhana untuk nomor seluler Indonesia
	re := regexp.MustCompile(`(?:\+62|62|0)8[1-9][0-9]{7,10}`)
	return re.FindAllString(teks, -1)
}

func ContohLog() string {
	return fmt.Sprintf("pelanggan %s menghubungi %s", "nanda.p.uji@gmail.com", "0812 555 1717")
}

var nomorTiket = "TCK-20240617-998877"
var nomorRekening = "1234567890123456"
```

=== BERKAS: src/app/config.ts ===
```typescript
export interface Kontak {
  nama: string;
  email: string;
  hp: string;
}

export const kontakAdmin: Kontak = {
  nama: "Admin Layanan",
  email: "admin.layanan.uji@gmail.com",
  hp: "+62 812 555 1818",
};

export const kontakDarurat: Kontak = {
  nama: "Tim Support",
  email: "support.tim.uji@outlook.com",
  hp: "08135551919",
};

// contoh dari dokumentasi internal
// email sistem: noreply@contoh.internal
// email perusahaan: it@perusahaan-contoh.co.id

export const DAFTAR_PELANGGAN = [
  { nama: "Rina", email: "rina.k.uji@gmail.com", hp: "628125552020" },
  { nama: "Dodi", email: "dodi.p.uji@yahoo.com", hp: "0813 555 2121" },
  { nama: "Maya", email: "maya.s.uji@icloud.com", hp: "08125552222" },
];

export const VERSI_APP = "2.4.1";
export const BUILD_TIMESTAMP = 1718600000;
```

=== BERKAS: docs/README.md ===
```
# Panduan Integrasi API Pelanggan

Dokumen ini menjelaskan cara mengirim data pelanggan ke layanan kami.

## Format Permintaan

Kirim JSON dengan contoh berikut:

```json
{
  "nama": "Budi Santoso",
  "email": "budi.santoso.uji@gmail.com",
  "hp": "0812 555 2323",
  "nik": "3201110000000000"
}
```

## Catatan

- Untuk pertanyaan, hubungi tim kami di cs.layanan.uji@yahoo.com
- Nomor darurat operasional: +62 813 555 2424
- Jangan kirim email ke noreply@contoh.internal karena tidak dipantau.
- ID tiket contoh: TCK-2024-556677
- Nilai uji: 1234567890123456 (bukan data pribadi, hanya contoh nomor seri)

## Contoh Respons Galat

```json
{"error": "validasi gagal", "kode": 422}
```

Untuk bantuan lebih lanjut, hubungi helpdesk di 021-5551234 (telepon kantor).
```

=== BERKAS: docs/contoh_respons.json ===
```json
{
  "status": "sukses",
  "data": {
    "id_pelanggan": 1001,
    "nama": "Siti Rahma",
    "email": "siti.rahma.uji@gmail.com",
    "nomor_hp": "08125552525",
    "nik": "3201125500000000",
    "alamat": "Jl. Contoh No. 10"
  },
  "meta": {
    "request_id": "550e8400-e29b-41d4-a716-446655440001",
    "waktu": "2024-06-17T10:00:00Z",
    "versi_api": "v3"
  }
}
```

```json
{
  "status": "sukses",
  "data": {
    "id_pelanggan": 1002,
    "nama": "Hendra Gunawan",
    "email": "hendra.g.uji@outlook.com",
    "nomor_hp": "+628135552626",
    "nik": "3201131100000000"
  },
  "meta": {
    "request_id": "a1b2c3d4-0000-0000-0000-000000000000"
  }
}
```
```

=== BERKAS: db/migrations/001_init.sql ===
```sql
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
```

=== BERKAS: db/queries/laporan.sql ===
```sql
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
```

=== BERKAS: fixtures/pelanggan.json ===
```json
[
  {
    "id": 2001,
    "nama": "Lukman Hakim",
    "kontak": {
      "email": "lukman.h.uji@gmail.com",
      "hp": "+628125553232"
    },
    "nik": "3201190000000000",
    "aktif": true
  },
  {
    "id": 2002,
    "nama": "Mega Wati",
    "kontak": {
      "email": "mega.w.uji@proton.me",
      "hp": "0813 555 3333"
    },
    "nik": "3201205500000000",
    "aktif": false
  },
  {
    "id": 2003,
    "nama": "Nanda Putra",
    "kontak": {
      "email": "nanda.p.uji@yahoo.com",
      "hp": "08125553434"
    },
    "nik": "3201211100000000",
    "aktif": true
  },
  {
    "id": 2004,
    "nama": "Oscar Pratama",
    "kontak": {
      "email": "oscar.p.uji@gmail.com",
      "hp": "628135553535"
    },
    "nik": "3201220000000000",
    "aktif": true
  }
]
```

=== BERKAS: fixtures/form_pendaftaran.html ===
```
<!DOCTYPE html>
<html lang="id">
<head>
  <meta charset="utf-8">
  <title>Form Pendaftaran Pelanggan</title>
</head>
<body>
  <h1>Form Pendaftaran</h1>
  <form action="/daftar" method="post">
    <label>Nama: <input type="text" name="nama" placeholder="Budi Santoso"></label>
    <label>Email: <input type="email" name="email" placeholder="budi.santoso.uji@gmail.com"></label>
    <label>Nomor HP: <input type="tel" name="hp" placeholder="0812 555 3636"></label>
    <label>NIK: <input type="text" name="nik" placeholder="3201230000000000"></label>
    <button type="submit">Daftar</button>
  </form>
  <!-- pertanyaan: hubungi cs.layanan.uji@gmail.com -->
  <!-- telepon kantor: 021-5559876 -->
</body>
</html>
```

=== BERKAS: logs/app-2024-06-17.log ===
```
2024-06-17 08:00:01 INFO  server mulai pada port 8080
2024-06-17 08:01:12 INFO  koneksi db berhasil
2024-06-17 08:05:33 INFO  permintaan POST /daftar dari 10.0.0.5
2024-06-17 08:05:33 INFO  data diterima: email=agus.salim.uji@gmail.com hp=08125553737
2024-06-17 08:06:02 WARN  validasi nik gagal untuk 3201240000000000
2024-06-17 08:07:45 INFO  pelanggan baru dibuat id=3001
2024-06-17 08:10:11 INFO  permintaan GET /pelanggan/3001
2024-06-17 08:15:00 INFO  heartbeat ok
2024-06-17 08:20:20 ERROR gagal kirim email ke dewi.lestari.uji@yahoo.com
2024-06-17 08:20:21 INFO  mencoba ulang, kontak darurat 0813 555 3838
2024-06-17 08:25:00 INFO  trace 550e8400-e29b-41d4-a716-446655440002 selesai
2024-06-17 08:30:00 INFO  request_id=abc123def456 selesai
```

=== BERKAS: logs/akses.log ===
```
10.0.0.5 - - [17/Jun/2024:09:00:01] "POST /daftar HTTP/1.1" 200
10.0.0.7 - - [17/Jun/2024:09:01:02] "GET /pelanggan HTTP/1.1" 200
10.0.0.9 - - [17/Jun/2024:09:02:03] "POST /daftar HTTP/1.1" 422
10.0.0.5 - - [17/Jun/2024:09:03:04] "GET /health HTTP/1.1" 200
10.0.0.8 - - [17/Jun/2024:09:04:05] "POST /login HTTP/1.1" 401
10.0.0.5 - - [17/Jun/2024:09:05:06] "GET /pelanggan/3001 HTTP/1.1" 200
10.0.0.7 - - [17/Jun/2024:09:06:07] "GET /favicon.ico HTTP/1.1" 404
10.0.0.9 - - [17/Jun/2024:09:07:08] "POST /daftar HTTP/1.1" 200
10.0.0.5 - - [17/Jun/2024:09:08:09] "GET /health HTTP/1.1" 200
10.0.0.6 - - [17/Jun/2024:09:09:10] "GET /metrics HTTP/1.1" 200
```

=== BERKAS: config/settings.ini ===
```
[umum]
nama_aplikasi = layanan-pelanggan
versi = 2.4.1
lingkungan = staging

[kontak]
email_dukungan = support.tim.uji@outlook.com
telepon_kantor = 021-5551234
email_sistem = noreply@contoh.internal
email_admin = admin.ops.uji@gmail.com

[batas]
maks_permintaan = 100
timeout_detik = 30
ukuran_cache_mb = 256

[debug]
mode = false
trace_id = 9f8e7d6c-5b4a-3210-9876-543210fedcba
```

=== BERKAS: config/database.toml ===
```toml
[server]
host = "0.0.0.0"
port = 8080
timeout = "30s"

[database]
host = "db.internal.contoh"
port = 5432
user = "appuser"
password = "contoh_rahasia"
name = "appdb"
max_connections = 25

[notifikasi]
email_pengirim = "noreply@contoh.internal"
email_ops = "admin.ops.uji@gmail.com"
admin_hp = "+62 813 555 3939"
fallback_hp = "08125554040"

[versi]
aplikasi = "2.4.1"
build = 20240617
```

=== BERKAS: scripts/backup.sh ===
```bash
#!/bin/bash
# Skrip backup harian (contoh)
set -euo pipefail

BACKUP_DIR="/var/backups/app"
TIMESTAMP=$(date +%Y%m%d%H%M%S)
DB_NAME="appdb"

echo "Mulai backup ${DB_NAME} pada ${TIMESTAMP}"

# hubungi operator jika gagal
OPERATOR_EMAIL="ops.tim.uji@gmail.com"
OPERATOR_HP="0813 555 4141"

pg_dump "$DB_NAME" > "${BACKUP_DIR}/${DB_NAME}_${TIMESTAMP}.sql"

if [ $? -eq 0 ]; then
  echo "Backup berhasil"
else
  echo "Backup gagal, hubungi ${OPERATOR_EMAIL} atau ${OPERATOR_HP}"
  exit 1
fi

# nomor tiket contoh: TCK-20240617-123456
# id job: 123e4567-e89b-12d3-a456-426614174001
```

=== BERKAS: scripts/migrate.php ===
```php
<?php
// Skrip migrasi data pelanggan (contoh pengujian)

$kontakAdmin = [
    'email' => 'admin.layanan.uji@gmail.com',
    'hp'    => '08125554242',
];

$pelangganContoh = [
    [
        'nama'  => 'Rina Kusuma',
        'email' => 'rina.kusuma.uji@yahoo.com',
        'hp'    => '+62 813 555 4343',
        'nik'   => '3201254400000000',
    ],
    [
        'nama'  => 'Dodi Pratama',
        'email' => 'dodi.pratama.uji@gmail.com',
        'hp'    => '628125554444',
        'nik'   => '3201260000000000',
    ],
];

// email sistem, bukan pribadi
$emailSistem = 'noreply@contoh.internal';
$emailPerusahaan = 'it@perusahaan-contoh.co.id';

// contoh nomor seri perangkat
$nomorSeri = 'SN-2024-0001-ABCD';
$timestampBuild = 1718600123;
```

=== BERKAS: Dockerfile ===
```
FROM node:20-alpine
WORKDIR /app
COPY package*.json ./
RUN npm ci --omit=dev
COPY . .
ENV APP_ENV=production
ENV APP_PORT=8080
ENV ADMIN_EMAIL=admin.ops.uji@gmail.com
ENV SUPPORT_HP=0813 555 4545
ENV DB_HOST=db.internal.contoh
ENV DB_PORT=5432
EXPOSE 8080
CMD ["node", "src/index.js"]
# catatan: jangan hardcode kredensial asli
# kontak rilis: rilis.tim.uji@outlook.com
```

=== BERKAS: src/chat/percakapan.txt ===
```
[10:00] pelanggan: halo, saya mau tanya status pesanan
[10:01] agen: halo kak, boleh share nomor pesanan?
[10:02] pelanggan: pesanan saya ORD-2024-000777
[10:03] agen: baik, saya cek dulu ya
[10:05] agen: pesanan sudah dikirim kak
[10:06] pelanggan: makasih. kalau ada kendala saya hubungi ke mana?
[10:07] agen: bisa ke cs.layanan.uji@gmail.com atau 08125554646
[10:08] pelanggan: oke, email pribadi saya nanda.p.uji@yahoo.com ya
[10:09] agen: siap kak, sudah kami catat
[10:10] pelanggan: nomor hp saya +628135554747
[10:11] agen: terima kasih, pesanan diteruskan
[10:12] pelanggan: NIK saya 3201270000000000 kalau perlu verifikasi
[10:13] agen: baik kak, data sudah kami terima
[10:14] pelanggan: oh iya, nomor tiket komplain saya TCK-2024-778899
[10:15] agen: terima kasih atas informasinya
```

=== BERKAS: config/legacy.ini ===
```
; konfigurasi lama yang masih dipakai
[app]
env=staging
debug=0
version=2.3.9

[owner]
email=budi.santoso.uji@gmail.com
hp=08125554848
nik=3201281100000000

[cs]
email=cs.layanan.uji@yahoo.com
hp=+62 813 555 4949

[sistem]
email_sistem=noreply@contoh.internal
telepon_kantor=021-5554321
trace=550e8400-e29b-41d4-a716-446655440003

[catatan]
; NIK lama pelanggan: 3201290000000000
; nomor rekening contoh: 1122334455667788
```

=== BERKAS: README-ops.md ===
```
# Catatan Operasional (fiktif)

Dokumen ini untuk tim ops internal.

## Kontak Penting

- Admin aplikasi: admin.ops.uji@gmail.com
- CS layanan: cs.layanan.uji@yahoo.com
- Nomor darurat: 0813 555 5050

## Prosedur

1. Cek log di `/var/log/app/app.log`
2. Jika error, hubungi `support.tim.uji@outlook.com`
3. Eskalasi ke nomor +62 812 555 5151

## Contoh Data Uji

- Pelanggan: Rina Kusuma, email rina.kusuma.uji@gmail.com, hp 08125555252
- Pelanggan: Dodi Pratama, email dodi.pratama.uji@yahoo.com, hp 628135555353
- NIK contoh: 3201304400000000

## Catatan

- Nomor ID build: 20240617.3
- UUID job: a1b2c3d4-e5f6-7890-abcd-ef1234567890
- Telepon kantor: 021-5558765
- Email sistem: noreply@contoh.internal
```

SELESAI: 20 berkas, 46 positif, 24 pengecoh