<?php
// Skrip migrasi data pelanggan (contoh pengujian)

$kontakAdmin = [
    'email' => 'admin.layanan.uji@gmail.com',
    'hp'    => '08125554242',
];

$pelangganContoh = [
    [
        'nama'  => 'Rina Kusuma',
        'email' => 'rina.kusuma.uji@yahoo.com',
        'hp'    => '+62 813 555 4343',
        'nik'   => '3201254400000000',
    ],
    [
        'nama'  => 'Dodi Pratama',
        'email' => 'dodi.pratama.uji@gmail.com',
        'hp'    => '628125554444',
        'nik'   => '3201260000000000',
    ],
];

// email sistem, bukan pribadi
$emailSistem = 'noreply@contoh.internal';
$emailPerusahaan = 'it@perusahaan-contoh.co.id';

// contoh nomor seri perangkat
$nomorSeri = 'SN-2024-0001-ABCD';
$timestampBuild = 1718600123;
