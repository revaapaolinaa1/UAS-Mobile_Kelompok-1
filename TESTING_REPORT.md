# TESTING REPORT - NEWSHUB

## A. Informasi Pengujian

- Nama aplikasi: NewsHub
- Penguji: Syahrul Setiawan
- Kelompok: 1
- Metode: Black Box Testing
- Platform: Flutter Web dan Flutter Windows
- Browser: Google Chrome
- Database: MySQL
- Local Server: Laragon
- Tanggal pengujian awal: 14 Desember 2026
- Pengujian lanjutan: Desember 2026

## B. Tujuan Pengujian

Pengujian dilakukan untuk mengetahui apakah fitur
aplikasi NewsHub dapat berjalan sesuai fungsinya
setelah melalui enam tahap pembuatan dan sepuluh
tahap modifikasi.

Pengujian mencakup fungsi aplikasi, tampilan antarmuka,
autentikasi, interaksi pengguna, pengelolaan berita,
serta penyimpanan data pada database MySQL.

## C. Keterangan Status Pengujian

- PASS: Fitur berhasil berjalan sesuai hasil yang diharapkan.
- FAIL: Fitur belum berjalan sesuai hasil yang diharapkan.
- Belum dikonfirmasi: Hasil pengujian belum dipastikan.

## D. Hasil Pengujian Aplikasi

| No | Fitur | Hasil yang Diharapkan | Status |
|----|-------|-----------------------|--------|
| 1 | Menjalankan aplikasi | Aplikasi berhasil dibuka | PASS |
| 2 | Login admin | Berhasil masuk Dashboard Admin | PASS |
| 3 | Login member | Berhasil masuk halaman member | PASS |
| 4 | Registrasi | Akun member berhasil dibuat | Belum dikonfirmasi |
| 5 | Beranda | Daftar berita ditampilkan | PASS |
| 6 | Eksplorasi | Halaman eksplorasi ditampilkan | PASS |
| 7 | Pencarian | Berita sesuai kata kunci | Belum dikonfirmasi |
| 8 | Detail berita | Informasi berita ditampilkan | PASS |
| 9 | Dark Mode | Tema berubah menjadi gelap | PASS |
| 10 | Light Mode | Tema terang ditampilkan | PASS |
| 11 | Trending News | Berita terpopuler ditampilkan | FAIL |
| 12 | Share Berita | Informasi berita dapat dibagikan | Belum dikonfirmasi |
| 13 | Salin Informasi | Informasi berita tersalin | Belum dikonfirmasi |
| 14 | Dashboard Admin | Dashboard berhasil ditampilkan | PASS |
| 15 | Statistik berita | Jumlah berita ditampilkan | PASS |
| 16 | Statistik kategori | Jumlah kategori ditampilkan | PASS |
| 17 | Statistik member | Jumlah member ditampilkan | PASS |
| 18 | Statistik komentar | Jumlah komentar ditampilkan | PASS |
| 19 | Statistik reaksi | Jumlah reaksi ditampilkan | PASS |
| 20 | Grafik statistik | Grafik berhasil ditampilkan | PASS |
| 21 | Interaksi pengguna | Total interaksi ditampilkan | PASS |
| 22 | Berita terbaru | Daftar berita terbaru ditampilkan | PASS |
| 23 | Akses cepat | Halaman tujuan berhasil dibuka | Belum dikonfirmasi |
| 24 | Tambah berita | Berita berhasil ditambahkan | PASS |
| 25 | Edit berita | Berita berhasil diperbarui | PASS |
| 26 | Hapus berita | Berita berhasil dihapus | Belum dikonfirmasi |
| 27 | Pengelolaan kategori | Kategori berhasil dikelola | Belum dikonfirmasi |
| 28 | Moderasi komentar | Komentar berhasil dikelola | Belum dikonfirmasi |
| 29 | Bookmark | Berita berhasil disimpan | Belum dikonfirmasi |
| 30 | Refresh Dashboard | Statistik berhasil diperbarui | Belum dikonfirmasi |

## E. Pengujian Modifikasi 7 - Reply dan Like Comment

Metode pengujian: Black Box Testing.

| No | Skenario Pengujian | Hasil yang Diharapkan | Status |
|----|--------------------|-----------------------|--------|
| 1 | Mengirim komentar | Komentar berhasil ditampilkan | PASS |
| 2 | Membalas komentar | Balasan berhasil dikirim | PASS |
| 3 | Mention pengguna | Nama pengguna yang dibalas ditampilkan | PASS |
| 4 | Melihat balasan | Daftar balasan ditampilkan | PASS |
| 5 | Menyembunyikan balasan | Daftar balasan disembunyikan | PASS |
| 6 | Like komentar | Love berubah menjadi merah | PASS |
| 7 | Unlike komentar | Love kembali ke kondisi awal | PASS |
| 8 | Jumlah like | Jumlah like bertambah dan berkurang | PASS |
| 9 | Posisi scroll | Halaman tidak kembali ke atas saat like | PASS |
| 10 | Menghapus komentar | Komentar berhasil dihapus | PASS |
| 11 | Penyimpanan database | Like dan balasan tetap tersimpan | PASS |
| 12 | Light Mode | Tampilan komentar berjalan dengan baik | PASS |
| 13 | Dark Mode | Tampilan komentar berjalan dengan baik | PASS |

### Kesimpulan Modifikasi 7

Fitur balas komentar dan like komentar dapat berjalan
sesuai dengan hasil yang diharapkan. Perbaikan posisi
scroll membuat interaksi pengguna lebih nyaman tanpa
memuat ulang seluruh halaman berita.

## F. Pengujian Modifikasi 8 - Validasi dan Konfirmasi Password

Metode pengujian: Black Box Testing.

| No | Skenario Pengujian | Hasil yang Diharapkan | Status |
|----|--------------------|-----------------------|--------|
| 1 | Membuka halaman login | Kolom password dan konfirmasi password ditampilkan | Belum dikonfirmasi |
| 2 | Membuka halaman register | Kolom password dan konfirmasi password ditampilkan | Belum dikonfirmasi |
| 3 | Password kosong | Sistem menampilkan pesan validasi | Belum dikonfirmasi |
| 4 | Password kurang dari 8 karakter | Sistem menolak password | Belum dikonfirmasi |
| 5 | Konfirmasi password kosong | Sistem menampilkan pesan validasi | Belum dikonfirmasi |
| 6 | Password dan konfirmasi berbeda | Sistem menolak pengiriman form | Belum dikonfirmasi |
| 7 | Password dan konfirmasi sama | Form dapat diproses jika data lainnya valid | Belum dikonfirmasi |
| 8 | Menampilkan password | Karakter password dapat terlihat | Belum dikonfirmasi |
| 9 | Menyembunyikan password | Karakter password kembali disembunyikan | Belum dikonfirmasi |
| 10 | Indikator kesesuaian password | Informasi kesesuaian ditampilkan | Belum dikonfirmasi |
| 11 | Light Mode | Form ditampilkan dengan baik | Belum dikonfirmasi |
| 12 | Dark Mode | Form ditampilkan dengan baik | Belum dikonfirmasi |

### Kesimpulan Modifikasi 8

Fitur konfirmasi password telah ditambahkan pada halaman
login dan register untuk mengurangi kesalahan pengisian
password. Pengujian seluruh skenario masih perlu
dikonfirmasi.

## G. Pengujian Modifikasi 9 - Multiple Image Slider

Metode pengujian: Black Box Testing.

| No | Skenario Pengujian | Hasil yang Diharapkan | Status |
|----|--------------------|-----------------------|--------|
| 1 | Membuka detail berita | Informasi dan foto berita ditampilkan | PASS |
| 2 | Menampilkan beberapa foto | Beberapa foto tersedia dalam slider | PASS |
| 3 | Menggeser foto ke kanan | Slider berpindah ke foto berikutnya | Belum dikonfirmasi |
| 4 | Menggeser foto ke kiri | Slider kembali ke foto sebelumnya | Belum dikonfirmasi |
| 5 | Tombol navigasi kanan | Foto berikutnya ditampilkan | Belum dikonfirmasi |
| 6 | Tombol navigasi kiri | Foto sebelumnya ditampilkan | Belum dikonfirmasi |
| 7 | Indikator titik | Indikator jumlah foto ditampilkan | PASS |
| 8 | Nomor foto | Nomor dan jumlah foto ditampilkan | PASS |
| 9 | Menampilkan satu foto | Foto ditampilkan tanpa navigasi slider | Belum dikonfirmasi |
| 10 | Menambah kolom foto | Kolom URL foto tambahan ditampilkan | PASS |
| 11 | Menambahkan beberapa foto | Foto berhasil ditambahkan pada berita | PASS |
| 12 | Menghapus foto tambahan | Foto tambahan berhasil dihapus | Belum dikonfirmasi |
| 13 | Preview foto | Foto tambahan dapat ditampilkan | Belum dikonfirmasi |
| 14 | Menyimpan berita baru | Berita dengan beberapa foto berhasil disimpan | PASS |
| 15 | Mengedit foto berita | Foto tambahan berhasil diperbarui | PASS |
| 16 | URL foto tidak valid | Sistem menampilkan pesan validasi | Belum dikonfirmasi |
| 17 | Penyimpanan database | Foto tetap tersedia setelah aplikasi dibuka ulang | Belum dikonfirmasi |
| 18 | Tabel article_images | Tabel berhasil dibuat pada database | PASS |
| 19 | Menghapus petunjuk geser | Tulisan petunjuk tidak lagi ditampilkan | PASS |
| 20 | Light Mode | Slider foto ditampilkan dengan baik | PASS |
| 21 | Dark Mode | Slider foto ditampilkan dengan baik | Belum dikonfirmasi |
| 22 | Akses Guest | Guest dapat menggunakan slider foto | Belum dikonfirmasi |
| 23 | Akses Member | Member dapat menggunakan slider foto | Belum dikonfirmasi |

### Kesimpulan Modifikasi 9

Fitur multiple image slider berhasil ditampilkan pada
halaman detail berita. Admin dapat menambahkan beberapa
foto dalam satu berita melalui form pengelolaan berita.

Pengujian navigasi slider, penghapusan foto, validasi URL,
dan penyimpanan setelah aplikasi dibuka ulang masih
perlu dilengkapi.

## H. Pengujian Modifikasi 10 - Penambahan Konten Berita

Metode pengujian: Black Box Testing.

| No | Skenario Pengujian | Hasil yang Diharapkan | Status |
|----|--------------------|-----------------------|--------|
| 1 | Menambahkan berita Olahraga | Berita berhasil ditambahkan | PASS |
| 2 | Menambahkan berita Gaya Hidup | Berita berhasil ditambahkan | PASS |
| 3 | Membuka kategori Teknologi | Berita tersedia | PASS |
| 4 | Membuka kategori Pendidikan | Berita tersedia | PASS |
| 5 | Membuka kategori Kesehatan | Berita tersedia | PASS |
| 6 | Membuka kategori Olahraga | Berita tersedia | PASS |
| 7 | Membuka kategori Gaya Hidup | Berita tersedia | PASS |
| 8 | Slide foto Teknologi | Beberapa foto berita ditampilkan | PASS |
| 9 | Slide foto Pendidikan | Beberapa foto berita ditampilkan | PASS |
| 10 | Slide foto Kesehatan | Beberapa foto berita ditampilkan | PASS |
| 11 | Slide foto Olahraga | Beberapa foto berita ditampilkan | PASS |
| 12 | Slide foto Gaya Hidup | Beberapa foto berita ditampilkan | PASS |
| 13 | Memperbarui schema.sql | Data awal berita dan foto ditambahkan | PASS |
| 14 | Instalasi database baru | Lima berita dan 15 foto tersedia | Belum dikonfirmasi |

### Daftar Berita dan Foto

| No | Kategori | Judul Berita | Jumlah Foto |
|----|----------|--------------|-------------|
| 1 | Teknologi | AI dan masa depan pembelajaran | 3 |
| 2 | Pendidikan | Ruang belajar dan budaya membaca | 3 |
| 3 | Kesehatan | Aktif bergerak di tengah kesibukan kuliah | 3 |
| 4 | Olahraga | Manfaat Olahraga Rutin bagi Kesehatan Mahasiswa | 3 |
| 5 | Gaya Hidup | Tips Mengatur Keuangan Bulanan bagi Mahasiswa Kos | 3 |

Jumlah foto pada tabel tersebut merupakan target data
awal yang disediakan dalam schema.sql terbaru.

### Kesimpulan Modifikasi 10

Seluruh kategori telah memiliki konten berita dan
mendukung tampilan beberapa foto. Penambahan konten
membuat halaman kategori lebih lengkap dan informatif.

## I. Pengujian Perbaikan Bug

### 1. Perbaikan CORS

| No | Skenario Pengujian | Hasil yang Diharapkan | Status |
|----|--------------------|-----------------------|--------|
| 1 | Mengakses API melalui localhost | API dapat diakses | PASS |
| 2 | Menjalankan Flutter Web | Aplikasi dapat terhubung ke backend | PASS |
| 3 | Menggunakan port localhost berbeda | API tetap dapat diakses | Belum dikonfirmasi |

### 2. Perbaikan Autentikasi

| No | Skenario Pengujian | Hasil yang Diharapkan | Status |
|----|--------------------|-----------------------|--------|
| 1 | Menjalankan aplikasi | Aplikasi berhasil dibuka | PASS |
| 2 | Login admin | Dashboard Admin berhasil ditampilkan | PASS |
| 3 | Login member | Halaman member berhasil ditampilkan | PASS |

### 3. Perbaikan Tampilan Kategori Admin

| No | Skenario Pengujian | Hasil yang Diharapkan | Status |
|----|--------------------|-----------------------|--------|
| 1 | Membuka halaman kategori admin | Halaman kategori ditampilkan | PASS |
| 2 | Menampilkan nama kategori | Nama kategori tidak kosong | PASS |
| 3 | Menampilkan kategori Teknologi | Nama kategori ditampilkan | PASS |
| 4 | Menampilkan kategori Pendidikan | Nama kategori ditampilkan | PASS |
| 5 | Menampilkan kategori Kesehatan | Nama kategori ditampilkan | PASS |
| 6 | Menampilkan kategori Olahraga | Nama kategori ditampilkan | PASS |
| 7 | Menampilkan kategori Gaya Hidup | Nama kategori ditampilkan | PASS |
| 8 | Mengedit kategori | Perubahan kategori berhasil disimpan | Belum dikonfirmasi |
| 9 | Menghapus kategori | Kategori berhasil dihapus sesuai aturan relasi | Belum dikonfirmasi |
| 10 | Tampilan Light Mode | Nama kategori terlihat dengan baik | PASS |
| 11 | Tampilan Dark Mode | Nama kategori terlihat dengan baik | Belum dikonfirmasi |

### Kesimpulan Perbaikan Bug

Perbaikan tampilan kategori admin berhasil dilakukan.
Seluruh nama kategori kembali ditampilkan pada halaman
pengelolaan kategori.

## J. Pengujian Struktur Database

| No | Tabel | Fungsi | Status |
|----|-------|--------|--------|
| 1 | users | Menyimpan data pengguna | PASS |
| 2 | sessions | Menyimpan sesi autentikasi | PASS |
| 3 | categories | Menyimpan kategori berita | PASS |
| 4 | articles | Menyimpan data berita | PASS |
| 5 | comments | Menyimpan komentar dan balasan | PASS |
| 6 | reactions | Menyimpan reaksi berita | PASS |
| 7 | bookmarks | Menyimpan berita tersimpan | PASS |
| 8 | comment_likes | Menyimpan like komentar | PASS |
| 9 | article_images | Menyimpan foto tambahan berita | PASS |

Status PASS pada bagian ini menunjukkan bahwa tabel
tersedia dalam database. Pengujian fungsi setiap tabel
dicatat pada bagian pengujian fitur terkait.

## K. Kendala Pengujian

1. Trending News belum berhasil menampilkan data
   karena endpoint trending pada backend lokal
   sebelumnya belum dapat diakses.

2. Pengujian fitur Share Berita dan Salin Informasi
   masih perlu dikonfirmasi.

3. Pengujian validasi konfirmasi password masih
   perlu dilengkapi.

4. Pengujian navigasi slider pada seluruh perangkat
   masih perlu dikonfirmasi.

5. Foto berita menggunakan URL eksternal sehingga
   membutuhkan koneksi internet.

6. File schema.sql terbaru masih perlu diuji pada
   instalasi database baru.

## L. Kesimpulan

Aplikasi NewsHub berhasil dijalankan setelah melalui
enam tahap pembuatan dan sepuluh tahap modifikasi.

Pengujian menunjukkan bahwa tampilan Dashboard Admin,
statistik portal, interaksi komentar, penambahan berita,
dan multiple image slider berhasil ditampilkan.

Seluruh kategori berita telah memiliki konten dan
mendukung tampilan beberapa foto. Perbaikan tampilan
kategori admin juga berhasil dilakukan sehingga
nama kategori dapat terlihat kembali.

Fitur Trending News masih memerlukan perbaikan.
Beberapa skenario pengujian lainnya perlu dilengkapi
untuk memastikan seluruh fungsi berjalan sesuai
dengan hasil yang diharapkan.