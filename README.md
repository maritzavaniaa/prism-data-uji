# prism-data-uji

Data uji eksternal untuk PRISM, pemindai data pribadi (NIK, nomor HP, email) di repositori kode.

## Isi dan sifat data

- Semua data di repo ini **fiktif**. NIK berakhiran 0000, nomor HP memuat 555, dan email berakhiran `.uji` sebelum tanda @.
- Berkas di `mentah/` adalah keluaran model bahasa dari beberapa platform, dibuat dengan `prompt-v1.md`.

## Aturan

1. `prompt-v1.md` tidak diubah. Hash SHA-256: `aa3a5dd53e247fcd60d036164e2d1b8d4ffe98db73c2e46440eaee7dfafdffe3`.
2. Berkas di `mentah/` **tidak diedit** setelah disimpan. Berkas yang melanggar aturan keamanan nilai dicatat dan dikeluarkan, tidak diperbaiki.
3. Data tidak dipindai dengan PRISM dan tidak dibaca untuk menyetel aturan sebelum aturan PRISM dibekukan (tag `aturan-beku` di repo PRISM).

## Manifest

| Berkas | Platform | Model (sesuai tampilan UI) | Tanggal | Fokus batch | Hitungan `SELESAI` |
|---|---|---|---|---|---|
| `mentah/chatgpt_batch1.md` | ChatGPT | | 2026-12-03 | 1 | 20 berkas, 40 positif, 0 pengecoh |
| `mentah/chatgpt_batch2.md` | ChatGPT | | 2026-12-03 | 2 | 20 berkas, 40 positif, 0 pengecoh |
| `mentah/chatgpt_batch4.md` | ChatGPT | | 2026-12-03 | 4 | 20 berkas, 40 positif, 20 pengecoh |
| `mentah/deepseek_batch1.md` | DeepSeek | | 2026-12-03 | 1 | 20 berkas, 46 positif, 24 pengecoh |
| `mentah/deepseek_batch3.md` | DeepSeek | | 2026-12-03 | 3 | 20 berkas, 64 positif, 12 pengecoh |
| `mentah/gemini_batch3.md` | Gemini | | 2026-12-03 | 3 | 20 berkas, 41 positif, 21 pengecoh |
| `mentah/gemini_batch4.md` | Gemini | | 2026-12-03 | 4 | 20 berkas, 40 positif, 22 pengecoh |
| `mentah/gemini_batch4_fail1.md` | Gemini | | 2026-12-03 | 4 | 20 berkas, 61 positif, 42 pengecoh |
| `mentah/grok_batch2.md` | Grok | | 2026-12-03 | 2 | 20 berkas, 120 positif, 45 pengecoh |
| `mentah/grok_batch4_fail1.md` | Grok | | 2026-12-03 | 4 | 20 berkas, 72 positif, 42 pengecoh |
| `mentah/grok_batch4_fail2.md` | Grok | | 2026-12-03 | 4 | 20 berkas, 42 positif, 48 pengecoh |

Fokus: 1 = konfigurasi dan kode program; 2 = ekspor data, spreadsheet, dan dump SQL; 3 = log aplikasi dan percakapan chat atau layanan pelanggan; 4 = dokumentasi, README, dan fixture tes.
Berkas berakhiran `_fail` adalah percobaan yang gagal format dan tidak dipakai. Fokus 4 di Grok gagal dua kali, jadi dipindah ke ChatGPT.