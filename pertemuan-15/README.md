# PWD – Pertemuan 15 (DELETE melalui POST dan Integrasi CRUD)
## Identitas Pengembangan
- Mata kuliah: Pemrograman Web Dasar
- Pertemuan: 15
- Topik: CRUD – DELETE melalui POST dan Persiapan UAS
- Direktori pengembangan: `pertemuan - 15/`
- Baseline: Kode final P14
## Ruang Lingkup P15
Pengembangan P15 melanjutkan aplikasi P14 dengan menambahkan operasi DELETE pada tabel
`tbl_kontak_2611500019` serta mengintegrasikan operasi CRUD.
Ruang lingkup pengembangan meliputi:
1. Penambahan formulir Delete pada halaman READ.
2. Pengiriman permintaan penghapusan menggunakan metode POST setelah konfirmasi pengguna.
3. Pemeriksaan metode HTTP dan validasi primary key.
4. Eksekusi DELETE menggunakan MySQLi Prepared Statement dengan kondisi WHERE berdasarkan primary key.
5. Penerapan PRG dan flash message berbasis session.
6. Integrasi dan pengujian CREATE, READ, UPDATE, dan DELETE pada satu tabel.
7. Identifikasi dan perbaikan galat serta pembaruan dokumentasi.
8. Pengelolaan perkembangan kode menggunakan Git/GitHub.

Operasi CREATE, READ, dan UPDATE dari P14 tetap dipertahankan. Pengelolaan data lebih dari satu
tabel tidak termasuk dalam pembahasan P15.
## Catatan Tahapan Pengembangan
**Tahap A – Pendahuluan**
- Posisi P15: Melanjutkan aplikasi P14 dengan menambahkan operasi DELETE dan mengintegrasikan CRUD.
- Fokus pengembangan: Penghapusan data melalui POST dan integrasi CRUD pada satu tabel.
- Status: Ruang lingkup pengembangan telah dipahami.
- Perubahan kode: Belum dilakukan pada tahap ini.

**Catatan pengujian:** pemeriksaan dan pengujian dijalankan otomatis dengan bantuan Claude (PHP 8.3 server bawaan,
MariaDB 10.11, Chromium) memakai data ekspor basis data P14, bukan di Laragon.

## B.1 Pemeriksaan Artefak P14
- Direktori sumber: `pertemuan - 14/`
- Status aplikasi: [Dapat dijalankan]
- Fitur READ: [Data berhasil ditampilkan]
- Fitur CREATE: [Berhasil]
- Fitur UPDATE: [Berhasil]
- Fitur DELETE: Belum tersedia pada baseline P14.

**Catatan hasil pemeriksaan:**
[Halaman menampilkan 7 record. Data uji berhasil ditambahkan lalu diubah, dan pesan keberhasilan tampil. Basis data uji dikembalikan ke kondisi awal setelahnya.]

**Status pemeriksaan:** [Berhasil]

**Catatan kendala:** [MariaDB tidak mengenal collation `utf8mb4_0900_ai_ci`, sehingga pada salinan SQL untuk pengujian diganti `utf8mb4_unicode_ci`.]

## B.2 Pemeriksaan Struktur Direktori dan Lingkungan Pengembangan
**Hasil pemeriksaan struktur direktori:**
- `index.php`: [Tersedia]
- `fungsi.php`: [Tersedia]
- `koneksi.php`: [Tersedia]
- `script.js`: [Tersedia]
- `style.css`: [Tersedia]
- `README.md`: [Tersedia]
- `hasildbpertemuan14.sql` (baseline): [Tersedia pada `pertemuan - 14/`]
- Direktori `img/` dan berkas `foto-profil.jpg`: [Tersedia]

**Hasil pemeriksaan layanan:**
- Apache: [Tidak diperiksa; pengujian memakai server bawaan PHP]
- MySQL: [Diganti MariaDB 10.11, berjalan]

**Hasil pengujian aplikasi:**
- Halaman utama: [Dapat diakses]
- Tampilan profil dan navigasi: [Halaman dan foto profil termuat]
- Penyajian data kontak: [Data berhasil ditampilkan]

**Status pemeriksaan:** [Berhasil untuk lingkungan uji; Laragon belum diperiksa]
