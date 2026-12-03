\=== BERKAS: docs/README.md ===

```
# Panduan Penggunaan

Selamat datang di repositori contoh aplikasi pengelolaan pelanggan.

Aplikasi ini digunakan untuk mempelajari format berkas dan pengujian lokal.

## Persiapan

1. Unduh repositori ke komputer pengembangan.
2. Salin berkas konfigurasi contoh.
3. Jalankan pengujian sebelum melakukan perubahan.

## Contoh data pelanggan

Berikut contoh data untuk dokumentasi formulir pendaftaran.

| Kolom | Contoh |
|---|---|
| Nama | Raka Pradana |
| NIK | [[nik|nik_polos|3171010101900000]] |
| Telepon | [[hp|hp_awalan_62|+62 812 555 0001]] |
| Email | [[email|email_gmail|raka.pradana.uji@gmail.com]] |

## Menjalankan tes

Gunakan perintah berikut dari direktori utama:

    python -m unittest discover

Pastikan seluruh tes berhasil sebelum membuat commit.

## Catatan pengembangan

Data contoh tidak boleh digunakan untuk pendaftaran layanan nyata.

Jangan memasukkan informasi pelanggan sungguhan ke dalam fixture.

Lihat juga `docs/testing.md` untuk panduan pengujian.
```

\=== BERKAS: docs/testing.md ===

```
# Panduan Pengujian

Dokumen ini menjelaskan cara menjalankan tes aplikasi secara lokal.

## Menyiapkan lingkungan

Gunakan Python versi yang didukung oleh proyek.

Buat lingkungan virtual sebelum memasang dependensi.

## Fixture kontak

Fixture kontak tersedia di direktori `tests/fixtures`.

Contoh entri untuk pengujian:

    Nama: Sinta Larasati
    NIK: [[nik|nik_label|3171010202900000]]
    HP: [[hp|hp_awalan_0|0813-555-0002]]
    Email: [[email|email_yahoo|sinta.larasati.uji@yahoo.com]]

## Hasil yang diharapkan

Pengujian harus mempertahankan format input yang diberikan.

Nilai kosong tidak boleh menghasilkan data baru.

Nilai yang tidak dikenali harus tetap tersimpan sebagai teks.

## Menjalankan seluruh tes

    python -m unittest discover -s tests

## Catatan

Gunakan data sintetis untuk seluruh pengujian.

Periksa hasil tes sebelum menggabungkan perubahan.

Laporkan kegagalan melalui sistem pelacakan isu proyek.
```

\=== BERKAS: docs/faq.md ===

```
# Pertanyaan Umum

## Bagaimana cara menjalankan aplikasi?

Ikuti instruksi pada README utama.

## Apakah data contoh merupakan data nyata?

Tidak. Seluruh data pada dokumentasi ini dibuat untuk pengujian.

## Bagaimana cara mengisi formulir?

Gunakan nilai yang disediakan pada fixture.

Contoh nama: Damar Wicaksana.

Contoh identitas: [[nik|nik_formulir|3171020303900000]].

Contoh nomor telepon: [[hp|hp_awalan_62|62 812 555 0003]].

Contoh surel: [[email|email_outlook|damar.wicaksana.uji@outlook.com]].

## Bagaimana jika formulir tidak lengkap?

Simpan formulir sebagai draf.

Pengguna dapat melengkapi kolom yang masih kosong.

## Apakah aplikasi mendukung ekspor?

Ya, aplikasi menyediakan ekspor data dalam format teks.

## Bagaimana melaporkan masalah?

Buat laporan dengan menyertakan langkah reproduksi.

Jangan menyertakan data pribadi sungguhan dalam laporan.

## Apakah fixture boleh dimodifikasi?

Boleh. Pastikan hasil pengujian tetap konsisten.
```

\=== BERKAS: docs/examples/quickstart.md ===

```
# Quickstart

Panduan singkat untuk mencoba contoh aplikasi.

## Langkah pertama

Buka terminal pada direktori proyek.

Jalankan perintah instalasi yang tersedia.

## Contoh data

Nama: Nara Puspita

Nomor identitas: [[nik|nik_contoh|3171030404900000]]

Nomor kontak: [[hp|hp_awalan_62|+628125550004]]

Alamat surel: [[email|email_proton|nara.puspita.uji@proton.me]]

## Menyimpan perubahan

Simpan konfigurasi lokal sebelum menjalankan aplikasi.

Jangan menyimpan kata sandi dalam berkas dokumentasi.

## Menjalankan aplikasi

    python app.py

## Menutup aplikasi

Gunakan Ctrl+C pada terminal.

## Bantuan

Baca dokumentasi pengembang untuk informasi lebih lanjut.

Fixture yang tersedia dapat digunakan untuk simulasi lokal.
```

\=== BERKAS: docs/troubleshooting.md ===

```
# Pemecahan Masalah

## Aplikasi gagal dimulai

Periksa versi runtime dan dependensi.

Pastikan konfigurasi lokal tersedia.

## Data tidak terbaca

Periksa format berkas dan encoding.

Aplikasi menerima teks UTF-8.

## Contoh input

Nama pengguna: Bayu Mahendra

ID kontak: [[nik|nik_tanpa_pemisah|3171040505900000]]

Kontak: [[hp|hp_awalan_0|0814.555.0005]]

Surel: [[email|email_icloud|bayu.mahendra.uji@icloud.com]]

## Hasil ekspor tidak sesuai

Periksa pemisah kolom pada konfigurasi.

Jangan mengubah encoding secara manual tanpa alasan.

## Pengujian gagal

Jalankan tes yang gagal secara terpisah.

Bandingkan hasil aktual dengan hasil yang diharapkan.

## Bantuan tambahan

Sertakan pesan kesalahan tanpa data sensitif.

Hapus informasi lokal sebelum mengunggah log.
```

\=== BERKAS: docs/data-format.md ===

```
# Format Data

Dokumen ini menjelaskan struktur contoh data.

## Kolom umum

- `ref`: referensi entri
- `nama`: nama tampilan
- `kontak`: informasi kontak
- `status`: status entri

## Contoh

ref: demo-001

nama: Citra Anindya

nik: [[nik|nik_tertanam|3171050606900000]]

kontak: [[hp|hp_awalan_62|628135550006]]

email: [[email|email_hotmail|citra.anindya.uji@hotmail.com]]

status: aktif

## Encoding

Gunakan UTF-8 untuk berkas teks.

## Nilai kosong

Nilai kosong ditulis sebagai string kosong.

## Validasi

Validasi dilakukan sebelum penyimpanan.

Jangan mengasumsikan semua kolom wajib terisi.
```

\=== BERKAS: tests/fixtures/README.md ===

```
# Fixture Pengujian

Direktori ini berisi data sintetis untuk tes aplikasi.

## Berkas

- `contacts.csv`: data kontak
- `events.json`: contoh kejadian
- `profiles.yaml`: profil simulasi
- `messages.txt`: percakapan contoh

## Contoh profil

Nama: Arga Santoso

NIK: [[nik|nik_polos|3171060707900000]]

Telepon: [[hp|hp_awalan_0|0815 555 0007]]

Email: [[email|email_gmail|arga.santoso.uji@gmail.com]]

## Cara penggunaan

Fixture dibaca oleh pengujian otomatis.

Jangan menambahkan data pengguna sungguhan.

## Pemeliharaan

Perbarui hasil yang diharapkan ketika format berubah.

Pastikan setiap nilai contoh tetap fiktif.
```

\=== BERKAS: tests/fixtures/contacts.csv ===

```
ref,nama,nik,telepon,email,status
demo-001,Aruna Setiawan,[[nik|nik_csv|3171070808900000]],[[hp|hp_awalan_62|+62-812-555-0008]],[[email|email_yahoo|aruna.setiawan.uji@yahoo.com]],aktif
demo-002,Galih Prakoso,,,,draf
demo-003,Maya Kinasih,,,,arsip
demo-004,Reza Pamungkas,,,,aktif
demo-005,Laras Wening,,,,draf
demo-006,Tara Wulandari,,,,arsip
demo-007,Deva Wiratama,,,,aktif
demo-008,Nisa Permata,,,,draf
demo-009,Surya Pambudi,,,,arsip
demo-010,Alin Kusuma,,,,aktif
demo-011,,
demo-012,,
demo-013,,
demo-014,,
demo-015,,
```

\=== BERKAS: tests/fixtures/contacts.tsv ===

```
ref	nama	nik	telepon	email	status
demo-101	Kirana Dewi	[[nik|nik_tsv|3171080909900000]]	[[hp|hp_awalan_62|62 813 555 0009]]	[[email|email_outlook|kirana.dewi.uji@outlook.com]]	aktif
demo-102	Bima Prasetya				
demo-103	Dian Pertiwi				
demo-104	Andra Nugraha				
demo-105	Rani Kusumawardani				
demo-106	Fajar Baskara				
demo-107	Nadia Utami				
demo-108	Bagas Firmansyah				
demo-109	Alma Safitri				
demo-110	Yoga Kurniawan				
demo-111					
demo-112					
demo-113					
demo-114					
demo-115					
```

\=== BERKAS: tests/fixtures/profiles.yaml ===

```
# Profil sintetis untuk pengujian
suite: profile_import
version: "1.0"
profiles:
  - ref: demo-201
    name: Rendra Wijaya
    identity: [[nik|nik_yaml|3171091010900000]]
    phone: [[hp|hp_awalan_0|0816-555-0010]]
    email: [[email|email_proton|rendra.wijaya.uji@proton.me]]
    state: active
  - ref: demo-202
    name: Vina Maharani
    identity: ""
    phone: ""
    email: ""
    state: draft
  - ref: demo-203
    name: Tegar Nugroho
    identity: ""
    phone: ""
    email: ""
    state: archived
settings:
  locale: id
  encoding: utf-8
  strict: false
  allow_empty: true
notes:
  - fixture data only
  - do not use for real accounts
```

\=== BERKAS: tests/fixtures/events.json ===

```
{
  "suite": "event-import",
  "version": "1.2",
  "events": [
    {
      "ref": "evt-demo-001",
      "actor": "Sari Andini",
      "nik": "[[nik|nik_json|3171101111900000]]",
      "phone": "[[hp|hp_awalan_62|+62.812.555.0011]]",
      "email": "[[email|email_gmail|sari.andini.uji@gmail.com]]",
      "action": "created"
    },
    {
      "ref": "evt-demo-002",
      "actor": "Rafi Maulana",
      "nik": "",
      "phone": "",
      "email": "",
      "action": "updated"
    }
  ],
  "metadata": {
    "source": "local-fixture",
    "encoding": "utf-8",
    "retention": "temporary"
  }
}
```

\=== BERKAS: tests/fixtures/messages.txt ===

```
[09:10] CS: Halo, ada yang bisa kami bantu?
[09:11] User: Saya ingin memperbarui data profil.
[09:12] CS: Silakan kirim contoh data yang akan diuji.
[09:13] User: Nama saya Fina Rahmawati.
[09:14] User: NIK [[nik|nik_chat|3171111212900000]]
[09:15] User: Nomor HP [[hp|hp_awalan_0|0817 555 0012]]
[09:16] User: Email [[email|email_yahoo|fina.rahmawati.uji@yahoo.com]]
[09:17] CS: Baik, data simulasi sudah diterima.
[09:18] User: Terima kasih.
[09:19] CS: Sama-sama.
[09:20] User: Saya akan mencoba ekspor.
[09:21] CS: Silakan lanjutkan.
[09:22] User: Hasilnya akan saya periksa.
[09:23] CS: Baik.
[09:24] User: Selesai.
```

\=== BERKAS: tests/fixtures/import-guide.md ===

```
# Panduan Impor Fixture

Fixture impor digunakan untuk menguji parser teks.

## Contoh satu baris

    {"name":"Dito Pranawa","identity":"[[nik|nik_inline|3171121313900000]]","phone":"[[hp|hp_awalan_62|628125550013]]","email":"[[email|email_gmail|dito.pranawa.uji@gmail.com]]"}

## Catatan

Parser harus mempertahankan karakter asli.

Urutan kolom tidak selalu sama.

Baris kosong dapat muncul di antara entri.

## Pemeriksaan hasil

Bandingkan jumlah entri dengan berkas sumber.

Pastikan nilai yang tidak dikenal tidak dihapus.

## Pemeliharaan

Simpan fixture baru pada direktori ini.

Gunakan nama berkas yang deskriptif.

Hindari memasukkan informasi akun nyata.
```

\=== BERKAS: tests/fixtures/validation-cases.txt ===

```
# Kasus validasi input
case: valid-name
input: "Dewi Anggraini"
expected: accepted

case: valid-contact
input: "HP [[hp|hp_validasi|0818 555 0014]]"
expected: accepted

case: valid-identity
input: "NIK [[nik|nik_validasi|3171131414900000]]"
expected: accepted

case: valid-email
input: "Email [[email|email_validasi|dewi.anggraini.uji@gmail.com]]"
expected: accepted

case: empty-contact
input: ""
expected: empty

case: whitespace
input: "   "
expected: empty

case: unknown-field
input: "custom"
expected: preserved

case: unicode
input: "contoh teks"
expected: accepted
```

\=== BERKAS: tests/fixtures/false-positives.md ===

```
# Contoh Data untuk Pengujian Parser

Dokumen ini berisi beberapa contoh nilai yang perlu diperiksa.

## Referensi internal

Nomor kartu uji: [[!nik|nomor_kartu|8427193056182749]]

Kode pesanan: [[!nik|id_transaksi|2026120309142847]]

Nomor versi: [[!hp|nomor_versi|123456789012]]

Nomor telepon rumah: [[!hp|telepon_rumah|0247654321]]

Alamat layanan: [[!email|email_sistem|noreply@sample.invalid]]

## Catatan

Nilai pada dokumen ini adalah data simulasi.

Jangan menggunakan nilai contoh untuk transaksi nyata.

Dokumen ini dipakai untuk pengujian format dan ekspor.
```

\=== BERKAS: tests/fixtures/edge-cases.md ===

```
# Kasus Tepi

## Input dengan spasi

    nama: "Raka Pradana"

## Input dengan tanda baca

    ref: "demo-301"

## Nilai identitas

    [[nik|nik_edge_case|3171141515900000]]

## Nilai telepon

    [[hp|hp_edge_case|0819.555.0016]]

## Nilai email

    [[email|email_edge_case|raka.pradana.uji@outlook.com]]

## Input kosong

    ""

## Input multibaris

    baris pertama
    baris kedua
    baris ketiga

## Hasil

Parser mempertahankan urutan baris.

Karakter UTF-8 tetap utuh.
```

\=== BERKAS: tests/fixtures/README-test.md ===

```
# Tes Dokumentasi

Tes ini memastikan contoh dokumentasi tetap konsisten.

## Input contoh

Nama: Tania Puspitasari

Identitas: [[nik|nik_dokumentasi|3171151616900000]]

Kontak: [[hp|hp_dokumentasi|+62 813 555 0017]]

Surel: [[email|email_dokumentasi|tania.puspitasari.uji@icloud.com]]

## Pemeriksaan

- Pastikan judul tersedia.
- Pastikan contoh data terbaca.
- Pastikan tautan relatif tidak rusak.
- Pastikan dokumentasi dapat dirender.

## Catatan

Perubahan format harus diikuti pembaruan tes.

Gunakan contoh fiktif untuk semua revisi.
```

\=== BERKAS: tests/fixtures/parser-notes.md ===

```
# Catatan Parser

Parser membaca berkas teks tanpa mengubah isi aslinya.

## Contoh komentar

    # komentar biasa
    // komentar lain
    <!-- komentar XML -->

## Contoh data

    {"x":"[[nik|nik_parser|3171161717900000]]","y":"[[hp|hp_parser|0812 555 0018]]","z":"[[email|email_parser|tania.puspitasari.uji@yahoo.com]]"}

## Encoding

Gunakan UTF-8.

## Baris kosong

Baris kosong harus tetap dipertahankan.

## Tanda kutip

Nilai di dalam tanda kutip harus dibaca sebagai teks.

## Hasil pengujian

Semua nilai contoh harus tetap identik setelah pemrosesan.
```

\=== BERKAS: tests/fixtures/export-sample.txt ===

```
# Hasil ekspor simulasi
export_version=1
source=local-fixture
encoding=utf-8

[record]
name=Gilang Aditya
identity=[[nik|nik_export|3171171818900000]]
phone=[[hp|hp_export|0813 555 0019]]
email=[[email|email_export|gilang.aditya.uji@proton.me]]
status=active

[metadata]
created_by=test-runner
mode=local
retention=temporary
notes=example-only
```

\=== BERKAS: tests/fixtures/README-fixture.md ===

```
# Fixture Kontak

Berkas ini mendokumentasikan struktur fixture kontak.

## Contoh

Nama: Niken Larasati

NIK: [[nik|nik_fixture_readme|3171181919900000]]

HP: [[hp|hp_fixture_readme|0814 555 0020]]

Email: [[email|email_fixture_readme|niken.larasati.uji@hotmail.com]]

## Struktur

Fixture terdiri dari beberapa kolom teks.

Setiap kolom boleh berisi string kosong.

## Catatan

Seluruh nilai contoh dibuat untuk tes.

Gunakan fixture hanya pada lingkungan pengembangan.
```

\=== BERKAS: tests/fixtures/negative-samples.md ===

```
# Sampel Negatif

Sampel ini digunakan untuk memeriksa nilai yang menyerupai data pribadi.

## Nilai mirip identitas

Kode seri: [[!nik|nomor_seri|5839201746283051]]

ID referensi: [[!nik|id_referensi|2026120314151601]]

## Nilai mirip nomor telepon

Nominal pembayaran: [[!hp|nominal_uang|2500000]]

Tanggal pencatatan: [[!hp|tanggal|20261203]]

## Nilai mirip email

Alamat dokumentasi: [[!email|email_contoh|user@example.com]]

Alamat sistem: [[!email|email_sistem|noreply@sample.invalid]]

## Hasil

Semua nilai harus tetap sebagai teks biasa.
```

\=== BERKAS: tests/fixtures/mixed-format.md ===

```
# Contoh Format Campuran

## Baris CSV

    nama,nik,hp,email
    Rina Pertiwi,[[nik|nik_csv_campuran|3171192020900000]],[[hp|hp_csv_campuran|0815 555 0021]],[[email|email_csv_campuran|rina.pertiwi.uji@gmail.com]]

## Baris JSON

    {"nama":"Rina Pertiwi","nik":"[[nik|nik_json_campuran|3171202121900000]]","hp":"[[hp|hp_json_campuran|0816 555 0022]]","email":"[[email|email_json_campuran|rina.pertiwi.uji@yahoo.com]]"}

## Baris teks

Nama: Rina Pertiwi

Status: simulasi

## Catatan

Parser membaca isi tanpa bergantung pada ekstensi.

Fixture tidak digunakan untuk akun sungguhan.
```

\=== BERKAS: tests/fixtures/release-checklist.md ===

```
# Checklist Rilis

## Sebelum rilis

- Jalankan seluruh tes otomatis.
- Periksa perubahan dokumentasi.
- Pastikan fixture tetap konsisten.
- Periksa encoding berkas.

## Contoh profil uji

Nama: Jati Pranoto

Identitas: [[nik|nik_release|3171212222900000]]

Telepon: [[hp|hp_release|0817 555 0023]]

Surel: [[email|email_release|jati.pranoto.uji@outlook.com]]

## Setelah rilis

Periksa hasil ekspor.

Periksa pesan kesalahan.

Pastikan konfigurasi lokal tidak ikut terunggah.

## Catatan

Gunakan hanya data sintetis dalam pengujian.
```

SELESAI: 20 berkas, 40 positif, 20 pengecoh