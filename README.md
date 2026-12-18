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
- Berhasil membuat 7 tabel database:
  - users
  - sessions
  - categories
  - articles
  - comments
  - reactions
  - bookmarks
- Pengujian SHOW TABLES berhasil.
- Tabel users berisi 2 data pengguna.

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

Seluruh modifikasi dilakukan pada branch:

feature/modiifkasi-newshub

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

### Modifikasi 7 – Reply dan Like Comment

Menambahkan fitur interaksi komentar untuk meningkatkan
kenyamanan pengguna dalam berdiskusi pada berita.

Fitur yang ditambahkan:
- Membalas komentar seperti Instagram.
- Menampilkan mention nama pengguna yang dibalas.
- Menampilkan dan menyembunyikan balasan komentar.
- Memberikan like dan unlike pada komentar.
- Menampilkan ikon love merah dengan animasi.
- Menampilkan jumlah like pada setiap komentar.
- Mempertahankan posisi scroll saat melakukan interaksi.
- Menyimpan balasan dan like komentar ke database MySQL.
- Mendukung tampilan Light Mode dan Dark Mode.

File yang dimodifikasi:
- backend/schema.sql
- backend/newshub_api/interaction.php
- flutter/newshub/lib/api.dart
- flutter/newshub/lib/member.dart

Perubahan database:
- Penambahan kolom parent_id pada tabel comments.
- Penambahan tabel comment_likes.


Commit: dfca1d2

---

## Hak Akses Pengguna

### Guest

- Melihat daftar berita.
- Membaca detail berita.
- Mencari berita.
- Melihat kategori berita.
- Melakukan login dan registrasi.

### Member

- Mengakses fitur portal berita.
- Memberikan like dan dislike.
- Memberikan komentar.
- Menyimpan berita.
- Melihat berita tersimpan.
- Mengakses profil.
- Membagikan berita.

### Admin

- Mengakses Dashboard Admin.
- Melihat statistik portal.
- Melihat grafik statistik.
- Menambah, mengedit, dan menghapus berita.
- Mengelola kategori berita.
- Mengelola member.
- Melakukan moderasi komentar.

---

## Struktur Database

| Tabel | Keterangan |
|-------|------------|
| users | Menyimpan data pengguna |
| sessions | Menyimpan sesi autentikasi |
| categories | Menyimpan kategori berita |
| articles | Menyimpan data berita |
| comments | Menyimpan komentar |
| reactions | Menyimpan like dan dislike |
| bookmarks | Menyimpan berita tersimpan |

## Cara Menjalankan Aplikasi

1. Jalankan Laragon.
2. Aktifkan Apache dan MySQL.
3. Buka phpMyAdmin.
4. Buat database newshub_rbac jika belum tersedia.
5. Impor file schema.sql untuk instalasi baru.
6. Pastikan konfigurasi backend sesuai dengan database.
7. Buka folder flutter/newshub.
8. Jalankan perintah berikut:

    flutter pub get

9. Jalankan aplikasi menggunakan Chrome:

    flutter run -d chrome --web-port=50317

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

Pengujian PASS di atas berdasarkan hasil tampilan aplikasi.
Pengujian fungsi lainnya dicatat pada laporan pengujian.

## Kesimpulan

Aplikasi NewsHub telah melalui enam tahap pembuatan
dan enam tahap modifikasi. Penyempurnaan dilakukan
pada antarmuka, tema aplikasi, fitur berbagi berita,
serta Dashboard Admin.

Seluruh kode modifikasi telah diunggah ke GitHub.
Fitur Trending News masih memerlukan perbaikan
pada endpoint backend lokal.

## Repository

https://github.com/revaapaolinaa1/UAS-Mobile_Kelompok-1

