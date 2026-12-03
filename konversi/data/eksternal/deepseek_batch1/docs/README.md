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
