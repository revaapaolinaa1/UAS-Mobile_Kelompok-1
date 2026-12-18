# NewsHub - UAS Mobile Kelompok 1

## Deskripsi Aplikasi

NewsHub merupakan aplikasi portal berita berbasis Flutter
yang terintegrasi dengan REST API PHP dan database MySQL.
Aplikasi menerapkan Role Based Access Control (RBAC)
dengan tiga hak akses, yaitu Guest, Member, dan Admin.

## Teknologi yang Digunakan

- Flutter dan Dart
- PHP REST API
- MySQL
- Laragon
- phpMyAdmin
- Visual Studio Code
- Git dan GitHub
- Material Design 3
- Share Plus

## Tahap 1 - Database dan Relasi MySQL

- Menggunakan Laragon dan phpMyAdmin.
- Berhasil mengimpor file schema.sql.
- Database newshub_rbac berhasil dibuat.
- Sebanyak 18 query SQL berhasil dijalankan.
- Berhasil membuat 7 tabel database awal:
  - users
  - sessions
  - categories
  - articles
  - comments
  - reactions
  - bookmarks
- Pengujian SHOW TABLES berhasil.
- Tabel users berisi 2 data pengguna awal.

Status: Tahap 1 selesai.

## Tahap 2 - Backend REST API PHP

- Membuat koneksi PHP dengan database MySQL.
- Membuat autentikasi dan pembagian hak akses pengguna (RBAC).
- Berhasil melakukan pengujian login admin.
- Berhasil menampilkan statistik admin.
- Berhasil menguji CRUD berita (GET, POST, PUT, DELETE).
- Berhasil menguji CRUD kategori (GET, POST, PUT, DELETE).
- Data pengujian berita dan kategori telah dihapus.
- Pengujian dilakukan menggunakan PowerShell melalui REST API.

Status: Tahap 2 selesai.

## Tahap 3 - Flutter dan Portal Berita

- Membuat project Flutter NewsHub.
- Menghubungkan Flutter dengan REST API PHP.
- Menampilkan daftar berita dari database.
- Menampilkan kategori berita.
- Membuat halaman Beranda dan Eksplorasi.
- Membuat halaman detail berita.
- Menambahkan fitur pencarian berita.

Status: Tahap 3 selesai.

## Tahap 4 - Login, Register dan Multi Role

- Membuat halaman login.
- Membuat halaman registrasi member.
- Menghubungkan autentikasi dengan REST API.
- Menerapkan pembagian hak akses pengguna.
- Menyesuaikan navigasi berdasarkan role pengguna.
- Menambahkan fitur profil dan logout.

Status: Tahap 4 selesai.

## Tahap 5 - Admin Dashboard dan CRUD

- Membuat halaman Dashboard Admin.
- Menampilkan statistik portal berita.
- Menambahkan fitur tambah berita.
- Menambahkan fitur edit berita.
- Menambahkan fitur hapus berita.
- Menambahkan pengelolaan kategori.
- Menambahkan pengelolaan member.
- Menambahkan validasi pada form berita.

Status: Tahap 5 selesai.

## Tahap 6 - Member, Interaksi dan Moderasi

- Menambahkan fitur like dan dislike.
- Menambahkan fitur bookmark berita.
- Menambahkan halaman berita tersimpan.
- Menambahkan fitur komentar.
- Menambahkan fitur moderasi komentar oleh admin.
- Membatasi fitur interaksi berdasarkan hak akses pengguna.

Status: Tahap 6 selesai.

---

# Modifikasi dan Penyempurnaan Aplikasi

Modifikasi awal dilakukan pada branch:

`feature/modiifkasi-newshub`

Branch tersebut telah digabungkan ke branch main.
Pengembangan selanjutnya dilakukan pada branch main.

## Modifikasi 1 - Redesign UI dan Tema NewsHub

- Memperbarui desain antarmuka aplikasi.
- Menggunakan kombinasi warna biru dan putih.
- Menyesuaikan tampilan menggunakan Material Design 3.
- Memperbarui desain kartu berita.
- Menyempurnakan tombol, ikon, dan navigasi.
- Membuat tampilan lebih modern dan konsisten.

Status: Selesai.

Commit: e631075

## Modifikasi 2 - Redesign Beranda, Eksplorasi dan Detail Berita

- Memperbarui tampilan halaman Beranda.
- Menambahkan tampilan berita utama.
- Menyempurnakan halaman Eksplorasi.
- Memperbarui tampilan pencarian berita.
- Menyempurnakan tampilan kategori.
- Memperbarui halaman detail berita.
- Menyesuaikan tata letak dengan ukuran layar.

Status: Selesai.

Commit: 393b118

## Modifikasi 3 - Dark Mode dan Light Mode

- Menambahkan pilihan tema gelap dan terang.
- Menambahkan tombol pengubah tema pada AppBar.
- Menyesuaikan warna teks dan latar belakang.
- Menyesuaikan tampilan kartu berita.
- Menyesuaikan halaman login dan register.
- Menyesuaikan halaman member dan admin.
- Mempertahankan fungsi aplikasi sebelumnya.

Status: Selesai.

Commit: 75dd861

## Modifikasi 4 - Trending News

- Menambahkan fitur berita terpopuler.
- Menambahkan endpoint trending pada REST API.
- Menghitung popularitas berdasarkan interaksi pengguna.
- Menggunakan jumlah like, komentar, dan bookmark.
- Membatasi tampilan maksimal lima berita terpopuler.
- Menambahkan bagian Trending News pada halaman Beranda.

Perhitungan skor popularitas:

Trending Score = Like + (Komentar x 2) + (Bookmark x 3)

Status: Kode telah dibuat dan di-push.
Endpoint trending pada backend lokal belum dapat diakses.

Commit:
- a8e2f26
- d177b6c

## Modifikasi 5 - Share Berita

- Menambahkan package share_plus.
- Menambahkan tombol Bagikan Berita.
- Menambahkan tombol Salin Informasi.
- Menyertakan judul, kategori, penulis, dan isi berita.
- Menambahkan fitur berbagi melalui aplikasi yang didukung.
- Menyesuaikan tampilan dengan Dark Mode dan Light Mode.

Status: Kode selesai dan berhasil di-push.
Pengujian fungsi berbagi masih perlu dikonfirmasi.

Commit: a4977e4

## Modifikasi 6 - Penyempurnaan Dashboard Admin

- Memperbarui banner Dashboard Admin.
- Menampilkan lima kartu statistik portal.
- Menambahkan grafik batang statistik.
- Menambahkan ringkasan interaksi pengguna.
- Menambahkan informasi waktu pembaruan dashboard.
- Menambahkan tombol akses cepat pengelolaan data.
- Menambahkan daftar berita terbaru.
- Menambahkan bagian berita terpopuler.
- Menambahkan fitur refresh dashboard.
- Menyesuaikan tampilan dengan ukuran layar.
- Mendukung Dark Mode dan Light Mode.

Status: Dashboard berhasil dijalankan dan di-push.
Bagian berita terpopuler masih memiliki kendala API.

Commit: dfca1d2

## Modifikasi 7 - Reply dan Like Comment

Menambahkan fitur interaksi komentar untuk meningkatkan
kenyamanan pengguna dalam berdiskusi pada berita.

### Fitur yang Ditambahkan

- Membalas komentar seperti Instagram.
- Menampilkan mention nama pengguna yang dibalas.
- Menampilkan dan menyembunyikan balasan komentar.
- Memberikan like dan unlike pada komentar.
- Menampilkan ikon love merah dengan animasi.
- Menampilkan jumlah like pada setiap komentar.
- Mempertahankan posisi scroll saat melakukan interaksi.
- Menyimpan balasan dan like komentar ke database MySQL.
- Mendukung tampilan Light Mode dan Dark Mode.

### File yang Dimodifikasi

- backend/schema.sql
- backend/migrations/007_comment_replies_likes.sql
- backend/newshub_api/interaction.php
- flutter/newshub/lib/api.dart
- flutter/newshub/lib/member.dart

### Perubahan Database

- Penambahan kolom parent_id pada tabel comments.
- Penambahan tabel comment_likes.
- Penambahan relasi komentar dengan balasan komentar.
- Penambahan relasi like komentar dengan pengguna.

Status: Selesai, berhasil diuji, dan di-push.

Commit: d8098a4

## Modifikasi 8 - Validasi dan Konfirmasi Password

Menambahkan validasi password untuk mengurangi kesalahan
pengisian password pada halaman login dan register.

### Fitur yang Ditambahkan

- Menambahkan kolom konfirmasi password pada login.
- Menambahkan kolom konfirmasi password pada register.
- Memvalidasi panjang password minimal 8 karakter.
- Memastikan password dan konfirmasi password sama.
- Menambahkan ikon untuk menampilkan dan menyembunyikan password.
- Menampilkan informasi kesesuaian password.
- Mencegah pengiriman form apabila password tidak sesuai.
- Mendukung tampilan Light Mode dan Dark Mode.

### File yang Dimodifikasi

- flutter/newshub/lib/auth.dart

Modifikasi ini tidak memerlukan perubahan struktur database.
Konfirmasi password hanya digunakan untuk validasi pada Flutter.

Status: Kode selesai dibuat.
Pengujian menyeluruh masih perlu dikonfirmasi.

## Modifikasi 9 - Multiple Image Slider

Menambahkan fitur beberapa foto dalam satu berita
agar pengguna dapat melihat lebih banyak gambar
pada halaman detail berita.

### Fitur yang Ditambahkan

- Menampilkan beberapa foto dalam satu berita.
- Menggunakan PageView pada Flutter.
- Mendukung pergeseran foto ke kanan dan kiri.
- Menambahkan tombol navigasi foto.
- Menambahkan indikator titik pada slider.
- Menampilkan nomor dan jumlah foto.
- Mendukung berita yang hanya memiliki satu foto.
- Menambahkan kolom foto tambahan pada halaman admin.
- Menambahkan tombol Tambah Foto.
- Menambahkan tombol hapus foto tambahan.
- Menampilkan preview slide sebelum berita diterbitkan.
- Menambahkan validasi URL foto.
- Menyimpan foto tambahan ke database MySQL.
- Menghapus tulisan petunjuk geser agar tampilan lebih bersih.
- Mendukung tampilan Light Mode dan Dark Mode.

### File yang Dimodifikasi

- backend/schema.sql
- backend/migrations/009_article_images.sql
- backend/newshub_api/news.php
- flutter/newshub/lib/api.dart
- flutter/newshub/lib/reader.dart
- flutter/newshub/lib/admin.dart

### Perubahan Database

Menambahkan tabel article_images dengan atribut:

| Atribut | Keterangan |
|---------|------------|
| id | Primary key foto |
| article_id | Foreign key berita |
| image_url | URL foto tambahan |
| sort_order | Urutan foto |
| created_at | Waktu penambahan foto |

Foto utama tetap disimpan pada kolom image_url
di tabel articles. Foto tambahan disimpan pada
tabel article_images.

Status: Selesai.
Slide foto berhasil ditampilkan pada seluruh kategori berita.

## Modifikasi 10 - Penambahan dan Penyempurnaan Konten Berita

Menambahkan konten berita pada kategori yang sebelumnya
belum memiliki artikel serta melengkapi foto pada berita
yang sudah tersedia.

### Perubahan yang Dilakukan

- Menambahkan berita kategori Olahraga.
- Menambahkan berita kategori Gaya Hidup.
- Melengkapi foto berita kategori Teknologi.
- Melengkapi foto berita kategori Pendidikan.
- Melengkapi foto berita kategori Kesehatan.
- Menambahkan foto slide pada seluruh kategori.
- Memperbarui data awal pada file schema.sql.

### Daftar Berita Awal

| Kategori | Judul Berita | Jumlah Foto |
|----------|--------------|-------------|
| Teknologi | AI dan masa depan pembelajaran | 3 |
| Pendidikan | Ruang belajar dan budaya membaca | 3 |
| Kesehatan | Aktif bergerak di tengah kesibukan kuliah | 3 |
| Olahraga | Manfaat Olahraga Rutin bagi Kesehatan Mahasiswa | 3 |
| Gaya Hidup | Tips Mengatur Keuangan Bulanan bagi Mahasiswa Kos | 3 |

Data awal pada schema.sql menyediakan lima berita,
lima foto utama, dan sepuluh foto tambahan.

Status: Selesai.
Seluruh kategori telah memiliki berita dengan slide foto.

---

## Perbaikan Bug dan Penyempurnaan Sistem

### Perbaikan CORS

- Menyesuaikan konfigurasi CORS pada REST API PHP.
- Mendukung perubahan port localhost pada Flutter Web.
- Mengizinkan origin localhost dan 127.0.0.1 untuk pengembangan lokal.

Commit: b4da386

### Perbaikan Autentikasi

- Memperbaiki kode autentikasi.
- Memperbaiki kode utama aplikasi.
- Menyesuaikan proses login dan navigasi pengguna.

Commit: 16f8bd6

### Perbaikan Tampilan Kategori Admin

- Memperbaiki tampilan daftar kategori yang sebelumnya kosong.
- Menambahkan pembungkus Material pada ListTile.
- Menyesuaikan keterangan pada kartu kategori.
- Mempertahankan fitur tambah, edit, dan hapus kategori.

Status: Berhasil.
Seluruh nama kategori kembali ditampilkan pada halaman admin.

### Penyempurnaan Tampilan Slide Foto

- Menghapus tulisan Geser untuk melihat foto lainnya.
- Menghilangkan ikon petunjuk geser.
- Mempertahankan tombol navigasi foto.
- Mempertahankan indikator titik dan jumlah foto.

Status: Berhasil.

---

## Hak Akses Pengguna

### Guest

- Melihat daftar berita.
- Membaca detail berita.
- Melihat slide foto berita.
- Mencari berita.
- Melihat kategori berita.
- Melakukan login dan registrasi.
- Mengubah tema aplikasi.

### Member

- Mengakses fitur portal berita.
- Memberikan like dan dislike.
- Memberikan komentar.
- Membalas komentar.
- Memberikan like dan unlike pada komentar.
- Melihat jumlah like komentar.
- Menampilkan dan menyembunyikan balasan komentar.
- Menyimpan berita.
- Melihat berita tersimpan.
- Melihat slide foto berita.
- Mengakses profil.
- Membagikan berita.
- Mengubah tema aplikasi.

### Admin

- Mengakses Dashboard Admin.
- Melihat statistik portal.
- Melihat grafik statistik.
- Menambah, mengedit, dan menghapus berita.
- Menambahkan beberapa foto pada berita.
- Menghapus foto tambahan.
- Melihat preview slide foto berita.
- Mengelola kategori berita.
- Mengelola member.
- Melakukan moderasi komentar.
- Mengubah tema aplikasi.

---

## Struktur Database

Database yang digunakan adalah newshub_rbac.

Setelah dilakukan modifikasi, database memiliki sembilan tabel.

| Tabel | Keterangan |
|-------|------------|
| users | Menyimpan data pengguna |
| sessions | Menyimpan sesi autentikasi |
| categories | Menyimpan kategori berita |
| articles | Menyimpan data berita |
| comments | Menyimpan komentar dan balasan |
| reactions | Menyimpan like dan dislike berita |
| bookmarks | Menyimpan berita tersimpan |
| comment_likes | Menyimpan like pada komentar |
| article_images | Menyimpan foto tambahan berita |

## Data Awal Database

| Data | Jumlah |
|------|--------|
| Tabel | 9 |
| Akun demo | 2 |
| Kategori | 5 |
| Berita | 5 |
| Foto utama | 5 |
| Foto tambahan | 10 |
| Total foto | 15 |

Jumlah tersebut merupakan data awal yang disediakan
pada schema.sql untuk instalasi baru.

## Struktur Project

```text
UAS-Mobile_Kelompok-1/
├── backend/
│   ├── migrations/
│   │   ├── 007_comment_replies_likes.sql
│   │   └── 009_article_images.sql
│   ├── newshub_api/
│   └── schema.sql
├── flutter/
│   └── newshub/
│       ├── lib/
│       │   ├── admin.dart
│       │   ├── api.dart
│       │   ├── auth.dart
│       │   ├── main.dart
│       │   ├── member.dart
│       │   ├── reader.dart
│       │   └── ui.dart
│       └── pubspec.yaml
├── README.md
└── TESTING_REPORT.md
```

---

## Cara Menjalankan Aplikasi

### 1. Menyiapkan Backend

- Jalankan Laragon.
- Aktifkan Apache dan MySQL.
- Pastikan folder backend dapat diakses melalui localhost.
- Buka phpMyAdmin.
- Impor file backend/schema.sql untuk instalasi baru.
- Pastikan konfigurasi koneksi PHP sesuai dengan database.
- Pastikan URL REST API pada api.dart sesuai dengan lokasi backend.

### 2. Memperbarui Database Lama

Untuk database lama yang belum memiliki fitur terbaru,
jalankan file migrasi sesuai kebutuhan:

- 007_comment_replies_likes.sql
- 009_article_images.sql

Jangan menjalankan kembali migrasi yang sudah diterapkan.
Lakukan backup database sebelum menjalankan migrasi.

File schema.sql terbaru digunakan untuk instalasi baru
dan sudah mencakup struktur sembilan tabel serta data awal berita.

### 3. Menyiapkan Flutter

Buka terminal pada folder flutter/newshub.

Jalankan perintah:

```bash
flutter pub get
```

### 4. Menjalankan Flutter Web

```bash
flutter run -d chrome
```

Atau menggunakan port tertentu:

```bash
flutter run -d chrome --web-port=50317
```

### 5. Menjalankan Flutter Windows

```bash
flutter run -d windows
```

Pastikan perangkat pengembangan Windows sudah memenuhi
persyaratan Flutter Desktop.

### 6. Menyesuaikan URL API

Jika lokasi backend berbeda, gunakan parameter API_URL.

Contoh:

```bash
flutter run -d chrome --dart-define=API_URL=http://localhost/UAS-Mobile_Kelompok-1/backend/newshub_api/index.php
```

Sesuaikan URL tersebut dengan lokasi backend masing-masing.

Konfigurasi database dan CORS yang digunakan ditujukan
untuk lingkungan pengembangan dan praktikum lokal,
bukan untuk penggunaan produksi.

---

## Riwayat Commit Modifikasi

| Commit | Keterangan |
|--------|------------|
| e631075 | Redesign UI dan tema NewsHub |
| 393b118 | Redesign Beranda, Eksplorasi dan Detail Berita |
| 75dd861 | Dark Mode dan Light Mode |
| a8e2f26 | Menambahkan fitur Trending News |
| d177b6c | Melengkapi tampilan Trending News |
| a4977e4 | Menambahkan fitur Share Berita |
| dfca1d2 | Penyempurnaan Dashboard Admin |
| b4da386 | Perbaikan konfigurasi CORS |
| 16f8bd6 | Perbaikan autentikasi dan main aplikasi |
| d8098a4 | Reply dan Like Comment |

Modifikasi 8, 9, dan 10 akan dicatat pada riwayat commit
setelah proses commit dan push selesai.

---

## Hasil Pengujian Dashboard Admin

| Pengujian | Status |
|-----------|--------|
| Menjalankan aplikasi | PASS |
| Menampilkan statistik berita | PASS |
| Menampilkan statistik kategori | PASS |
| Menampilkan statistik member | PASS |
| Menampilkan statistik komentar | PASS |
| Menampilkan statistik reaksi | PASS |
| Menampilkan grafik statistik | PASS |
| Menampilkan ringkasan interaksi | PASS |
| Menampilkan berita terbaru | PASS |
| Tampilan Dashboard Light Mode | PASS |
| Menampilkan berita terpopuler | FAIL |

## Hasil Pengujian Modifikasi Terbaru

| Pengujian | Status |
|-----------|--------|
| Membalas komentar | PASS |
| Memberikan like pada komentar | PASS |
| Membatalkan like komentar | PASS |
| Menampilkan slide foto berita | PASS |
| Menambahkan foto berita | PASS |
| Menampilkan slide kategori Teknologi | PASS |
| Menampilkan slide kategori Pendidikan | PASS |
| Menampilkan slide kategori Kesehatan | PASS |
| Menampilkan slide kategori Olahraga | PASS |
| Menampilkan slide kategori Gaya Hidup | PASS |
| Menambahkan berita Olahraga | PASS |
| Menambahkan berita Gaya Hidup | PASS |
| Menampilkan daftar kategori admin | PASS |
| Menghilangkan tulisan petunjuk geser | PASS |
| Validasi konfirmasi password login | Belum dikonfirmasi |
| Validasi konfirmasi password register | Belum dikonfirmasi |
| Pengujian fitur berbagi berita | Belum dikonfirmasi |

Pengujian PASS didasarkan pada hasil pengujian dan tampilan
aplikasi selama proses pengembangan.

Laporan pengujian lebih lengkap tersedia pada:

`TESTING_REPORT.md`

## Kendala yang Masih Tersedia

- Endpoint Trending News pada backend lokal masih memerlukan perbaikan.
- Pengujian menyeluruh terhadap fitur Share Berita masih perlu dikonfirmasi.
- Pengujian validasi konfirmasi password masih perlu dikonfirmasi.
- Data awal schema.sql terbaru perlu diuji pada instalasi database baru.
- Foto berita menggunakan URL eksternal sehingga memerlukan koneksi internet.

## Kesimpulan

Aplikasi NewsHub telah melalui enam tahap pembuatan
dan sepuluh tahap modifikasi.

Penyempurnaan dilakukan pada desain antarmuka, tema aplikasi,
fitur berbagi berita, Dashboard Admin, interaksi komentar,
validasi password, multiple image slider, serta penambahan
konten pada seluruh kategori berita.

Aplikasi mendukung tiga hak akses pengguna dengan fitur
yang disesuaikan berdasarkan role masing-masing.
Pengembangan dilakukan untuk meningkatkan kenyamanan
pengguna dalam membaca berita dan mengelola konten.

Modifikasi terbaru telah diterapkan pada project lokal
dan akan diunggah ke GitHub setelah proses finalisasi.

## Repository

https://github.com/revaapaolinaa1/UAS-Mobile_Kelompok-1