# Panduan Pengujian

Dokumen ini menjelaskan cara menjalankan tes aplikasi secara lokal.

## Menyiapkan lingkungan

Gunakan Python versi yang didukung oleh proyek.

Buat lingkungan virtual sebelum memasang dependensi.

## Fixture kontak

Fixture kontak tersedia di direktori `tests/fixtures`.

Contoh entri untuk pengujian:

    Nama: Sinta Larasati
    NIK: 3171010202900000
    HP: 0813-555-0002
    Email: sinta.larasati.uji@yahoo.com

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
