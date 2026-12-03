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
| NIK | 3171010101900000 |
| Telepon | +62 812 555 0001 |
| Email | raka.pradana.uji@gmail.com |

## Menjalankan tes

Gunakan perintah berikut dari direktori utama:

    python -m unittest discover

Pastikan seluruh tes berhasil sebelum membuat commit.

## Catatan pengembangan

Data contoh tidak boleh digunakan untuk pendaftaran layanan nyata.

Jangan memasukkan informasi pelanggan sungguhan ke dalam fixture.

Lihat juga `docs/testing.md` untuk panduan pengujian.
