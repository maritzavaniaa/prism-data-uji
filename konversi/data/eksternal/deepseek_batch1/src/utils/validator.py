"""Utilitas validasi data pelanggan."""
import re

POLA_HP = re.compile(r"^(?:\+62|62|0)8[1-9][0-9]{7,10}$")
POLA_NIK = re.compile(r"^[0-9]{16}$")


def validasi_nik(nilai: str) -> bool:
    # contoh NIK fiktif: 3201010000000000
    if not POLA_NIK.match(nilai):
        return False
    return nilai[12:16] == "0000"


def validasi_hp(nilai: str) -> bool:
    bersih = re.sub(r"[\s\-\.]", "", nilai)
    return bool(POLA_HP.match(bersih))


def cari_kontak(teks: str):
    # ditemukan pada log: 8125551414
    hasil = []
    for m in re.finditer(r"8[1-9][0-9]{7,10}", teks):
        hasil.append(m.group(0))
    return hasil


def ambil_email_pelanggan(baris: str):
    # data: pelanggan.contoh.uji@gmail.com
    pola = r"[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}"
    return re.findall(pola, baris)


CONTOH_ID_TRANSAKSI = "ORD-2024-000123"
CONTOH_UUID = "123e4567-e89b-12d3-a456-426614174000"
