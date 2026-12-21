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
Operasi CREATE, READ, dan UPDATE dari P14 tetap dipertahankan. Pengelolaan data lebih dari satu tabel
tidak termasuk dalam pembahasan P15.
## Catatan Tahapan Pengembangan
**Tahap A – Pendahuluan**
- Posisi P15: Melanjutkan aplikasi P14 dengan menambahkan operasi DELETE dan mengintegrasikan CRUD.
- Fokus pengembangan: Penghapusan data melalui POST dan integrasi CRUD pada satu tabel.
- Status: Ruang lingkup pengembangan telah dipahami.
- Perubahan kode: Belum dilakukan pada tahap ini.

**Catatan pengujian:** pengujian pada dokumen ini dijalankan otomatis dengan bantuan Claude (PHP 8.3, MariaDB 10.11, Chromium, server bawaan PHP) memakai data SQL P14. Pengujian di Laragon **belum dilakukan**.

## B.1 Pemeriksaan Artefak P14
- Direktori sumber: `pertemuan - 14/`
- Fitur DELETE: Belum tersedia pada baseline P14.

**Catatan hasil pemeriksaan:** Kode P14 diperiksa: CREATE, READ, dan UPDATE tersedia, DELETE belum ada.

## B.2 Pemeriksaan Struktur Direktori
- `index.php`, `fungsi.php`, `koneksi.php`, `script.js`, `style.css`, `README.md`: Tersedia
- `hasildbpertemuan15.sql`: Tersedia
- Direktori `img/` dan berkas `foto-profil.jpg`: Tersedia
- Layanan Apache dan MySQL (Laragon): [Tersedia]
- Alamat aplikasi P15: [http://localhost:8080/PWD/2627o/ti1a/2611500019-PWD-TI1A-2627O/pertemuan-15/pertemuan-15/]

## B.3 Pemeriksaan Basis Data dan Tabel Kontak
- Nama basis data: `db_pwd_2611500019`
- Nama tabel: `tbl_kontak_2611500019`
- Atribut primary key: `id` (`INT`, `AUTO_INCREMENT`)
- Jumlah record pada SQL: 7 (ID 1 sampai 7)
- Perubahan struktur basis data: Tidak ada

**Catatan:** `hasildbpertemuan15.sql` berisi data yang sama dengan SQL P14. Ekspor ulang setelah praktik di Laragon agar memuat data terbaru. Untuk pengujian di MariaDB, collation `utf8mb4_0900_ai_ci` diganti sementara pada salinan uji.

### Tahap C – Memahami Konsep dan Alur Operasi DELETE
- Operasi: DELETE berdasarkan primary key (`id`).
- Metode pengiriman: POST setelah konfirmasi pengguna.
- Pemrosesan: Validasi primary key dan MySQLi Prepared Statement.
- Penanganan hasil: PRG dan flash message berbasis session.
- Tujuan penghapusan: Satu record pada tabel `tbl_kontak_2611500019`.

### D.1 Menambahkan Aksi DELETE
- Berkas: `index.php`
- Lokasi: Pemeriksaan daftar aksi formulir POST.
- Aksi yang diizinkan: `tambah`, `update`, dan `hapus`.
- Status: Selesai.

### D.2 Validasi Primary Key DELETE
- Berkas: `index.php`
- Variabel: `$idInput` dan `$idHapus`.
- Validasi: `FILTER_VALIDATE_INT` dengan minimum `1`.
- Pengujian fungsional: ID `abc`, `0`, dan `-1` ditolak tanpa menghapus data.

### E. Menjalankan Operasi DELETE
- Kueri: `DELETE FROM tbl_kontak_2611500019 WHERE id = ?`.
- Pemrosesan: MySQLi Prepared Statement, parameter `$idHapus` bertipe integer.
- Pemeriksaan hasil: `mysqli_stmt_affected_rows()`.
- Penutupan statement: `mysqli_stmt_close()`.
- ID `999` (tidak ada): pesan "Data tidak ditemukan atau tidak ada data yang dihapus."
- Kegagalan persiapan dan eksekusi kueri diperiksa dari kode, tidak disimulasikan.

### F. Menerapkan PRG dan Flash Message
- Pengalihan: `index.php#contact` setelah pemrosesan DELETE.
- Pola: Post-Redirect-Get (PRG).
- Pesan: Keberhasilan dan kesalahan melalui session, hilang setelah halaman dimuat ulang.

### G. Menambahkan Formulir DELETE
- Berkas: `index.php` dan `style.css`.
- Formulir: POST dengan nilai `aksi` dan `id`.
- Konfirmasi: JavaScript `confirm()`.
- Tampilan: Tombol Edit dan Delete pada setiap record; CSS `.tombol-edit` yang tidak terpakai dihapus.
- Pengujian pembatalan penghapusan: Berhasil.
- Pengujian penghapusan dan pesan flash: Berhasil.
- Pemeriksaan data setelah halaman dimuat ulang: Berhasil.
- Siklus CRUD (data uji ID 12: CREATE, READ, UPDATE, DELETE): Berhasil.

### H. Persiapan UAS
- Ruang lingkup: Pengembangan aplikasi CRUD satu tabel.
- Materi: HTML, CSS, PHP, MySQLi, validasi, session, PRG, dan Git/GitHub.
- Durasi UAS: 100 menit.
- Lingkungan pengerjaan: Laragon dan localhost.
- Pengumpulan: Repositori GitHub dan LMS.
- Status: [Persiapan teknis dan materi telah diperiksa.]
