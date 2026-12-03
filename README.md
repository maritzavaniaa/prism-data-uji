# prism-data-uji

Data uji eksternal untuk PRISM, pemindai data pribadi (NIK, nomor HP, email) di repositori kode.

## Isi dan sifat data

- Semua data di repo ini **fiktif**. NIK berakhiran 0000, nomor HP memuat 555, dan email berakhiran `.uji` sebelum tanda @.
- Berkas di `mentah/` adalah keluaran model bahasa dari beberapa platform, dibuat dengan `prompt-v1.md`.
- `tulisan-tangan.md` berisi kasus yang ditulis manual oleh pemilik repo.

## Aturan

1. `prompt-v1.md` tidak diubah. Hash SHA-256: `aa3a5dd53e247fcd60d036164e2d1b8d4ffe98db73c2e46440eaee7dfafdffe3`.
2. Berkas di `mentah/` **tidak diedit** setelah disimpan. Berkas yang melanggar aturan keamanan nilai dicatat dan dikeluarkan, tidak diperbaiki.
3. Data tidak dipindai dengan PRISM dan tidak dibaca untuk menyetel aturan sebelum aturan PRISM dibekukan (tag `aturan-beku` di repo PRISM).

## Manifest

| Berkas | Platform | Model (sesuai tampilan UI) | Tanggal | Fokus batch | Hitungan `SELESAI` |
|---|---|---|---|---|---|
| (diisi saat data masuk) | | | | | |