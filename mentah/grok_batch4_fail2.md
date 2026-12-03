=== BERKAS: docs/contoh-data-pengguna.md ===
```
# Contoh Data Pengguna (Fiktif)

Dokumen ini berisi contoh data untuk keperluan pengujian internal.
Semua nilai di bawah ini bersifat fiktif dan tidak merujuk ke individu nyata.

## Data Identitas

| Field          | Nilai                                      |
|----------------|--------------------------------------------|
| NIK            | [[nik|nik_polos|3201014501990000]]         |
| Nama           | Budi Santoso Uji                           |
| Tanggal Lahir  | 05-01-1999                                 |
| Nomor HP       | [[hp|hp_spasi|0812 555 6789]]              |
| Email          | [[email|email_gmail|budi.santoso.uji@gmail.com]] |

Catatan: NIK di atas menggunakan kode wilayah Jawa Barat yang valid secara struktur.

## Pengecoh yang sering muncul

- Nomor kartu ATM: [[!nik|rekening|1234567890123456]]
- UUID transaksi: [[!nik|uuid|a1b2c3d4-e5f6-7890-abcd-ef1234567890]]
- Telepon kantor: [[!hp|telpon_rumah|021-5551234]]
- Email sistem: [[!email|noreply|noreply@perusahaan.uji.co.id]]
- Versi build: [[!hp|versi|202312011234]]
```

=== BERKAS: README.md ===
```
# Proyek Pemindai Data Pribadi

Alat sederhana untuk mendeteksi NIK, nomor HP, dan email pribadi di repositori kode.

## Cara Menjalankan

```bash
python scanner.py --path ./src
```

## Contoh Output

Saat menemukan data, alat akan menampilkan:

```
[FOUND] NIK di berkas config/user.yaml: [[nik|nik_dalam_teks|3174056002850000]]
[FOUND] HP di log/app.log: [[hp|hp_awalan_62|62815551234]]
[FOUND] Email di docs/contact.md: [[email|email_yahoo|siti.rahayu.uji@yahoo.com]]
```

## Data Uji Internal

Jangan gunakan data nyata. Contoh NIK fiktif yang aman:

- [[nik|nik_polos|3302121508900000]]
- [[nik|nik_kutip|"3578017103950000"]]

Contoh nomor yang **bukan** NIK:

- Nomor rekening: [[!nik|rekening|9876543210987654]]
- Timestamp Unix panjang: [[!nik|timestamp|1701234567890123]]
- Hash pendek: [[!nik|hash|deadbeefcafebabe]]

## Kontribusi

Silakan buka issue jika menemukan false positive.
Hubungi maintainer di [[email|email_outlook|maintainer.uji@outlook.com]] untuk pertanyaan.
```

=== BERKAS: tests/fixtures/users.json ===
```
{
  "users": [
    {
      "id": 1,
      "nik": "[[nik|nik_polos|3201014501990000]]",
      "phone": "[[hp|hp_awalan_0|08125556789]]",
      "email": "[[email|email_gmail|andi.pratama.uji@gmail.com]]",
      "note": "data fiktif"
    },
    {
      "id": 2,
      "ref": "[[!nik|uuid|550e8400-e29b-41d4-a716-446655440000]]",
      "phone": "[[!hp|telpon_rumah|022-1234567]]",
      "email": "[[!email|domain_perusahaan|support@pt-contoh.uji.id]]",
      "amount": "[[!hp|nominal|1500000]]"
    },
    {
      "id": 3,
      "identity": "[[nik|nik_dalam_teks|3471042204980000]]",
      "mobile": "+62 [[hp|hp_spasi_strip|812-555-4321]]",
      "mail": "[[email|email_icloud|dewi.lestari.uji@icloud.com]]"
    }
  ],
  "meta": {
    "generated": "2024-11-01",
    "checksum": "[[!nik|hash|9f86d081884c7d659a2feaa0c55ad015]]"
  }
}
```

=== BERKAS: docs/api-examples.md ===
```
# Contoh Payload API

## Create User

```http
POST /api/v1/users
Content-Type: application/json

{
  "nik": "[[nik|nik_polos|3174056002850000]]",
  "phone_number": "[[hp|hp_awalan_62|628125551234]]",
  "email": "[[email|email_proton|rudi.hermawan.uji@proton.me]]"
}
```

## Response sukses

```json
{
  "status": "created",
  "user_id": "[[!nik|uuid|f47ac10b-58cc-4372-a567-0e02b2c3d479]]",
  "message": "User berhasil dibuat"
}
```

## Error contoh

Jika NIK sudah terdaftar:

```
Error: NIK [[nik|nik_polos|3302121508900000]] sudah digunakan
```

Catatan internal: nomor HP di log sering muncul tanpa awalan, contoh:
[[hp|hp_tanpa_awalan|8125559876]]
```

=== BERKAS: tests/fixtures/sample_log.txt ===
```
2024-10-15 08:23:11 INFO  User login success uid=1001
2024-10-15 08:23:12 DEBUG session_id=[[!nik|uuid|6ba7b810-9dad-11d1-80b4-00c04fd430c8]]
2024-10-15 08:24:01 WARN  Suspicious activity from phone [[hp|hp_spasi|0813 555 1122]]
2024-10-15 08:25:33 INFO  Profile updated for nik=[[nik|nik_polos|3201014501990000]]
2024-10-15 08:26:00 ERROR Failed to send email to [[email|email_gmail|tono.wijaya.uji@gmail.com]]
2024-10-15 08:27:14 INFO  Payment received amount=[[!hp|nominal|250000]]
2024-10-15 08:28:02 DEBUG card_number=[[!nik|rekening|4111111111111111]]
2024-10-15 08:29:45 INFO  Contact updated: [[hp|hp_awalan_0|08565553456]]
2024-10-15 08:30:11 INFO  System email sent from [[!email|noreply|noreply@sistem.uji.local]]
2024-10-15 08:31:00 DEBUG build_id=[[!hp|versi|202410150831]]
```

=== BERKAS: docs/panduan-pengujian.md ===
```
# Panduan Pengujian Scanner

Dokumen ini menjelaskan cara membuat data uji yang aman.

## Aturan Nilai Fiktif

1. NIK harus diakhiri 0000
2. Nomor HP harus mengandung 555
3. Email lokal part berakhiran .uji

## Contoh Positif

- NIK: [[nik|nik_polos|3578017103950000]]
- HP dengan +62: [[hp|hp_plus62|+62815557654]]
- HP dengan strip: [[hp|hp_strip|0812-555-8899]]
- Email: [[email|email_hotmail|linda.sari.uji@hotmail.com]]

## Contoh Negatif (Pengecoh)

- Nomor rekening bank: [[!nik|rekening|1234567890123456]]
- ID transaksi panjang: [[!nik|id_transaksi|TRX2024110112345678]]
- Telepon rumah: [[!hp|telpon_rumah|0215556789]]
- Email kantor: [[!email|domain_perusahaan|admin@contoh-perusahaan.uji.id]]
- Nomor versi: [[!hp|versi|1.2.555]]
- Tanggal numerik: [[!hp|tanggal|20241101]]
- Hash MD5: [[!nik|hash|5d41402abc4b2a76b9719d911017c592]]
```

=== BERKAS: tests/fixtures/config_sample.yaml ===
```
# Konfigurasi contoh untuk environment testing
app:
  name: scanner-test
  version: "1.4.2"

users:
  - name: "Ahmad Fauzi Uji"
    nik: "[[nik|nik_polos|3201014501990000]]"
    phone: "[[hp|hp_awalan_62|628125559988]]"
    email: "[[email|email_gmail|ahmad.fauzi.uji@gmail.com]]"

  - name: "Sari Dewi Uji"
    identity_number: "[[nik|nik_dalam_teks|3174056002850000]]"
    mobile: "[[hp|hp_spasi|0813 555 3344]]"
    contact_email: "[[email|email_yahoo|sari.dewi.uji@yahoo.com]]"

# Pengecoh
database:
  connection_id: "[[!nik|uuid|123e4567-e89b-12d3-a456-426614174000]]"
  backup_phone: "[[!hp|telpon_rumah|024-5551234]]"
  admin_email: "[[!email|noreply|admin@internal.uji.local]]"
  serial_number: "[[!nik|nomor_seri|SN-2024-987654321012]]"
```

=== BERKAS: docs/faq.md ===
```
# FAQ Scanner Data Pribadi

## Apakah nomor rekening akan terdeteksi sebagai NIK?

Tidak seharusnya. Nomor rekening biasanya 16 digit tapi bukan NIK.
Contoh yang benar-benar bukan NIK:

[[!nik|rekening|6013012345678901]]

## Bagaimana dengan nomor HP kantor?

Nomor tetap/rumah tidak dianggap data pribadi seluler.
Contoh: [[!hp|telpon_rumah|0271-555678]]

## Email perusahaan?

Email dengan domain perusahaan atau instansi tidak dihitung pribadi.
Contoh: [[!email|domain_perusahaan|helpdesk@universitas-contoh.uji.ac.id]]

## Contoh data yang harus terdeteksi

- NIK: [[nik|nik_polos|3302121508900000]]
- HP: [[hp|hp_tanpa_awalan|8125552211]]
- Email: [[email|email_outlook|rini.wulandari.uji@outlook.com]]

## Lain-lain

Kadang muncul angka panjang dari timestamp:
[[!nik|timestamp|1699999999999999]]

Atau nomor build:
[[!hp|versi|build-555123]]
```

=== BERKAS: tests/fixtures/form_data.csv ===
```
id,nama,nik,telepon,email,catatan
1,Budi Santoso Uji,[[nik|nik_polos|3201014501990000]],[[hp|hp_awalan_0|08125556789]],[[email|email_gmail|budi.santoso.uji@gmail.com]],aktif
2,Siti Aminah Uji,[[nik|nik_polos|3471042204980000]],[[hp|hp_spasi_strip|0813-555-4455]],[[email|email_icloud|siti.aminah.uji@icloud.com]],verifikasi
3,Ref User,[[!nik|uuid|a0b1c2d3e4f5678901234567890abcde]],[[!hp|nominal|500000]],[[!email|noreply|system@test.uji.local]],dummy
4,Andi Wijaya Uji,[[nik|nik_polos|3578017103950000]],[[hp|hp_plus62|+62815557654]],[[email|email_proton|andi.wijaya.uji@proton.me]],baru
5,Kartu Dummy,[[!nik|rekening|5212345678901234]],[[!hp|telpon_rumah|021-5559988]],[[!email|domain_perusahaan|info@pt-dummy.uji.co.id]],pengecoh
```

=== BERKAS: docs/contoh-log-chat.md ===
```
# Contoh Percakapan CS (Fiktif)

Agent: Selamat pagi, ada yang bisa dibantu?
Customer: Saya mau update nomor HP saya.
Agent: Silakan sebutkan NIK dan nomor HP baru.

Customer: NIK saya [[nik|nik_polos|3174056002850000]], HP baru [[hp|hp_spasi|0812 555 7788]]
Agent: Terima kasih. Email terdaftar masih [[email|email_gmail|customer.uji@gmail.com]] ya?

Customer: Iya. Kemarin ada notifikasi dari nomor aneh [[!hp|telpon_rumah|0215551234]]
Agent: Itu nomor kantor kami. Jangan khawatir.

Customer: Oke. Oh iya, saya juga dapat email dari [[!email|noreply|noreply@bank-contoh.uji.id]]
Agent: Itu email otomatis sistem, bukan personal.

Catatan internal agent:
- User ID: [[!nik|id_transaksi|USR-20241115-000123]]
- Session: [[!nik|uuid|c9a2f4e1-8b3d-4f7a-9e2c-1d5b6a7f8e9d]]
```

=== BERKAS: tests/fixtures/env_sample.env ===
```
# Environment variables for test environment
APP_ENV=testing
DEBUG=true

# User data examples (fictitious)
TEST_USER_NIK=[[nik|nik_polos|3201014501990000]]
TEST_USER_PHONE=[[hp|hp_awalan_62|628135554321]]
TEST_USER_EMAIL=[[email|email_yahoo|test.user.uji@yahoo.com]]

# System values (should not match as personal)
DB_CONNECTION_ID=[[!nik|uuid|550e8400-e29b-41d4-a716-446655440000]]
SUPPORT_PHONE=[[!hp|telpon_rumah|021-5554321]]
NOREPLY_EMAIL=[[!email|noreply|noreply@app.uji.local]]
BUILD_NUMBER=[[!hp|versi|20241115001]]
SERIAL=[[!nik|nomor_seri|DEV-SN-987654321098]]
```

=== BERKAS: docs/struktur-data.md ===
```
# Struktur Data Identitas

## NIK

Format resmi 16 digit:
PPKKCCDDMMYYXXXX

Contoh valid struktur (fiktif):
[[nik|nik_polos|3302121508900000]]
[[nik|nik_polos|3578017103950000]]

## Nomor HP

Variasi penulisan yang sering muncul di data:

- [[hp|hp_awalan_0|08125551234]]
- [[hp|hp_awalan_62|628125556789]]
- [[hp|hp_plus62|+628135554321]]
- [[hp|hp_spasi|0812 555 9876]]
- [[hp|hp_strip|0813-555-1122]]

## Email Pribadi

Hanya domain publik:
[[email|email_gmail|contoh.uji@gmail.com]]
[[email|email_outlook|contoh.uji@outlook.com]]
[[email|email_icloud|contoh.uji@icloud.com]]

## Yang Bukan

- Email domain sendiri: [[!email|domain_perusahaan|user@perusahaan.uji.id]]
- Nomor rekening: [[!nik|rekening|1234567890123456]]
- ID panjang: [[!nik|id_transaksi|ORD2024111500001234]]
```

=== BERKAS: tests/fixtures/sample.sql ===
```
-- Fixture data untuk testing
-- Semua nilai fiktif

INSERT INTO users (id, nik, phone, email, created_at) VALUES
(1, '[[nik|nik_polos|3201014501990000]]', '[[hp|hp_awalan_0|08125556789]]', '[[email|email_gmail|budi.santoso.uji@gmail.com]]', '2024-01-15'),
(2, '[[nik|nik_polos|3471042204980000]]', '[[hp|hp_spasi|0813 555 4455]]', '[[email|email_yahoo|siti.aminah.uji@yahoo.com]]', '2024-02-20'),
(3, '[[nik|nik_polos|3174056002850000]]', '[[hp|hp_plus62|+62815557654]]', '[[email|email_proton|andi.wijaya.uji@proton.me]]', '2024-03-10');

-- Data pengecoh
INSERT INTO system_logs (ref_id, note) VALUES
('[[!nik|uuid|f47ac10b-58cc-4372-a567-0e02b2c3d479]]', 'session started'),
('[[!nik|rekening|4111111111111111]]', 'card validation'),
('[[!hp|nominal|1000000]]', 'payment amount'),
('[[!email|noreply|system@db.uji.local]]', 'auto notification');
```

=== BERKAS: docs/changelog.md ===
```
# Changelog

## [1.2.0] - 2024-11-01

### Added
- Deteksi NIK dengan format variasi
- Support nomor HP tanpa awalan

### Fixed
- False positive pada UUID panjang
- False positive pada email noreply

### Testing Notes
Data uji yang digunakan saat regresi:
- NIK: [[nik|nik_polos|3302121508900000]]
- HP: [[hp|hp_awalan_62|628125559988]]
- Email: [[email|email_gmail|regresi.uji@gmail.com]]

Pengecoh yang harus diabaikan:
- [[!nik|hash|e3b0c44298fc1c149afbf4c8996fb924]]
- [[!hp|versi|v1.2.0-555]]
- [[!email|domain_perusahaan|qa@tim-internal.uji.id]]
```

=== BERKAS: tests/fixtures/readme_test.md ===
```
# Fixture README

Berkas ini digunakan sebagai fixture untuk unit test dokumentasi.

## Sample Values

NIK sample: [[nik|nik_polos|3578017103950000]]
Phone sample: [[hp|hp_strip|0812-555-3344]]
Email sample: [[email|email_hotmail|fixture.uji@hotmail.com]]

## Non-matching samples

- Card: [[!nik|rekening|6011000990139424]]
- Phone fixed: [[!hp|telpon_rumah|031-5556789]]
- System mail: [[!email|noreply|do-not-reply@fixture.uji.local]]
- Build: [[!hp|versi|20241101.555]]
- Serial: [[!nik|nomor_seri|FX-2024-123456789012]]
```

=== BERKAS: docs/contoh-toml.md ===
```
# Contoh file konfigurasi TOML (dokumentasi)

```toml
[user]
nik = "[[nik|nik_polos|3201014501990000]]"
phone = "[[hp|hp_awalan_0|08125559876]]"
email = "[[email|email_gmail|toml.user.uji@gmail.com]]"

[system]
id = "[[!nik|uuid|6ba7b810-9dad-11d1-80b4-00c04fd430c8]]"
support_phone = "[[!hp|telpon_rumah|021-5558877]]"
from_email = "[[!email|noreply|config@system.uji.local]]"
version = "[[!hp|versi|1.0.555]]"
```

Nilai di atas hanya contoh dokumentasi.
```

=== BERKAS: tests/fixtures/data.tsv ===
```
id	nik	hp	email	type
1	[[nik|nik_polos|3174056002850000]]	[[hp|hp_spasi|0812 555 6677]]	[[email|email_icloud|tsv.user.uji@icloud.com]]	real
2	[[nik|nik_polos|3471042204980000]]	[[hp|hp_awalan_62|628135554455]]	[[email|email_outlook|tsv.user2.uji@outlook.com]]	real
3	[[!nik|uuid|123e4567-e89b-12d3-a456-426614174000]]	[[!hp|nominal|750000]]	[[!email|domain_perusahaan|tsv@perusahaan.uji.id]]	dummy
4	[[!nik|rekening|5555444433332222]]	[[!hp|telpon_rumah|022-555123]]	[[!email|noreply|noreply@tsv.uji.local]]	pengecoh
```

=== BERKAS: docs/contoh-komentar-kode.md ===
```
# Contoh Komentar di Kode

```python
# User data untuk testing
# NIK: [[nik|nik_polos|3302121508900000]]
# Phone: [[hp|hp_tanpa_awalan|8125557788]]
# Email: [[email|email_gmail|komentar.uji@gmail.com]]

# Jangan gunakan data berikut sebagai personal:
# card = "[[!nik|rekening|4111111111111111]]"
# office_phone = "[[!hp|telpon_rumah|024-5554321]]"
# system_email = "[[!email|noreply|bot@internal.uji.local]]"
```

```js
// Contoh di JavaScript
const sampleNik = "[[nik|nik_polos|3578017103950000]]";
const sampleHp = "[[hp|hp_plus62|+62815551234]]";
const sampleEmail = "[[email|email_yahoo|js.sample.uji@yahoo.com]]";

// Pengecoh
const txId = "[[!nik|id_transaksi|TXN-20241115-987654]]";
const amount = "[[!hp|nominal|999000]]";
```
```

=== BERKAS: tests/fixtures/xml_sample.xml ===
```
<?xml version="1.0" encoding="UTF-8"?>
<users>
  <user id="1">
    <nik>[[nik|nik_polos|3201014501990000]]</nik>
    <phone>[[hp|hp_awalan_0|08125553456]]</phone>
    <email>[[email|email_gmail|xml.user.uji@gmail.com]]</email>
  </user>
  <user id="2">
    <nik>[[nik|nik_polos|3174056002850000]]</nik>
    <phone>[[hp|hp_spasi_strip|0813-555-9988]]</phone>
    <email>[[email|email_proton|xml.user2.uji@proton.me]]</email>
  </user>
  <system>
    <ref>[[!nik|uuid|a1b2c3d4-e5f6-7890-abcd-ef1234567890]]</ref>
    <support>[[!hp|telpon_rumah|021-5556677]]</support>
    <mail>[[!email|noreply|xml-system@test.uji.local]]</mail>
    <serial>[[!nik|nomor_seri|XML-SN-123456789012]]</serial>
  </system>
</users>
```

=== BERKAS: docs/contoh-html.md ===
```
# Contoh Markup HTML (Dokumentasi)

```html
<form>
  <label>NIK:</label>
  <input value="[[nik|nik_polos|3471042204980000]]">

  <label>HP:</label>
  <input value="[[hp|hp_awalan_62|628125557766]]">

  <label>Email:</label>
  <input value="[[email|email_outlook|html.form.uji@outlook.com]]">
</form>

<!-- Pengecoh di komentar -->
<!-- card: [[!nik|rekening|5212345678901234]] -->
<!-- fixed: [[!hp|telpon_rumah|0274-555123]] -->
<!-- sys: [[!email|domain_perusahaan|form@instansi.uji.go.id]] -->
```
```

SELESAI: 20 berkas, 42 positif, 48 pengecoh