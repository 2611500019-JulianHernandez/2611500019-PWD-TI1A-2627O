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

## B.3 Pemeriksaan Basis Data dan Tabel Kontak
- Nama basis data: `db_pwd_2611500019`
- Nama tabel: `tbl_kontak_2611500019`
- Atribut primary key: `id`
- Tipe data `id`: `INT`
- `AUTO_INCREMENT`: [Ya]
- Jumlah record saat pemeriksaan: [7]
- Record yang tersedia untuk pengujian: [ID 1 sampai 7]

**Hasil pemeriksaan:**
- Basis data tersedia: [Ya]
- Tabel kontak tersedia: [Ya]
- Struktur atribut sesuai: [Ya]
- Primary key dan `AUTO_INCREMENT` sesuai: [Ya]
- Record kontak tersedia: [Ya]

**Status pemeriksaan:** [Berhasil]

**Catatan kendala:** [Tidak ada]

### Tahap C – Memahami Konsep dan Alur Operasi DELETE
- Operasi: DELETE berdasarkan primary key (`id`).
- Metode pengiriman: POST setelah konfirmasi pengguna.
- Pemrosesan: Validasi primary key dan MySQLi Prepared Statement.
- Penanganan hasil: PRG dan flash message berbasis session.
- Tujuan penghapusan: Satu record pada tabel `tbl_kontak_2611500019`.
- Perubahan kode: Belum dilakukan pada tahap ini.
- Status: Alur operasi DELETE telah dipahami.

### D.1 Menambahkan Aksi DELETE
- Berkas: `index.php`
- Lokasi: Pemeriksaan daftar aksi formulir POST.
- Aksi yang diizinkan: `tambah`, `update`, dan `hapus`.
- Status: Selesai.

### D.2 Validasi Primary Key DELETE
- Berkas: `index.php`
- Variabel: `$idInput` dan `$idHapus`.
- Validasi: `FILTER_VALIDATE_INT` dengan minimum `1`.
- Status: Kode validasi telah ditambahkan.
- Pengujian fungsional: Dilakukan pada tahap G.

### E. Menjalankan Operasi DELETE
- Berkas: `index.php`
- Kueri: `DELETE FROM tbl_kontak_2611500019 WHERE id = ?`.
- Pemrosesan: MySQLi Prepared Statement.
- Parameter: `$idHapus` dengan tipe integer.
- Pemeriksaan hasil: `mysqli_stmt_affected_rows()`.
- Penanganan hasil: Pesan keberhasilan atau kesalahan melalui session.
- Penutupan statement: `mysqli_stmt_close()`.
- Pengujian fungsional: Dilakukan pada tahap G.
- Status: Kode DELETE telah ditambahkan.

### F. Menerapkan PRG dan Flash Message
- Pengalihan: `index.php#contact` setelah pemrosesan DELETE.
- Pola: Post-Redirect-Get (PRG).
- Pesan: Keberhasilan dan kesalahan melalui session.
- Penampilan pesan: Menggunakan mekanisme flash message P14.
- Pengujian fungsional: Dilakukan pada tahap G.
- Status: Pemeriksaan kode selesai.

### G. Menambahkan Formulir DELETE
- Berkas: `index.php` dan `style.css`.
- Formulir: POST dengan nilai `aksi` dan `id`.
- Konfirmasi: JavaScript `confirm()`.
- Tampilan: Tombol Edit (oranye) dan Delete (merah) pada setiap record; aturan `.tombol-edit` P14 yang tidak terpakai dihapus.
- Pengujian pembatalan penghapusan: Berhasil.
- Pengujian penghapusan dan pesan flash: Berhasil.
- Pemeriksaan data setelah halaman dimuat ulang: Berhasil.
- Pengujian validasi primary key (`abc`, `0`, `-1`, `1.5`, kosong, tanpa `id`, larik): Ditolak, data tidak berubah.
- Pengujian ID tidak ada (`999`): Pesan data tidak ditemukan.
- Pengujian permintaan GET: Tidak menghapus data.
- Siklus CRUD: CREATE, READ, UPDATE, dan DELETE berhasil pada satu record uji; 7 record lama tidak berubah.
- Status: Selesai.

**Catatan basis data:** `hasildbpertemuan15.sql` adalah salinan ekspor P14, bukan ekspor baru dari phpMyAdmin,
karena record uji sudah dihapus dan 7 record lama tidak berubah. Ekspor ulang setelah pengujian di Laragon.

### H. Persiapan UAS
- Ruang lingkup: Pengembangan aplikasi CRUD satu tabel.
- Materi: HTML, CSS, PHP, MySQLi, validasi, session, PRG, dan Git/GitHub.
- Durasi UAS: 100 menit.
- Lingkungan pengerjaan: Laragon dan localhost.
- Pengumpulan: Repositori GitHub dan LMS.
- Status: [Belum diperiksa oleh mahasiswa]
