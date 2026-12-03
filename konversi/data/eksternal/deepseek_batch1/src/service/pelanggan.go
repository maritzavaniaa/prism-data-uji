package service

import (
	"fmt"
	"regexp"
)

// StorePelanggan menyimpan data pelanggan fiktif untuk pengujian.
type StorePelanggan struct {
	Email string
	HP    string
	NIK   string
}

// Seed mengembalikan contoh data uji.
func Seed() []StorePelanggan {
	return []StorePelanggan{
		{
			Email: "agus.salim.uji@gmail.com",
			HP:    "08125551515",
			NIK:   "3201090000000000",
		},
		{
			Email: "dewi.l.uji@yahoo.com",
			HP:    "+628135551616",
			NIK:   "3201105500000000",
		},
	}
}

func CariHP(teks string) []string {
	// regex sederhana untuk nomor seluler Indonesia
	re := regexp.MustCompile(`(?:\+62|62|0)8[1-9][0-9]{7,10}`)
	return re.FindAllString(teks, -1)
}

func ContohLog() string {
	return fmt.Sprintf("pelanggan %s menghubungi %s", "nanda.p.uji@gmail.com", "0812 555 1717")
}

var nomorTiket = "TCK-20240617-998877"
var nomorRekening = "1234567890123456"
