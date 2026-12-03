=== BERKAS: docs/user_onboarding.md ===
```
# Panduan Onboarding Pengguna

Dokumen ini menjelaskan proses pendaftaran pengguna baru di sistem.

## Data yang dikumpulkan

Saat registrasi, sistem meminta:

- Nomor Induk Kependudukan (NIK)
- Nomor telepon seluler aktif
- Alamat email pribadi

### Contoh data uji (staging only)

Berikut contoh data yang digunakan di environment staging:

| Nama | NIK | Telepon | Email |
|------|-----|---------|-------|
| Budi Santoso | [[nik|nik_polos|3171012509900000]] | [[hp|hp_awalan_0|08125551234]] | [[email|email_gmail|budi.santoso.uji@gmail.com]] |
| Siti Rahayu | [[nik|nik_polos|3273016508850000]] | [[hp|hp_strip|0812-555-6789]] | [[email|email_yahoo|siti.rahayu.uji@yahoo.com]] |
| Ahmad Fauzi | [[nik|nik_polos|3578011505750000]] | [[hp|hp_spasi|0813 555 9012]] | [[email|email_outlook|ahmad.fauzi.uji@outlook.com]] |

## Catatan keamanan

Jangan gunakan data produksi di dokumentasi.

Contoh nilai non-PII yang sering muncul:

- ID transaksi: [[!nik|id_transaksi|TRX-DOC-20241101000001]]
- Nomor rekening dummy: [[!nik|rekening|1234567890123456]]
- Email sistem: [[!email|email_sistem|noreply@docs.internal]]
```

=== BERKAS: README.md ===
```
# Project CRM Lite

Simple customer relationship management for internal use.

## Quick Start

1. Clone the repo
2. Copy `.env.example` to `.env`
3. Run `npm install && npm run seed`

## Seed Data

The seed script inserts the following sample users (for local development only):

```
name: Dewi Lestari
nik: [[nik|nik_polos|1471014509920000]]
phone: [[hp|hp_plus62|+628145551234]]
email: [[email|email_gmail|dewi.lestari.uji@gmail.com]]
```

```
name: Rina Marlina
nik: [[nik|nik_polos|5171012504880000]]
phone: [[hp|hp_62|628155556789]]
email: [[email|email_icloud|rina.marlina.uji@icloud.com]]
```

```
name: Joko Widodo
nik: [[nik|nik_polos|3314010101700000]]
phone: [[hp|hp_tanpa_awalan|8125553456]]
email: [[email|email_proton|joko.widodo.uji@proton.me]]
```

## Common Pitfalls

- Do not commit real NIK or phone numbers.
- Example UUID often mistaken as NIK: [[!nik|uuid|550e8400e29b41d4a716446655440000]]
- Version strings: [[!hp|versi|1.2.555]]
- Support email in docs: [[!email|email_dokumentasi|support@example.com]]
```

=== BERKAS: tests/fixtures/users.json ===
```
{
  "description": "Fixture data for user registration tests",
  "users": [
    {
      "id": 1,
      "full_name": "Maya Sari",
      "identity_number": "[[nik|nik_json|1271016509930000]]",
      "mobile_number": "[[hp|hp_json|08125554567]]",
      "email": "[[email|email_gmail|maya.sari.uji@gmail.com]]"
    },
    {
      "id": 2,
      "full_name": "Andi Pratama",
      "identity_number": "[[nik|nik_json|7371012509860000]]",
      "mobile_number": "[[hp|hp_json|0857-555-2345]]",
      "email": "[[email|email_yahoo|andi.pratama.uji@yahoo.com]]"
    },
    {
      "id": 3,
      "full_name": "Lina Kusuma",
      "identity_number": "[[nik|nik_json|1671014509910000]]",
      "mobile_number": "[[hp|hp_json|0816 555 9012]]",
      "email": "[[email|email_outlook|lina.kusuma.uji@outlook.com]]"
    },
    {
      "id": 4,
      "full_name": "Hendra Gunawan",
      "identity_number": "[[nik|nik_json|3276011505800000]]",
      "mobile_number": "[[hp|hp_json|+628785551234]]",
      "email": "[[email|email_gmail|hendra.gunawan.uji@gmail.com]]"
    }
  ],
  "decoys": {
    "session_id": "[[!nik|session_id|sess_9f86d081884c7d659a2feaa0]]",
    "amount": "[[!hp|nominal_uang|1500000]]",
    "docs_email": "[[!email|email_contoh|user@example.com]]"
  }
}
```

=== BERKAS: docs/api_examples.md ===
```
# API Examples

## Create Customer

```http
POST /api/v1/customers
Content-Type: application/json

{
  "name": "Agus Salim",
  "nik": "[[nik|nik_polos|3174012509870000]]",
  "phone": "[[hp|hp_awalan_0|08125553456]]",
  "email": "[[email|email_gmail|agus.salim.uji@gmail.com]]"
}
```

## Response Example

```json
{
  "id": "cust_001",
  "name": "Fitriani Dewi",
  "nik": "[[nik|nik_json|3275016508900000]]",
  "phone": "[[hp|hp_json|0812-555-9012]]",
  "email": "[[email|email_yahoo|fitriani.dewi.uji@yahoo.com]]"
}
```

## Notes

- NIK must be 16 digits.
- Phone can be in various formats.
- Do not use production data in examples.

Common false positives in logs:

- Hash: [[!nik|hash|e3b0c44298fc1c149afbf4c8996fb924]]
- Internal phone: [[!hp|telepon_kantor|0215551234]]
- System mail: [[!email|email_sistem|api@system.local]]
```

=== BERKAS: tests/fixtures/seed_data.yaml ===
```
# Seed data for integration tests
# DO NOT use in production

customers:
  - name: Bambang Sutrisno
    nik: "[[nik|nik_yaml|3579011505720000]]"
    phone: "[[hp|hp_yaml|08125557890]]"
    email: "[[email|email_gmail|bambang.sutrisno.uji@gmail.com]]"
  - name: Sari Indah
    nik: "[[nik|nik_yaml|1472014509930000]]"
    phone: "[[hp|hp_yaml|0815-555-2345]]"
    email: "[[email|email_yahoo|sari.indah.uji@yahoo.com]]"
  - name: Rudi Hartono
    nik: "[[nik|nik_yaml|5172012504850000]]"
    phone: "[[hp|hp_yaml|0812 555 6780]]"
    email: "[[email|email_outlook|rudi.hartono.uji@outlook.com]]"
  - name: Nina Wulandari
    nik: "[[nik|nik_yaml|1272016509940000]]"
    phone: "[[hp|hp_yaml|+628135559011]]"
    email: "[[email|email_icloud|nina.wulandari.uji@icloud.com]]"

meta:
  batch_id: "[[!nik|batch_id|BATCH-TEST-00000001]]"
  dummy_phone: "[[!hp|versi|2.0.555]]"
  example_email: "[[!email|email_dokumentasi|demo@example.org]]"
```

=== BERKAS: docs/faq.md ===
```
# Frequently Asked Questions

## Bagaimana cara mengisi NIK?

NIK harus 16 digit sesuai format Kependudukan.

Contoh valid (data fiktif):

- [[nik|nik_polos|3171022509910000]]
- [[nik|nik_polos|3273026508860000]]

## Format nomor HP yang diterima

Sistem menerima:

- 08xxxxxxxxxx
- +62xxxxxxxxxx
- 62xxxxxxxxxx

Contoh:

- [[hp|hp_awalan_0|08125554567]]
- [[hp|hp_plus62|+628125558901]]
- [[hp|hp_62|628135552345]]

## Email pribadi vs email kantor

Gunakan email pribadi (gmail, yahoo, dll).

Contoh:

- [[email|email_gmail|budi.hartono.uji@gmail.com]]
- [[email|email_yahoo|siti.aminah.uji@yahoo.com]]

Jangan gunakan:

- [[!email|email_kantor|info@perusahaan.co.id]]
- [[!email|email_sistem|noreply@app.local]]

## Lainnya

Nomor rekening bukan NIK: [[!nik|rekening|9876543210987654]]
```

=== BERKAS: tests/unit/user_validation_test.py ===
```
# test_user_validation.py
# Fixture data embedded for unit tests

import pytest

SAMPLE_USERS = [
    {
        "name": "Ahmad Yani",
        "nik": "[[nik|nik_polos|3578021505760000]]",
        "phone": "[[hp|hp_awalan_0|08125556789]]",
        "email": "[[email|email_gmail|ahmad.yani.uji@gmail.com]]"
    },
    {
        "name": "Dewi Anggraini",
        "nik": "[[nik|nik_polos|1471024509940000]]",
        "phone": "[[hp|hp_strip|0814-555-1234]]",
        "email": "[[email|email_yahoo|dewi.anggraini.uji@yahoo.com]]"
    },
    {
        "name": "Rina Oktaviani",
        "nik": "[[nik|nik_polos|5171022504890000]]",
        "phone": "[[hp|hp_spasi|0815 555 6789]]",
        "email": "[[email|email_outlook|rina.oktaviani.uji@outlook.com]]"
    },
]

# Non-PII values used in negative tests
FAKE_IDS = [
    "[[!nik|uuid|6ba7b8109dad11d180b400c04fd430c8]]",
    "[[!nik|id_transaksi|TRX-TEST-20241115000001]]",
    "[[!hp|nominal_uang|2500000]]",
    "[[!email|email_contoh|test@example.com]]",
]

def test_valid_nik():
    for user in SAMPLE_USERS:
        assert len(user["nik"]) == 16
```

=== BERKAS: docs/changelog.md ===
```
# Changelog

## [1.2.0] - 2024-11-20

### Added
- Support for multiple phone formats
- NIK validation based on region code

### Fixed
- False positive on 16-digit transaction IDs

### Test Data Used

During development the following fixture data was used:

- NIK: [[nik|nik_polos|3171032509920000]]
- HP: [[hp|hp_awalan_0|08125559012]]
- Email: [[email|email_gmail|budi.santoso2.uji@gmail.com]]

- NIK: [[nik|nik_polos|3273036508870000]]
- HP: [[hp|hp_strip|0812-555-3456]]
- Email: [[email|email_yahoo|siti.rahayu2.uji@yahoo.com]]

### Notes

Hash values in logs are not NIK:

- [[!nik|hash|9f86d081884c7d659a2feaa0c55ad015]]
- [[!nik|session_id|sess_abcdef1234567890]]

Internal numbers:

- [[!hp|telepon_rumah|0215559876]]
- [[!email|email_sistem|changelog@internal]]
```

=== BERKAS: tests/fixtures/contacts.yaml ===
```
# contacts.yaml - used by e2e tests

contacts:
  - full_name: Joko Susilo
    ktp: "[[nik|nik_yaml|3314020101710000]]"
    hp: "[[hp|hp_yaml|08125553456]]"
    email: "[[email|email_gmail|joko.susilo.uji@gmail.com]]"
  - full_name: Maya Putri
    ktp: "[[nik|nik_yaml|1271026509950000]]"
    hp: "[[hp|hp_yaml|0812-555-7890]]"
    email: "[[email|email_yahoo|maya.putri.uji@yahoo.com]]"
  - full_name: Andi Wijaya
    ktp: "[[nik|nik_yaml|7371022509870000]]"
    hp: "[[hp|hp_yaml|0857 555 1234]]"
    email: "[[email|email_outlook|andi.wijaya.uji@outlook.com]]"
  - full_name: Lina Sari
    ktp: "[[nik|nik_yaml|1671024509920000]]"
    hp: "[[hp|hp_yaml|+628165556789]]"
    email: "[[email|email_gmail|lina.sari.uji@gmail.com]]"

decoy_values:
  serial: "[[!nik|nomor_seri|SN-TEST-00000001]]"
  fax: "[[!hp|fax|0215554321]]"
  school_email: "[[!email|email_sekolah|admin@sekolah.sch.id]]"
```

=== BERKAS: docs/contributing.md ===
```
# Contributing Guide

## Setting up local environment

1. Install dependencies
2. Run seed script with sample data

### Sample data included

The following records are inserted for local testing:

```
Agus Salim | [[nik|nik_polos|3171042509880000]] | [[hp|hp_awalan_0|08125557890]] | [[email|email_gmail|agus.salim2.uji@gmail.com]]
Fitriani Dewi | [[nik|nik_polos|3275046508910000]] | [[hp|hp_strip|0812-555-1234]] | [[email|email_yahoo|fitriani.dewi2.uji@yahoo.com]]
Bambang Sutrisno | [[nik|nik_polos|3579041505730000]] | [[hp|hp_spasi|0813 555 4567]] | [[email|email_outlook|bambang.sutrisno2.uji@outlook.com]]
```

## Code style

- Do not hardcode real personal data
- Use fixtures for tests

### Common false positives

- Card numbers: [[!nik|kartu_kredit|4111111111111111]]
- Version: [[!hp|versi|1.5.555]]
- Docs email: [[!email|email_dokumentasi|docs@example.com]]
```

=== BERKAS: tests/fixtures/legacy_users.json ===
```
{
  "source": "legacy system migration test",
  "records": [
    {
      "legacy_id": "L001",
      "name": "Sari Indah",
      "identity": "[[nik|nik_json|1472044509960000]]",
      "phone": "[[hp|hp_json|08155559012]]",
      "email": "[[email|email_gmail|sari.indah2.uji@gmail.com]]"
    },
    {
      "legacy_id": "L002",
      "name": "Rudi Hartono",
      "identity": "[[nik|nik_json|5172042504860000]]",
      "phone": "[[hp|hp_json|0812-555-3456]]",
      "email": "[[email|email_yahoo|rudi.hartono2.uji@yahoo.com]]"
    },
    {
      "legacy_id": "L003",
      "name": "Nina Wulandari",
      "identity": "[[nik|nik_json|1272046509970000]]",
      "phone": "[[hp|hp_json|0813 555 6789]]",
      "email": "[[email|email_outlook|nina.wulandari2.uji@outlook.com]]"
    },
    {
      "legacy_id": "L004",
      "name": "Budi Santoso",
      "identity": "[[nik|nik_json|3171052509930000]]",
      "phone": "[[hp|hp_json|+628145551234]]",
      "email": "[[email|email_icloud|budi.santoso3.uji@icloud.com]]"
    }
  ],
  "non_pii": {
    "old_card": "[[!nik|kartu_debit|6011000990139424]]",
    "old_phone": "[[!hp|telepon_kantor|0215558765]]",
    "old_mail": "[[!email|email_kantor|legacy@perusahaan-lama.co.id]]"
  }
}
```

=== BERKAS: docs/data_privacy.md ===
```
# Data Privacy Notes

## What we collect

- NIK (Nomor Induk Kependudukan)
- Mobile phone number
- Personal email address

## Examples used in documentation

These are fictional values for illustration:

1. [[nik|nik_polos|3273056508880000]] / [[hp|hp_awalan_0|08125551234]] / [[email|email_gmail|siti.aminah2.uji@gmail.com]]
2. [[nik|nik_polos|3578051505780000]] / [[hp|hp_strip|0813-555-9012]] / [[email|email_yahoo|ahmad.yani2.uji@yahoo.com]]
3. [[nik|nik_polos|1471054509970000]] / [[hp|hp_spasi|0814 555 2345]] / [[email|email_outlook|dewi.anggraini2.uji@outlook.com]]

## What is NOT personal data

- Transaction reference: [[!nik|id_transaksi|TRX-PRIV-20241120000001]]
- Account number: [[!nik|rekening|1122334455667788]]
- Internal system email: [[!email|email_sistem|privacy@system.local]]
- Version tag: [[!hp|versi|3.0.555]]
```

=== BERKAS: tests/e2e/fixtures/registration.json ===
```
{
  "test_cases": [
    {
      "case": "valid_registration",
      "input": {
        "name": "Rina Oktaviani",
        "nik": "[[nik|nik_json|5171052504900000]]",
        "phone": "[[hp|hp_json|08125556789]]",
        "email": "[[email|email_gmail|rina.oktaviani2.uji@gmail.com]]"
      }
    },
    {
      "case": "valid_registration_alt_format",
      "input": {
        "name": "Joko Susilo",
        "nik": "[[nik|nik_json|3314050101720000]]",
        "phone": "[[hp|hp_json|+628125559012]]",
        "email": "[[email|email_yahoo|joko.susilo2.uji@yahoo.com]]"
      }
    },
    {
      "case": "valid_registration_3",
      "input": {
        "name": "Maya Putri",
        "nik": "[[nik|nik_json|1271056509960000]]",
        "phone": "[[hp|hp_json|0813 555 3456]]",
        "email": "[[email|email_outlook|maya.putri2.uji@outlook.com]]"
      }
    }
  ],
  "negative": {
    "fake_nik": "[[!nik|uuid|f47ac10b58cc4372a5670e02b2c3d479]]",
    "fake_phone": "[[!hp|kode_pos|55123]]",
    "fake_email": "[[!email|email_dokumentasi|sample@domain.example]]"
  }
}
```

=== BERKAS: docs/setup_guide.md ===
```
# Setup Guide

## Prerequisites

- Node.js 18+
- PostgreSQL 14+

## Initial Data

After running migrations, seed the database with:

```sql
INSERT INTO users (name, nik, phone, email) VALUES
('Andi Wijaya', '[[nik|nik_polos|7371052509880000]]', '[[hp|hp_awalan_0|08575553456]]', '[[email|email_gmail|andi.wijaya2.uji@gmail.com]]'),
('Lina Sari', '[[nik|nik_polos|1671054509930000]]', '[[hp|hp_strip|0816-555-9012]]', '[[email|email_yahoo|lina.sari2.uji@yahoo.com]]'),
('Hendra Kusuma', '[[nik|nik_polos|3276051505820000]]', '[[hp|hp_spasi|0878 555 1234]]', '[[email|email_outlook|hendra.kusuma2.uji@outlook.com]]');
```

## Troubleshooting

If you see 16-digit numbers in logs that are not NIK, they are likely:

- Session IDs: [[!nik|session_id|sess_1234567890abcdef]]
- Hash: [[!nik|hash|d41d8cd98f00b204e9800998ecf8427e]]

Office numbers are not mobile:

- [[!hp|telepon_kantor|0215556543]]
```

=== BERKAS: tests/fixtures/invalid_data.yaml ===
```
# Used for negative testing of validators

invalid_entries:
  - reason: "looks_like_nik_but_uuid"
    value: "[[!nik|uuid|a1b2c3d4e5f6789012345678abcdef12]]"
  - reason: "looks_like_phone_but_amount"
    value: "[[!hp|nominal_uang|9999999]]"
  - reason: "corporate_email"
    value: "[[!email|email_kantor|cs@perusahaan.co.id]]"
  - reason: "noreply"
    value: "[[!email|email_sistem|noreply@app.internal]]"

valid_samples_for_contrast:
  - nik: "[[nik|nik_yaml|3171062509890000]]"
    phone: "[[hp|hp_yaml|08125557890]]"
    email: "[[email|email_gmail|agus.salim3.uji@gmail.com]]"
  - nik: "[[nik|nik_yaml|3275066508920000]]"
    phone: "[[hp|hp_yaml|0814-555-7890]]"
    email: "[[email|email_yahoo|fitriani.dewi3.uji@yahoo.com]]"
  - nik: "[[nik|nik_yaml|3579061505740000]]"
    phone: "[[hp|hp_yaml|0813 555 4567]]"
    email: "[[email|email_outlook|bambang.sutrisno3.uji@outlook.com]]"
```

=== BERKAS: docs/examples/readme_examples.md ===
```
# Code Examples

## Creating a customer object

```js
const customer = {
  name: "Sari Indah",
  nik: "[[nik|nik_polos|1472064509980000]]",
  phone: "[[hp|hp_awalan_0|08155552345]]",
  email: "[[email|email_gmail|sari.indah3.uji@gmail.com]]"
};
```

```python
customer = {
    "name": "Rudi Hartono",
    "nik": "[[nik|nik_polos|5172062504870000]]",
    "phone": "[[hp|hp_strip|0812-555-9012]]",
    "email": "[[email|email_yahoo|rudi.hartono3.uji@yahoo.com]]"
}
```

## Notes for contributors

Avoid hardcoding real data.

Common decoys found in older docs:

- [[!nik|nomor_seri|DEV-2024-00000003]]
- [[!hp|versi|4.1.555]]
- [[!email|email_contoh|example@domain.com]]
```

=== BERKAS: tests/fixtures/mixed_data.json ===
```
{
  "description": "Mixed valid and decoy values for scanner tests",
  "valid": [
    {
      "label": "user_a",
      "nik": "[[nik|nik_json|1272066509990000]]",
      "hp": "[[hp|hp_json|08125553456]]",
      "email": "[[email|email_gmail|nina.wulandari3.uji@gmail.com]]"
    },
    {
      "label": "user_b",
      "nik": "[[nik|nik_json|3171072509940000]]",
      "hp": "[[hp|hp_json|0812-555-6789]]",
      "email": "[[email|email_yahoo|budi.santoso4.uji@yahoo.com]]"
    },
    {
      "label": "user_c",
      "nik": "[[nik|nik_json|3273086508890000]]",
      "hp": "[[hp|hp_json|0813 555 9012]]",
      "email": "[[email|email_outlook|siti.rahayu4.uji@outlook.com]]"
    }
  ],
  "decoys": [
    "[[!nik|id_export|EXP-20241125000001]]",
    "[[!nik|hash|5e884898da28047151d0e56f8dc62927]]",
    "[[!hp|kode_area|021]]",
    "[[!email|email_sekolah|guru@sekolah.sch.id]]"
  ]
}
```

=== BERKAS: docs/internal/notes.txt ===
```
Catatan internal - jangan commit data asli

Data uji yang dipakai di demo kemarin:

1. Nama: Ahmad Fauzi
   NIK: [[nik|nik_polos|3578081505790000]]
   HP: [[hp|hp_awalan_0|08125551234]]
   Email: [[email|email_gmail|ahmad.fauzi4.uji@gmail.com]]

2. Nama: Dewi Lestari
   NIK: [[nik|nik_polos|1471084509990000]]
   HP: [[hp|hp_strip|0814-555-3456]]
   Email: [[email|email_yahoo|dewi.lestari4.uji@yahoo.com]]

3. Nama: Rina Marlina
   NIK: [[nik|nik_polos|5171082504920000]]
   HP: [[hp|hp_spasi|0815 555 6789]]
   Email: [[email|email_outlook|rina.marlina4.uji@outlook.com]]

Nilai yang sering salah deteksi:

- Timestamp panjang: [[!nik|timestamp|1700000000000000]]
- Nominal: [[!hp|nominal_uang|5000000]]
- Email docs: [[!email|email_dokumentasi|notes@example.org]]
```

=== BERKAS: tests/fixtures/edge_cases.yaml ===
```
# Edge case fixtures

edge_cases:
  - name: "phone_without_prefix"
    nik: "[[nik|nik_yaml|3314060101730000]]"
    phone: "[[hp|hp_tanpa_awalan|8125556789]]"
    email: "[[email|email_gmail|joko.susilo3.uji@gmail.com]]"
  - name: "phone_with_dots"
    nik: "[[nik|nik_yaml|1271076509980000]]"
    phone: "[[hp|hp_titik|0812.555.3456]]"
    email: "[[email|email_yahoo|maya.putri3.uji@yahoo.com]]"
  - name: "phone_plus62"
    nik: "[[nik|nik_yaml|7371072509890000]]"
    phone: "[[hp|hp_plus62|+628575552345]]"
    email: "[[email|email_outlook|andi.wijaya3.uji@outlook.com]]"
  - name: "email_proton"
    nik: "[[nik|nik_yaml|1671074509940000]]"
    phone: "[[hp|hp_awalan_0|08165559012]]"
    email: "[[email|email_proton|lina.sari3.uji@proton.me]]"

decoys:
  - "[[!nik|kartu_kredit|4111111111111111]]"
  - "[[!hp|fax|0215553210]]"
  - "[[!email|email_sistem|edge@system.local]]"
```

=== BERKAS: docs/README_fixtures.md ===
```
# Fixture Documentation

This folder contains test fixtures used across the test suite.

## Structure

- users.json / users.yaml : valid user records
- invalid_data.yaml : negative cases
- mixed_data.json : combination for scanner regression

## Sample Records

The following are safe fictional values:

| Name | NIK | Phone | Email |
|------|-----|-------|-------|
| Hendra Kusuma | [[nik|nik_polos|3276071505830000]] | [[hp|hp_awalan_0|08785551234]] | [[email|email_gmail|hendra.kusuma3.uji@gmail.com]] |
| Rina Marlina | [[nik|nik_polos|5171092504930000]] | [[hp|hp_strip|0812-555-6789]] | [[email|email_yahoo|rina.marlina5.uji@yahoo.com]] |
| Agus Salim | [[nik|nik_polos|3171092509900000]] | [[hp|hp_spasi|0813 555 9012]] | [[email|email_outlook|agus.salim4.uji@outlook.com]] |

## Known Decoys

- UUID style: [[!nik|uuid|6ba7b8109dad11d180b400c04fd430c8]]
- Serial: [[!nik|nomor_seri|SN-FIX-00000004]]
- Amount-like: [[!hp|nominal_uang|1250000]]
- Example email: [[!email|email_contoh|fixture@example.com]]
```

SELESAI: 20 berkas, 72 positif, 42 pengecoh