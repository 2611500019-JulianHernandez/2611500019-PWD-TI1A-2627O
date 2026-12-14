# PWD – Pertemuan 14 (UPDATE II)
## Identitas Pengembangan
- Mata kuliah: Pemrograman Web Dasar
- Pertemuan: 14
- Topik: CRUD – UPDATE II: Validasi dan Penyimpanan Perubahan Data
- Direktori pengembangan: `pertemuan - 14/`
- Baseline: Kode final P13
## Ruang Lingkup P14
Pengembangan P14 melanjutkan aplikasi P13 dengan menambahkan proses validasi dan penyimpanan
perubahan data melalui operasi UPDATE pada tabel `tbl_kontak_2611500019`.
Ruang lingkup pengembangan meliputi:
1. Pemrosesan formulir edit menggunakan metode POST.
2. Validasi primary key dan data masukan di sisi peladen.
3. Normalisasi masukan sebelum penyimpanan.
4. Penyimpanan perubahan menggunakan MySQLi Prepared Statement.
5. Penerapan PRG dan flash message berbasis session.
6. Pemertahanan nilai masukan ketika validasi atau UPDATE tidak berhasil.
7. Pengujian UPDATE dan verifikasi hasil melalui READ.
8. Dokumentasi dan pengelolaan perkembangan kode menggunakan Git/GitHub.
Operasi CREATE dan READ dari P13 tetap dipertahankan. Operasi DELETE tidak termasuk dalam pembahasan
P14.
## Catatan Tahapan Pengembangan
**Tahap A – Pendahuluan**
- Posisi P14: Melanjutkan proses UPDATE dari pemilihan data dan formulir edit pada P13.
- Fokus pengembangan: Validasi dan penyimpanan perubahan data.
- Status: Ruang lingkup pengembangan telah dipahami.
- Perubahan kode: Belum dilakukan pada tahap ini.

## B.1 Pemeriksaan Artefak P13
- Direktori sumber: `pertemuan - 13/`
- Status aplikasi: [Dapat dijalankan]
- Tampilan profil dan navigasi: [Berfungsi]
- Fitur READ: [Data berhasil ditampilkan]
- Formulir edit: [Data record berhasil ditampilkan]
- Fitur CREATE: [Berhasil]
**Catatan hasil pemeriksaan:**
[Aplikasi P13 dapat dijalankan dengan baik. Tampilan profil dan navigasi berfungsi. Daftar data berhasil ditampilkan. Formulir edit menampilkan data dari record yang dipilih. Formulir tambah dapat digunakan dan data baru berhasil ditambahkan.]
**Status pemeriksaan:** [Berhasil]
**Catatan kendala:**
[Tidak ada]

## B.2 Pemeriksaan Struktur Direktori dan Lingkungan Pengembangan
**Lokasi direktori proyek:**
`C:\laragon\www\PWD\2627o\ti1a\2611500019-PWD-TI1A-2627O>\pertemuan-14`
**Hasil pemeriksaan struktur direktori:**
- `index.php`: [Tersedia]
- `fungsi.php`: [Tersedia]
- `koneksi.php`: [Tersedia]
- `script.js`: [Tersedia]
- `style.css`: [Tersedia]
- `README.md`: [Tersedia]
- `database p13.sql`: [Tersedia]
- Direktori `img/` dan berkas `foto - profil.jpg`: [Tersedia]
**Hasil pemeriksaan layanan:**
- Apache: [Berjalan]
- MySQL: [Berjalan]
**Alamat aplikasi P14:**
`http://localhost:8080/PWD/2627o/ti1a/2611500019-PWD-TI1A-2627O/pertemuan-14/`
**Hasil pengujian aplikasi:**
- Halaman utama: [Dapat diakses]
- Tampilan profil dan navigasi: [Sesuai]
- Penyajian data kontak: [Data berhasil ditampilkan]
**Catatan hasil pemeriksaan:**
[Struktur direktori P14 sudah lengkap, terdiri atas `index.php`, `fungsi.php`, `koneksi.php`, `script.js`, `style.css`, `README.md`, `database p13.sql`, serta direktori `img/` yang berisi `foto - profil.jpg`. Layanan Apache dan MySQL berjalan. Aplikasi P14 dapat diakses melalui alamat lokal yang tercantum. Tampilan profil dan navigasi sudah sesuai, dan data kontak berhasil ditampilkan.]
**Status pemeriksaan:** [Berhasil]
**Catatan kendala:**
[Tidak ada]

## B.3 Pemeriksaan Basis Data dan Tabel Kontak
- Nama basis data: `db_pwd_2611500019`
- Nama tabel: `tbl_kontak_2611500019`
- Atribut primary key: `id`
- Tipe data `id`: `INT`
- `AUTO_INCREMENT`: [Ya]
- Jumlah record saat pemeriksaan: [7]
- Record yang tersedia untuk pengujian: [7]
**Hasil pemeriksaan:**
- Basis data tersedia: [Ya]
- Tabel kontak tersedia: [Ya]
- Struktur atribut sesuai: [Ya]
- Primary key dan `AUTO_INCREMENT` sesuai: [Ya]
- Record kontak tersedia : [Ya]
**Catatan hasil pemeriksaan:**
[Basis data dan tabel kontak tersedia. Atribut id bertipe INT sebagai primary key dengan AUTO_INCREMENT. Tabel memiliki 7 record dan record dengan ID 7 dapat digunakan untuk pengujian.]
**Status pemeriksaan:** [Berhasil]
**Catatan kendala:**
[Tidak ada]

## C. Pemahaman Alur Validasi dan Penyimpanan Perubahan Data

Materi yang telah dipelajari:

1. Alur UPDATE tahap kedua.
2. Pengiriman data formulir edit menggunakan POST.
3. Pemeriksaan metode permintaan dan aksi formulir.
4. Validasi primary key sebelum UPDATE.
5. Normalisasi dan validasi data masukan.
6. Penyimpanan perubahan menggunakan MySQLi Prepared Statement.
7. Pola Post-Redirect-Get (PRG) dan flash message.
8. Pemertahanan nilai masukan menggunakan session.
9. Verifikasi perubahan melalui operasi READ.

**Hasil pemahaman:** Data formulir edit dikirim melalui POST, lalu aksi dan primary key diperiksa. Data dinormalisasi dan divalidasi, keberadaan record dicek, kemudian UPDATE dijalankan. Setelah itu dilakukan redirect dan hasilnya dibaca kembali melalui READ. Jika gagal, masukan disimpan di session.

**Perubahan kode:** Belum ada pada tahap ini.

**Catatan pengujian D sampai J:** pengujian dijalankan otomatis dengan bantuan Claude (PHP 8.3, MariaDB 10.11, Chromium) memakai data ekspor basis data P13.

**Status pembelajaran:** Selesai

## D.1 Pemeriksaan Struktur Formulir Edit

- Berkas yang diperiksa: `index.php`
- Elemen formulir: `#contactForm`
- Metode formulir: `POST`
- Tujuan pengiriman: `index.php`
- Pencegahan pengiriman pada mode edit: Ditemukan
- Data lama pada formulir edit: Ditampilkan
- Tombol formulir tambah: Tersedia

**Hasil pemeriksaan aktual:** Pada baseline, mode edit menampilkan data lama dan memakai `onsubmit="return false;"`. Mode tambah memiliki tombol Kirim dan Batal.

**Status pemeriksaan:** Selesai

## D.2 Mengaktifkan Pengiriman Formulir Edit

- Berkas: `index.php`
- Lokasi perubahan: elemen pembuka `#contactForm`
- Metode pengiriman: `POST`
- Atribut `onsubmit="return false;"`: Sudah dihapus

**Hasil pemeriksaan aktual:** Atribut pencegah pengiriman sudah tidak ada pada elemen formulir.

**Status:** Selesai

## D.3 Menambahkan Aksi Formulir dan Primary Key

- Berkas: `index.php`
- Lokasi penambahan: setelah elemen pembuka `<form>`
- Input tersembunyi `aksi`: Sudah ditambahkan
- Input tersembunyi `id` pada mode edit: Sudah ditambahkan

**Hasil pemeriksaan formulir edit:** `aksi` = update, `id` = 4.

**Hasil pemeriksaan formulir tambah:** `aksi` = tambah.

**Status:** Selesai

**Catatan kendala:** Tidak ada.

## D.4 Pemisahan Tombol Formulir Tambah dan Edit

- Mode tambah: tombol Kirim dan Batal ditampilkan.
- Mode edit: tombol Simpan Perubahan dan tautan Batal ditampilkan.
- Tujuan tautan Batal: sesuai (`index.php#contact`).
- Record tidak ditemukan: tombol pengiriman tidak ditampilkan.

**Catatan hasil pengujian:** Tombol pada kedua mode sudah sesuai.

**Status:** Selesai

**Catatan kendala:** Tidak ada.

## E.1 Pemeriksaan Metode Permintaan

- Berkas: `index.php`
- Pemeriksaan: `$_SERVER["REQUEST_METHOD"] === "POST"`
- Kondisi pemeriksaan: Tetap tersedia
- Posisi pemeriksaan: sebelum pemrosesan data formulir

**Hasil pemeriksaan aktual:** Blok pemrosesan formulir hanya dijalankan untuk permintaan POST.

**Status:** Selesai

## E.2 Pemeriksaan Aksi Formulir

- Variabel aksi: `$aksiForm`
- Nilai yang diizinkan: `tambah` dan `update`
- Pemeriksaan menggunakan: `in_array()`
- Penanganan aksi tidak valid: session, redirect, dan `exit`

**Hasil pemeriksaan aktual:** Kode berada di awal blok POST dan nilainya sesuai dengan hidden input.

**Status:** Selesai

**Catatan kendala:** Tidak ada.

## E.3 Validasi Primary Key

- Variabel masukan: `$idInput`
- Variabel hasil validasi: `$idUpdate`
- Sumber nilai: `$_POST["id"]`
- Fungsi validasi: `FILTER_VALIDATE_INT`, batas minimum `1`
- Penanganan tidak valid: session, redirect, dan `exit`

**Hasil pemeriksaan aktual:** Validasi berada setelah pemeriksaan aksi dan hanya dijalankan untuk aksi `update`.

**Status:** Selesai

## E.4 Pemeriksaan Penanganan Permintaan Tidak Valid

- Aksi formulir tidak valid: Ditangani
- Primary key tidak valid: Ditangani
- Pesan kesalahan disimpan melalui session: Ya
- Redirect dilakukan: Ya
- Pemrosesan dihentikan menggunakan `exit`: Ya
- Urutan pemeriksaan: Sesuai

**Catatan hasil pemeriksaan:** Aksi `hapus` dan ID `abc` yang dikirim lewat POST ditolak tanpa mengubah data.

**Status:** Selesai

**Catatan kendala:** Tidak ada.

## F.1 Pengambilan Data Masukan Formulir

- Sumber data: `$_POST`
- Data teks: nama, email, semester, tanggal, jenis pesan, program studi, dan pesan
- Data checkbox: `minat`
- Pemeriksaan tipe data: `is_string()` dan `is_array()`
- Pembatasan checkbox: `HTML` dan `CSS`
- Penghapusan pilihan ganda: `array_unique()`

**Hasil pemeriksaan aktual:** Semua elemen formulir diambil melalui `$_POST`.

**Status:** Selesai

**Catatan kendala:** Tidak ada.

## F.2 Normalisasi Data Masukan

- Normalisasi teks: `trim()`
- Pembatasan checkbox: `in_array()` dengan nilai `HTML` dan `CSS`
- Penghapusan duplikasi: `array_unique()`
- Penyusunan ulang indeks: `array_values()`

**Hasil pemeriksaan aktual:** Normalisasi berada di dalam blok POST, setelah perulangan checkbox.

**Status:** Selesai

**Catatan kendala:** Tidak ada.

## F.3 Validasi Data Masukan

Validasi sisi peladen memeriksa nama, email, semester, tanggal, jenis pesan, minat, program studi, dan pesan.

**Hasil pemeriksaan aktual:** Kedelapan aturan sesuai modul dan tidak ada validasi ganda.

**Status:** Selesai

**Catatan kendala:** Tidak ada.

## F.4 Penyusunan Nilai Masukan

- Nama larik: `$oldInput`
- Jumlah elemen: 8

**Hasil pemeriksaan aktual:** Larik memuat nama, email, semester, tanggal, jenis_pesan, minat, prodi, dan pesan.

**Status:** Selesai

**Catatan kendala:** Tidak ada.

## F.5 Penanganan Kesalahan Validasi

- Pemeriksaan kesalahan: `count($errors) > 0`
- Session: `form_errors` dan `old_input`
- Pesan keberhasilan lama dihapus dengan `unset($_SESSION["status_validasi"])`

**Hasil pemeriksaan aktual:** Percabangan `if / elseif / else` memisahkan kesalahan validasi, UPDATE, dan CREATE.

**Status:** Selesai

**Catatan kendala:** Tidak ada.

## G.1 Pemeriksaan Keberadaan Record

- Variabel: `$sqlCek`, `$stmtCek`, `$recordAda`
- Tabel: `tbl_kontak_2611500019`
- Kondisi: `WHERE id = ?`
- Parameter: `$idUpdate` bertipe `i`

**Hasil pemeriksaan aktual:** Primary key diikat sebagai parameter, tidak digabung ke teks SQL.

**Status:** Selesai

**Catatan kendala:** Tidak ada.

## G.2 Penyusunan Kueri UPDATE

- Tabel: `tbl_kontak_2611500019`
- Variabel kueri: `$sqlUpdate`
- Jumlah atribut yang diperbarui: 8
- Kondisi: `WHERE id = ?`
- Minat digabung dengan `implode(", ", $minatValid)`

**Hasil pemeriksaan aktual:** Nama kolom sesuai struktur tabel.

**Status:** Selesai

## G.3 Persiapan Kueri UPDATE

- Fungsi: `mysqli_prepare()`
- Koneksi: `$koneksi`
- Kueri: `$sqlUpdate`
- Variabel statement: `$stmtUpdate`

**Hasil pemeriksaan aktual:** Hasil persiapan disimpan pada `$stmtUpdate`.

**Status:** Selesai

## G.4 Pengikatan Parameter UPDATE

- Fungsi: `mysqli_stmt_bind_param()`
- String tipe: `ssisssssi`
- Jumlah parameter: 9
- Primary key: `$idUpdate`

**Hasil pemeriksaan aktual:** Urutan variabel sesuai urutan placeholder.

**Status:** Selesai

## G.5 Eksekusi Kueri UPDATE

- Fungsi eksekusi: `mysqli_stmt_execute()`
- Pesan berhasil: `status_validasi`; pesan gagal: `form_errors`
- Nilai masukan: `old_input`
- Penutupan statement: `mysqli_stmt_close()`

**Hasil pemeriksaan aktual:** Eksekusi dilakukan setelah parameter diikat.

**Status:** Selesai

## G.6 Penanganan Hasil dan Kegagalan UPDATE

- Record tidak ditemukan: Ditangani
- Kueri UPDATE gagal disiapkan: Ditangani
- Eksekusi UPDATE gagal: Ditangani
- Eksekusi UPDATE berhasil: Ditangani
- Nilai masukan dipertahankan ketika gagal: Ya
- Statement ditutup: Ya
- Kode CREATE P13 dipertahankan: Ya

**Catatan hasil pemeriksaan:** Kegagalan persiapan dan eksekusi kueri diperiksa dari kode, tidak disimulasikan.

**Status:** Selesai

**Catatan kendala:** Tidak ada.

## H.1 Memahami Pola PRG

- Pengiriman: POST; setelah redirect: GET
- Redirect: `header()`; penghentian: `exit`
- Pesan sementara: session

**Hasil pemeriksaan aktual:** Pemrosesan POST berada sebelum HTML.

**Status:** Selesai

## H.2 Penentuan Tujuan Redirect

- Variabel: `$updateGagal`
- UPDATE gagal: `index.php?id={id}#contact`
- UPDATE berhasil: `index.php#contact`

**Hasil pemeriksaan aktual:** Hanya ada satu redirect di akhir blok POST.

**Status:** Selesai

**Catatan kendala:** Tidak ada.

## H.3 Pemertahanan Konteks Edit

- Kondisi kegagalan UPDATE: Sesuai
- Primary key disertakan saat gagal: Ya

**Catatan hasil pemeriksaan:** Semester `0` pada record ID 4 kembali ke `index.php?id=4#contact`.

**Status:** Selesai

## H.4 Penampilan Flash Message

- Pesan kesalahan: Tersedia
- Pesan keberhasilan: Tersedia
- Posisi pesan: Sebelum formulir

**Status:** Selesai

## H.5 Pengelolaan Flash Message dan Session

- Pengambilan `form_errors`, `status_validasi`, `old_input`, `blokir_form`: Sesuai
- Penghapusan session setelah diambil: Sesuai
- `hasOldInput`: ditambahkan pada tahap I.2

**Status:** Selesai

**Catatan kendala:** Tidak ada.

## I.1 Penyimpanan Nilai Masukan ke Session

- Validasi gagal: Tersedia
- Record tidak ditemukan: Tersedia
- Kueri UPDATE gagal disiapkan: Tersedia
- Eksekusi UPDATE gagal: Tersedia

**Status pemeriksaan:** Sesuai

**Catatan kendala:** Tidak ada.

## I.2 Pengambilan Nilai Masukan dari Session

- Pengambilan `$oldInput`: Sesuai
- Deklarasi `$hasOldInput`: Sesuai
- Penghapusan `$_SESSION["old_input"]`: Sesuai
- Urutan penempatan: Sesuai

**Status pemeriksaan:** Sesuai

**Catatan kendala:** Tidak ada.

## I.3 Penentuan Sumber Nilai Formulir

- `$nilaiForm` memakai `$dataEdit` jika record ditemukan tanpa old input: Sesuai
- `$nilaiForm` memakai `$oldInput` jika tersedia: Sesuai
- `$minatForm` memakai sumber yang sesuai: Sesuai

**Status pemeriksaan:** Sesuai

**Catatan kendala:** Tidak ada.

## I.4 Pengujian Pemertahanan Nilai Formulir

**Data record yang diuji:** ID 4, Julian Hernandez

| Elemen formulir | Hasil tampilan |
| --- | --- |
| Nama | Sesuai |
| Email | Sesuai |
| Semester | Sesuai |
| Tanggal | Sesuai |
| Radio jenis pesan | Sesuai |
| Checkbox minat | Sesuai |
| Select program studi | Sesuai |
| Pesan | Sesuai |

**Catatan hasil pengujian:** Dengan semester `0`, seluruh masukan tampil kembali dan data di database tidak berubah.

**Status pengujian:** Berhasil

**Catatan kendala:** Tidak ada.

## I.5 Pengujian Primary Key dan Record Tidak Ditemukan

**Primary key tidak valid** (ID `abc`): pesan kesalahan ditampilkan, formulir diblokir.

**Record tidak ditemukan** (ID `999`):
- Pesan kesalahan: Ditampilkan
- Formulir edit: Tidak ditampilkan
- Tombol Simpan Perubahan: Tidak ditampilkan

**Catatan hasil pengujian:** Formulir disembunyikan untuk record yang tidak ada (perilaku dari P13).

**Status pengujian:** Berhasil

**Catatan kendala:** Tidak ada.

## J.1 Memastikan Pemisahan Aksi Formulir

- Formulir tambah: `aksi` = tambah, primary key tidak dikirimkan
- Formulir edit: `aksi` = update, primary key = 4
- Record tidak ditemukan: aksi UPDATE dan primary key tidak dikirimkan

**Status:** Selesai

**Catatan kendala:** Tidak ada.

## J.2 Memastikan Formulir Edit Berdasarkan Record

- Record ditemukan: data awal, tombol Simpan Perubahan, dan tautan Batal ditampilkan.
- Record tidak ditemukan: pesan ditampilkan, tombol pengiriman tidak ditampilkan.
- Mode tambah: tombol Kirim dan Batal ditampilkan.

**Status:** Selesai

## J.3 Menerapkan dan Menguji Kondisi Penampilan Formulir

- Kondisi penampilan: `if (!$blokirForm)`
- Kondisi normal: formulir ditampilkan
- Pengujian sementara `$blokirForm = true`: formulir disembunyikan
- Setelah perintah sementara dihapus: formulir ditampilkan
- Perintah pengujian sementara: sudah dihapus

**Status:** Selesai

## J.4 Memverifikasi Hasil UPDATE melalui READ

**Data record yang diuji:** ID 4. Nama sebelum dan sesudah: Julian Hernandez (yang diubah semester dan pesan).

- Proses UPDATE: Berhasil
- Pesan keberhasilan: Ditampilkan
- Data terbaru pada READ: Ditampilkan
- Kesesuaian data: Sesuai

**Catatan hasil pengujian:** Semester berubah dari 1 ke 2 dan pesan menjadi "Uji UPDATE P14". Record lain tidak berubah, dan data tetap ada setelah halaman dimuat ulang. CREATE juga tetap berfungsi.

**Status:** Berhasil

**Catatan kendala:** Tidak ada.
