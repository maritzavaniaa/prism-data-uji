export interface Kontak {
  nama: string;
  email: string;
  hp: string;
}

export const kontakAdmin: Kontak = {
  nama: "Admin Layanan",
  email: "admin.layanan.uji@gmail.com",
  hp: "+62 812 555 1818",
};

export const kontakDarurat: Kontak = {
  nama: "Tim Support",
  email: "support.tim.uji@outlook.com",
  hp: "08135551919",
};

// contoh dari dokumentasi internal
// email sistem: noreply@contoh.internal
// email perusahaan: it@perusahaan-contoh.co.id

export const DAFTAR_PELANGGAN = [
  { nama: "Rina", email: "rina.k.uji@gmail.com", hp: "628125552020" },
  { nama: "Dodi", email: "dodi.p.uji@yahoo.com", hp: "0813 555 2121" },
  { nama: "Maya", email: "maya.s.uji@icloud.com", hp: "08125552222" },
];

export const VERSI_APP = "2.4.1";
export const BUILD_TIMESTAMP = 1718600000;
