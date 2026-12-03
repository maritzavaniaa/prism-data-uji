=== BERKAS: README.md ===

```
# Layanan Verifikasi Identitas Warga

Repositori ini berisi modul validasi dokumen kependudukan dan notifikasi pengguna.

## Contoh Payload Validasi

Gunakan struktur JSON berikut saat menguji endpoint `/v1/kyc/check`:

```json
{
  "nik": "[[nik|nik_polos|3171011205900000]]",
  "telepon": "[[hp|hp_spasi|0812 555 4321]]",
  "surel": "[[email|email_gmail|andi.wijaya.uji@gmail.com]]",
  "ref_transaksi": "[[!nik|id_transaksi|9988776655443322]]"
}

```

## Kontak Tim Pengembang

Untuk laporan gangguan sistem, kirimkan tiket ke [[!email|email_perusahaan|devops@nusantara-teknologi.co.id]] atau hubungi ekstensi kantor [[!hp|telepon_kantor|0215550199]].

Pastikan kredensial produksi tidak pernah dimasukkan ke dalam berkas konfigurasi lokal.

```

=== BERKAS: docs/api_onboarding.md ===

```

# Panduan Integrasi Mitra Baru

Dokumen ini menjelaskan format standar pengiriman data calon nasabah.

## Format Kolom CSV

1. `col_1`: Nama lengkap sesuai kartu identitas
2. `col_2`: Nomor Induk Kependudukan (16 digit)
3. `col_3`: Nomor seluler aktif
4. `col_4`: Alamat email pribadi

Contoh baris valid:
`Ratna Sari,[[nik|nik_polos|3273055408920000]],[[hp|hp_plus62|+628575558812]],[[email|email_yahoo|ratna.sari.uji@yahoo.com]]`

## Catatan Pengecualian

Jangan tertukar antara nomor induk dengan nomor rekening virtual seperti `[[!nik|nomor_rekening|8801223344556677]]`.
Untuk pertanyaan dokumentasi, silakan baca panduan umum atau kirim pesan ke [[!email|email_dokumentasi|docs@contoh-api.id]].

```

=== BERKAS: tests/fixtures/users_seed.json ===

```

[
{
"id": "usr_01",
"col_7": "[[nik|nik_polos|3372011803890000]]",
"phone": "[[hp|hp_strip|0813-555-7744]]",
"mail": "[[email|email_outlook|bambang.p.uji@outlook.com]]",
"active": true
},
{
"id": "usr_02",
"col_7": "[[nik|nik_polos|3578046109950000]]",
"phone": "[[hp|hp_62_polos|628215550933]]",
"mail": "[[email|email_icloud|siti.aminah.uji@icloud.com]]",
"active": false
},
{
"id": "usr_03",
"col_7": "[[!nik|nomor_seri|4455667788990011]]",
"phone": "[[!hp|nominal_uang|1250055500]]",
"mail": "[[!email|email_sistem|noreply@aplikasi-uji.internal]]",
"active": true
}
]

```

=== BERKAS: tests/fixtures/customer_profile.yaml ===

```

---

fixture_name: profil_pelanggan_utama
metadata:
created_at: "2026-11-15"
version_tag: "[[!hp|versi_rilis|20265551115]]"

records:

* ref: "data_a"
identitas: "[[nik|nik_polos|3404072511910000]]"
kontak_hp: "[[hp|hp_titik|0878.555.2190]]"
kontak_email: "[[email|email_proton|dimas.putra.uji@proton.me]]"
* ref: "data_b"
identitas: "[[nik|nik_polos|5171024902940000]]"
kontak_hp: "[[hp|hp_tanpa_awalan|8195556401]]"
kontak_email: "[[email|email_hotmail|putri.melati.uji@hotmail.com]]"
* ref: "decoy_entry"
identitas: "[[!nik|hash_sha|a9b8c7d6e5f43210]]"
kontak_email: "[[!email|email_kampus|akademik@kampus-contoh.ac.id]]"

```

=== BERKAS: tests/fixtures/kyc_samples.csv ===

```

id,nama,x,y,z,keterangan
1,Hendra Gunawan,[[nik|nik_polos|3171010506870000]],[[hp|hp_polos|08115553029]],[[email|email_gmail|hendra.g.uji@gmail.com]],pelanggan tetap
2,Wulan Dari,[[nik|nik_polos|3273056710930000]],[[hp|hp_62_spasi|62 852 555 9910]],[[email|email_yahoo|wulan.dari.uji@yahoo.com]],akun baru
3,System Test,[[!nik|timestamp_mikro|1796281100554433]],[[!hp|kode_pos_panjang|1645550012]],[[!email|email_perusahaan|qa@perusahaan-tiruan.com]],baris pengecoh
4,Rizky Fauzi,[[nik|nik_polos|3372011404960000]],[[hp|hp_strip|+62-815-555-4820]],[[email|email_gmail|rizky.fauzi.uji@gmail.com]],verified

```

=== BERKAS: docs/TROUBLESHOOTING.md ===

```

# Pemecahan Masalah Sinkronisasi Data

Jika proses impor gagal dengan kode galat `ERR_INVALID_FORMAT`, periksa beberapa hal berikut.

## 1. Format Nomor Telepon

Sistem menerima awalan `08`, `628`, atau `+628`. Contoh nomor yang valid di pengujian lokal:

* `[[hp|hp_spasi|0896 555 1122]]`
* `[[hp|hp_plus62|+628125557788]]`

Hindari memasukkan nomor telepon meja layanan seperti `[[!hp|telepon_rumah|0274555901]]` pada kolom seluler.

## 2. Validasi Identitas

Setiap entri wajib menyertakan 16 digit NIK, misalnya `nik=[[nik|nik_tertanam|3578042908880000]]`.
Apabila log menampilkan ID sesi `[[!nik|id_sesi|1020304050607080]]`, abaikan karena itu bukan identitas pengguna.

## 3. Bantuan Lanjutan

Hubungi admin pusat di [[!email|email_instansi|admin@layanan-publik.go.id]] atau kirim sampel ke [[email|email_outlook|penguji.sistem.uji@outlook.com]].

```

=== BERKAS: tests/test_parser_payload.py ===

```

import pytest

SAMPLE_RAW_TEXT = """
Pelapor: Bagas Pratama
NIK: [[nik|nik_label|3404071101900000]]
No HP: [[hp|hp_polos|08225558374]]
Email: [[email|email_gmail|bagas.pratama.uji@gmail.com]]
Ref Tagihan: [[!nik|nomor_va|7008112233445566]]
"""

DECOY_CONFIG = {
"batch_code": "[[!hp|kode_batch|BATCH5552026]]",
"support_mail": "[[!email|email_sistem|bot@sistem-otomatis.org]]",
}

def test_extract_fields():
assert "3404071101900000" in SAMPLE_RAW_TEXT
assert len(DECOY_CONFIG) == 2

```

=== BERKAS: tests/fixtures/mock_contacts.tsv ===

```

kode	label	data_a	data_b	data_c	catatan
K01	utama	[[nik|nik_polos|5171025207910000]]	[[hp|hp_titik|0813.555.4490]]	[[email|email_icloud|linda.kusuma.uji@icloud.com]]	aktif
K02	cadangan	[[nik|nik_polos|3171012012850000]]	[[hp|hp_tanpa_awalan|8575551928]]	[[email|email_proton|fajar.nugroho.uji@proton.me]]	aktif
K03	dummy	[[!nik|nomor_kartu|5200112233445566]]	[[!hp|nominal_uang|750055500]]	[[!email|email_contoh|user@example.com]]	nonaktif

```

=== BERKAS: docs/security_policy.txt ===

```

KEBIJAKAN PENANGANAN DATA SENSITIF (REVISI 2026)

1. Ruang Lingkup
Seluruh pengembang dilarang menyimpan data asli pelanggan di repositori kode.
Gunakan hanya data tiruan seperti contoh berikut:

* Contoh NIK: [[nik|nik_polos|3273050903940000]]
* Contoh Telepon: [[hp|hp_62_strip|62-811-555-6543]]
* Contoh Surel: [[email|email_yahoo|dian.permata.uji@yahoo.com]]

2. Pelaporan Insiden
Jika menemukan kebocoran data pada log aplikasi, segera laporkan ke petugas keamanan informasi melalui alamat [[!email|email_perusahaan|security@korporasi-tiruan.co.id]].
3. Pengenal Teknis
Nomor tiket audit internal berbentuk 16 karakter heksadesimal seperti [[!nik|uuid_pendek|f1e2d3c4b5a69788]] dan kode rilis [[!hp|nomor_versi|20265550101]] tidak dikategorikan sebagai data pribadi.

```

=== BERKAS: tests/fixtures/form_submission.xml ===

```

```
Galih Saputra
[[nik|nik_polos|3372012705890000]]
[[hp|hp_plus62|+628585552310]]
[[email|email_hotmail|galih.saputra.uji@hotmail.com]]


Arsip Sistem
[[!nik|id_dokumen|9001800270036004]]
[[!hp|ekstensi_pbx|0215558800]]
[[!email|email_sistem|archive@arsip-kantor.id]]

```

```

=== BERKAS: docs/CHANGELOG.md ===

```

# Catatan Perubahan

## [2.4.0] - 2026-11-28

### Ditambahkan

* Dukungan pemrosesan atribut `nik_pemohon` pada formulir pendaftaran daring.
* Pengujian otomatis menggunakan akun simulasi [[email|email_gmail|teguh.santoso.uji@gmail.com]] dan nomor [[hp|hp_spasi|0812 555 9012]].

### Diperbaiki

* Perbaikan bug pembacaan NIK yang diapit tanda kutip seperti `"[[nik|nik_tertanam|3578046304970000]]"`.
* Mengabaikan nilai hash transaksi `[[!nik|hash_md5|5d41402abc4b2a76]]` agar tidak memicu peringatan palsu.

## [2.3.1] - 2026-10-14

### Diubah

* Pembaruan alamat kontak dukungan menjadi [[!email|email_perusahaan|helpdesk@pt-contoh-digital.com]].

```

=== BERKAS: tests/fixtures/legacy_export.ini ===

```

[pelanggan_lama]
kode_ref = REF-009
identitas = [[nik|nik_polos|3404070208860000]]
telepon = [[hp|hp_polos|08775553311]]
email = [[email|email_gmail|nurul.hidayah.uji@gmail.com]]

[konfigurasi_server]
serial_mesin = [[!nik|nomor_seri|1122334455667788]]
port_cadangan = [[!hp|nomor_port_panjang|80805559090]]
admin_mail = [[!email|email_sistem|root@server-lokal.net]]

```

=== BERKAS: tests/fixtures/webhook_event.js ===

```

const mockWebhookEvent = {
eventId: "evt_2026_09",
traceChecksum: "[[!nik|hash_hex|c4ca4238a0b92382]]",
payload: {
nama: "Yoga Pratama",
nik: "[[nik|nik_polos|5171021611920000]]",
hp: "[[hp|hp_62_spasi|62 819 555 7120]]",
email: "[[email|email_outlook|yoga.pratama.uji@outlook.com]]",
invoiceNominal: "[[!hp|nominal_uang|4500555000]]"
},
notifier: "[[!email|email_sistem|webhook@layanan-contoh.io]]"
};

module.exports = { mockWebhookEvent };

```

=== BERKAS: docs/data_dictionary.md ===

```

# Kamus Data Repositori

Tabel di bawah ini mendefinisikan skema utama yang digunakan pada layanan antrean pesan.

| Nama Field | Tipe | Contoh Nilai | Keterangan |
| --- | --- | --- | --- |
| `user_nik` | string(16) | `[[nik | nik_polos |
| `mobile_no` | string | `[[hp | hp_strip |
| `personal_mail` | string | `[[email | email_yahoo |
| `ledger_account` | string(16) | `[[!nik | nomor_rekening |
| `corp_contact` | string | `[[!email | email_perusahaan |

```

=== BERKAS: tests/fixtures/sample_form.html ===

```

Pratinjau Formulir Pendaftaran

NIK:

Nomor Seluler:

Email Pribadi:

Bantuan: [[!email|email_instansi|cs@portal-layanan.go.id]] | Telp: [[!hp|telepon_rumah|0225551234]]

```

=== BERKAS: tests/fixtures/seed_data.sql ===

```

-- Fixture data untuk pengujian integrasi database
INSERT INTO pengguna (id, nama, col_7, no_telp, surel) VALUES
(1, 'Eka Wulandari', '[[nik|nik_polos|3372016206940000]]', '[[hp|hp_plus62|+628135559944]]', '[[email|email_proton|eka.wulandari.uji@proton.me]]'),
(2, 'Dedi Kurniawan', '[[nik|nik_polos|3578040812880000]]', '[[hp|hp_tanpa_awalan|8215553300]]', '[[email|email_gmail|dedi.kurniawan.uji@gmail.com]]');

INSERT INTO audit_log (id, ref_code, nilai_metric, penerima) VALUES
(10, '[[!nik|id_transaksi|6677889900112233]]', '[[!hp|nominal_uang|8900555000]]', '[[!email|email_sistem|audit@db-internal.local]]');

```

=== BERKAS: docs/faq_pengguna.txt ===

```

PERTANYAAN YANG SERING DIAJUKAN (FAQ)

T: Bagaimana cara memperbarui nomor ponsel yang terdaftar?
J: Masuk ke menu profil, lalu masukkan nomor baru dengan format seperti [[hp|hp_polos|08525551478]] atau [[hp|hp_62_polos|628525551478]].

T: Apakah saya perlu melampirkan NIK saat mengubah email?
J: Ya, masukkan 16 digit NIK Anda (contoh: [[nik|nik_polos|3404075503950000]]) dan pastikan alamat email baru seperti [[email|email_hotmail|sari.kartika.uji@hotmail.com]] masih aktif.

T: Ke mana saya harus mengirim bukti transfer?
J: Kirimkan ke [[!email|email_perusahaan|finance@toko-contoh.com]] dengan mencantumkan kode bayar [[!nik|nomor_va|1234000056780000]].

```

=== BERKAS: tests/fixtures/env.testing ===

```

APP_ENV=testing
APP_DEBUG=true

DEFAULT_TEST_NIK=[[nik|nik_polos|5171022804900000]]
DEFAULT_TEST_PHONE=[[hp|hp_spasi|0896 555 8833]]
DEFAULT_TEST_EMAIL=[[email|email_gmail|ilham.akbar.uji@gmail.com]]

MOCK_CARD_NUMBER=[[!nik|nomor_kartu|4532015112830366]]
MOCK_OFFICE_EXT=[[!hp|ekstensi_kantor|03615554422]]
SYSTEM_SENDER_EMAIL=[[!email|email_sistem|no-reply@testing-env.org]]

```

=== BERKAS: tests/fixtures/validation_cases.toml ===

```

title = "Kasus Uji Validasi Input"

[kasus_positif]
nik_sampel = "[[nik|nik_polos|3171011907870000]]"
hp_sampel = "[[hp|hp_strip|0878-555-9921]]"
email_sampel = "[[email|email_yahoo|maya.sari.uji@yahoo.com]]"

[kasus_negatif]
id_perangkat = "[[!nik|imei_tiruan|3569380356438091]]"
kode_kupon = "[[!hp|kode_promo|DISKON555ALL]]"
email_kantor = "[[!email|email_perusahaan|halo@usaha-kreatif.id]]"

```

=== BERKAS: docs/CONTRIBUTING.md ===

```

# Panduan Kontribusi

Terima kasih telah membantu mengembangkan proyek ini.

## Menjalankan Pengujian

Sebelum membuat permintaan penggabungan (PR), pastikan seluruh berkas fixture tidak memuat data sungguhan.
Gunakan pola data sintetis berikut saat menambah skenario baru:

* Identitas warga: `[[nik|nik_polos|3273054111960000]]`
* Kontak seluler: `[[hp|hp_plus62|+628115552020]]`
* Surel penguji: `[[email|email_outlook|kontributor.uji@outlook.com]]`

## Tinjauan Kode

Tim peninjau dapat dihubungi melalui [[!email|email_perusahaan|maintainer@proyek-terbuka.org]].
Jika butuh bantuan konfigurasi CI dengan nomor build `[[!hp|nomor_build|20265551203]]`, buka isu baru pada tab pelacakan.

```

SELESAI: 20 berkas, 61 positif, 42 pengecoh

```