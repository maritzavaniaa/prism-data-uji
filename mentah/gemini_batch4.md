=== BERKAS: docs/panduan-integrasi-api.md ===

```markdown
# Panduan Integrasi Layanan Pengguna

Dokumen ini menjelaskan format payload webhook dan contoh pengujian lokal.

## Contoh Payload

Gunakan data uji berikut saat menjalankan skrip lokal:

- NIK: [[nik|nik_polos|3273011504920000]]
- No HP: [[hp|hp_spasi_08|0812 555 0192]]
- Email: [[email|email_gmail|andi.pratama.uji@gmail.com]]

## Catatan Keamanan

Jangan gunakan token atau hash berikut di lingkungan produksi:

- Hash SHA-256 contoh: [[!nik|hash_sha256|9f86d081884c7d659a2feaa0c55ad015a3bf4f1b2b0b822cd15d6c15b0f00a08]]
- Port dan versi SDK: [[!hp|nomor_versi|2.4.10]]
- Kontak tim internal: [[!email|email_perusahaan|dev-support@toko-contoh.internal]]

```

=== BERKAS: README.md ===

```markdown
# Modul Validasi Formulir

Repositori kecil ini berisi helper validasi input pengguna sebelum dikirim ke backend.

## Cara Menjalankan Tes

Jalankan `npm test` setelah menyalin `.env.example` ke `.env`.

### Contoh Input Manual

- Pengguna pertama: [[nik|nik_dalam_kutip|"3372055201950000"]]
- Kontak alternatif: [[hp|hp_awalan_62|62857 555 8821]]
- Surel cadangan: [[email|email_yahoo|sari.wulandari.uji@yahoo.com]]

## Batasan

Nomor resi pengiriman bukan identitas: [[!nik|nomor_resi|JNE1234567890123456]].
Kode pos kantor: [[!hp|kode_pos|57126]].

```

=== BERKAS: tests/fixtures/users_sample.json ===

```json
{
  "meta": {
    "batch": "fixture-v1",
    "request_id": [[!nik|uuid_atau_id|"8f14e45fceea167a5a36dedd4bea2543"]],
    "app_version": [[!hp|nomor_versi|"1.0.4"]]
  },
  "users": [
    {
      "id": 1,
      "nik_ktp": [[nik|nik_json|"3174030811880000"]],
      "phone": [[hp|hp_plus62|"+62 813 555 4410"]],
      "email": [[email|email_outlook|"bima.saputra.uji@outlook.com"]]
    },
    {
      "id": 2,
      "nik_ktp": [[nik|nik_json|"3578046109930000"]],
      "phone": [[hp|hp_strip|"0821-555-7730"]],
      "email": [[email|email_icloud|"nina.kusuma.uji@icloud.com"]]
    }
  ]
}

```

=== BERKAS: tests/fixtures/payloads.yaml ===

```yaml
# Fixture untuk pengujian parser formulir pendaftaran

kasus_1:
  nama: "Pelanggan Baru"
  nik: [[nik|nik_polos|3404072307900000]]
  kontak: [[hp|hp_titik|0856.555.3190]]
  email: [[email|email_proton|"raka.wijaya.uji@proton.me"]]

kasus_2:
  nama: "Perubahan Data"
  nik: [[nik|nik_polos|5171024412870000]]
  kontak: [[hp|hp_tanpa_awalan|"819 555 6024"]]
  email: [[email|email_gmail|"dewi.lestari.uji@gmail.com"]]

pengecoh:
  rekening_bank: [[!nik|rekening|"7712009944110022"]]
  nominal_rp: [[!hp|nominal_uang|1500000]]
  alamat_sistem: [[!email|email_noreply|"noreply@layanan-uji.org"]]

```

=== BERKAS: docs/contoh-tiket-cs.txt ===

```text
Catatan percakapan CS untuk pelatihan model klasifikasi (data tiruan).

CS: Halo kak, boleh konfirmasi data buat update akunnya?
User: Iya min, NIK sy [[nik|nik_dalam_kalimat|3201021905940000]], trus wa aku di [[hp|hp_spasi_08|0811 555 9012]].
CS: Baik kak, email aktifnya yg mana ya?

User: Pake [[email|email_gmail|fajar.hidayat.uji@gmail.com]] aja min, soalnya email kantor lg bermasalah.
CS: Oke sip, btw no ordernya [[!nik|id_transaksi|ORD9988776655443322]] ya kak?
User: Betul, totalnya [[!hp|nominal_uang|249000]] aja.

CS: Makasih kak, ditunggu ya.

```

=== BERKAS: tests/fixtures/invalid_cases.csv ===

```csv
id,col_7,ref,catatan
1,[[!nik|nomor_kartu|4532001122334455]],[[!hp|telepon_rumah|0271 555 011]],bukan nik dan bukan hp seluler
2,[[!nik|timestamp_ms|1735689600000123]],[[!hp|nomor_port|8080]],timestamp dan port jaringan
3,[[!nik|nomor_seri|SN9944112233445566]],[[!email|email_sekolah|osis@sman-contoh.sch.id]],nomor seri barang dan email sekolah
4,[[nik|nik_polos|3671015502960000]],[[hp|hp_strip|0838-555-2281]],ini nik dan hp positif
5,[[nik|nik_polos|1371061208910000]],[[email|email_hotmail|tari.putri.uji@hotmail.com]],nik dan email hotmail

```

=== BERKAS: tests/fixtures/mixed_delimiters.tsv ===

```tsv
kode	x	data	keterangan
A01	[[nik|nik_polos|6371030406890000]]	[[email|email_gmail|hendra.kurniawan.uji@gmail.com]]	baris positif pertama
A02	[[hp|hp_awalan_62|628125550789]]	[[!email|email_contoh|user@example.com]]	hp 62 dan email contoh dokumentasi
A03	[[!nik|rekening|1090088776655443]]	[[!hp|kode_pos|40115]]	rekening dan kode pos
A04	[[nik|nik_menempel|NIK:3276024710970000]]	[[hp|hp_tanpa_awalan|8525551945]]	nik menempel dan hp tanpa awalan

```

=== BERKAS: docs/arsitektur-deteksi.md ===

```markdown
# Arsitektur Pemindai Pola Sensitif

Pemindai berjalan di pipeline CI sebelum kode digabung ke cabang utama.

## Pola yang Diuji

- Format 16 digit dengan prefiks label seperti [[nik|nik_menempel|nik=7371041403920000]].
- Format seluler berawalan plus enam dua: [[hp|hp_plus62|+62-815-555-6677]].
- Alamat pribadi umum: [[email|email_yahoo|rizky.maulana.uji@yahoo.com]].

## Kasus Uji Negatif

- Identifier acak 16 karakter hex: [[!nik|hash_hex|a1b2c3d4e5f60718]].
- Nomor tiket antrean: [[!hp|nomor_antrean|000123]].
- Alamat noreply sistem: [[!email|email_noreply|no-reply@sistem-uji.co.id]].

```

=== BERKAS: tests/fixtures/form_submissions.html ===

```html
<!DOCTYPE html>
<html lang="id">
<head>
  <meta charset="utf-8">
  <title>Contoh Formulir Registrasi</title>
</head>
<body>
  <form id="reg-form">
    <p>NIK: <span id="v-nik">[[nik|nik_polos|1671026001980000]]</span></p>
    <p>HP: <span id="v-hp">[[hp|hp_spasi_08|0857 555 4321]]</span></p>
    <p>Email: <span id="v-email">[[email|email_gmail|ayu.rahmawati.uji@gmail.com]]</span></p>
    <p class="hint">ID sesi: <code id="v-ses">[[!nik|id_sesi|SES8822110099445566]]</code></p>
    <p class="hint">Versi form: <span>[[!hp|nomor_versi|3.14.0]]</span></p>
  </form>
</body>
</html>

```

=== BERKAS: tests/fixtures/sample_config.toml ===

```toml
# Berkas konfigurasi contoh untuk pengujian parser TOML

[pengaturan]
lingkungan = "testing"
timeout_detik = [[!hp|angka_konfigurasi|30]]
id_batch = [[!nik|nomor_seri|"BATCH-2026-000199"]]

[uji_positif]
nik_utama = [[nik|nik_dalam_kutip|"5271012909860000"]]
hp_utama = [[hp|hp_strip|"0813-555-8890"]]
email_utama = [[email|email_outlook|"lukman.hakim.uji@outlook.com"]]

[uji_negatif]
email_kantor = [[!email|email_perusahaan|"admin@perusahaan-uji.id"]]

```

=== BERKAS: tests/fixtures/sample_config.ini ===

```ini
; Contoh berkas INI untuk tes pembaca konfigurasi

[umum]
mode = debug
port = [[!hp|nomor_port|9000]]

[data_uji]
nik = [[nik|nik_polos|6471025305990000]]
hp = [[hp|hp_plus62|+62 822 555 1144]]
email = [[email|email_icloud|citra.dewi.uji@icloud.com]]

[pengecoh]
va_bank = [[!nik|virtual_account|8808012345678901]]
email_dev = [[!email|email_perusahaan|qa@tim-uji.dev]]

```

=== BERKAS: tests/fixtures/sample.env ===

```env
# Contoh variabel lingkungan untuk pengujian lokal

APP_ENV=test
TEST_NIK=[[nik|nik_polos|3275011102930000]]
TEST_HP=[[hp|hp_awalan_62|628195553300]]
TEST_EMAIL=[[email|email_proton|yoga.pratama.uji@proton.me]]

DUMMY_REF=[[!nik|nomor_seri|REF7766554433221100]]
DUMMY_PORT=[[!hp|nomor_port|5432]]
DUMMY_MAIL=[[!email|email_contoh|test@contoh.org]]

```

=== BERKAS: docs/sql-dump-contoh.sql ===

```sql
-- Dump SQL tiruan untuk menguji pemindai pada berkas SQL

CREATE TABLE IF NOT EXISTS anggota_uji (
  id INT PRIMARY KEY,
  nik VARCHAR(16),
  no_hp VARCHAR(20),
  email VARCHAR(100)
);

INSERT INTO anggota_uji (id, nik, no_hp, email) VALUES
(1, [[nik|nik_dalam_kutip|'3573026804910000']], [[hp|hp_strip|'0852-555-9911']], [[email|email_gmail|'diana.sari.uji@gmail.com']]),
(2, [[nik|nik_dalam_kutip|'1271050712850000']], [[hp|hp_tanpa_awalan|'8125556677']], [[email|email_yahoo|'agus.setiawan.uji@yahoo.com']]);

-- Nilai pengecoh di komentar atau data lain
-- No rekening: [[!nik|rekening|0098765432109876]], nominal: [[!hp|nominal_uang|750000]], email sistem: [[!email|email_noreply|mailer@app-uji.id]]

```

=== BERKAS: tests/fixtures/sample_fixture.py ===

```python
"""Fixture data tiruan untuk pengujian unit detektor."""


def ambil_sampel_positif():
    return {
        "nik": [[nik|nik_dalam_kutip|"3302014908960000"]],
        "hp": [[hp|hp_spasi_08|"0816 555 2048"]],
        "email": [[email|email_gmail|"mega.putri.uji@gmail.com"]],
    }


def ambil_sampel_pengecoh():
    return {
        "id_unik": [[!nik|uuid_atau_id|"c9a1b2c3d4e5f607"]],
        "versi": [[!hp|nomor_versi|"0.9.1"]],
        "email_kampus": [[!email|email_sekolah|"bantuan@universitas-uji.ac.id"]],
    }

```

=== BERKAS: tests/fixtures/sampleFixture.ts ===

```typescript
// Fixture TypeScript untuk pengujian regex pemindai

export const dataUjiPositif = {
  nik: [[nik|nik_dalam_kutip|"3273082106880000"]],
  hp: [[hp|hp_plus62|"+628585557711"]],
  email: [[email|email_outlook|"kevin.wijaya.uji@outlook.com"]],
};

export const dataUjiPengecoh = {
  kodeTrace: [[!nik|hash_hex|"1122334455667788"]],
  kodePos: [[!hp|kode_pos|"12940"]],
  emailInternal: [[!email|email_perusahaan|"ops@kantor-uji.co.id"]],
};

```

=== BERKAS: tests/fixtures/sampleFixture.js ===

```javascript
// Contoh fixture JavaScript untuk tes integrasi

const sampelPengguna = [
  {
    nik: [[nik|nik_dalam_kutip|"3402035511920000"]],
    hp: [[hp|hp_titik|"0811.555.8844"]],
    email: [[email|email_hotmail|"lia.kusuma.uji@hotmail.com"]],
  },
  {
    nik: [[nik|nik_dalam_kutip|"5103011402890000"]],
    hp: [[hp|hp_awalan_62|"628215553099"]],
    email: [[email|email_icloud|"farhan.azis.uji@icloud.com"]],
  },
];

module.exports = { sampelPengguna };

```

=== BERKAS: tests/fixtures/SampleFixture.java ===

```java
package com.contoh.pemindai.fixture;

public class SampleFixture {
    public static final String NIK_UJI = [[nik|nik_dalam_kutip|"3171056307970000"]];
    public static final String HP_UJI = [[hp|hp_strip|"0857-555-1209"]];
    public static final String EMAIL_UJI = [[email|email_gmail|"tia.amelia.uji@gmail.com"]];

    public static final String NO_REKENING = [[!nik|rekening|"5544332211009988"]];
    public static final String TELEPON_RUMAH = [[!hp|telepon_rumah|"021 555 090"]];
    public static final String EMAIL_INSTANSI = [[!email|email_perusahaan|"humas@dinas-uji.go.id"]];
}

```

=== BERKAS: tests/fixtures/sample_fixture.go ===

```go
package fixtures

// Data tiruan untuk pengujian unit pemindai teks di Go.
const (
	NikPositif   = [[nik|nik_dalam_kutip|"3578010210900000"]]
	HpPositif    = [[hp|hp_spasi_08|"0813 555 6622"]]
	EmailPositif = [[email|email_proton|"aditya.nugroho.uji@proton.me"]]

	IdTransaksi = [[!nik|id_transaksi|"TRX9900112233445566"]]
	KodePos     = [[!hp|kode_pos|"60241"]]
	EmailSistem = [[!email|email_noreply|"no-reply@layanan-uji.net"]]
)

```

=== BERKAS: docs/skrip-tes-lokal.sh ===

```bash
#!/usr/bin/env bash
# Contoh skrip pengujian CLI dengan argumen tiruan

NIK_SAMPEL=[[nik|nik_polos|3204054103950000]]
HP_SAMPEL=[[hp|hp_plus62|+62-812-555-4080]]
EMAIL_SAMPEL=[[email|email_yahoo|novi.rahayu.uji@yahoo.com]]

# Nilai bukan data pribadi untuk menguji false positive
HASH_CONTOH=[[!nik|hash_sha256|e3b0c44298fc1c149afbf4c8996fb92427ae41e4649b934ca495991b7852b855]]
PORT_CONTOH=[[!hp|nomor_port|3000]]
EMAIL_CONTOH=[[!email|email_contoh|admin@example.org]]

echo "Menjalankan uji dengan $EMAIL_SAMPEL..."

```

=== BERKAS: tests/fixtures/sample_page.xml ===

```xml
<?xml version="1.0" encoding="UTF-8"?>
<dataUji>
  <rekaman id="1">
    <nik>[[nik|nik_polos|3374011809940000]]</nik>
    <hp>[[hp|hp_tanpa_awalan|8565559900]]</hp>
    <email>[[email|email_gmail|putra.santoso.uji@gmail.com]]</email>
  </rekaman>
  <pengecoh>
    <nomorKartu>[[!nik|nomor_kartu|6011009988776655]]</nomorKartu>
    <nominal>[[!hp|nominal_uang|500000]]</nominal>
    <emailPerusahaan>[[!email|email_perusahaan|support@perusahaan-uji.com]]</emailPerusahaan>
  </pengecoh>
</dataUji>

```

SELESAI: 20 berkas, 40 positif, 22 pengecoh