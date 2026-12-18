# TESTING REPORT - NEWSHUB

## A. Informasi Pengujian

- Nama aplikasi: NewsHub
- Penguji: Syahrul Setiawan
- Kelompok: 1
- Metode: Black Box Testing
- Platform: Flutter Web
- Browser: Google Chrome
- Database: MySQL
- Local Server: Laragon
- Tanggal pengujian: 14 Desember 2026

## Pengujian Modifikasi 7 – Reply dan Like Comment

Metode pengujian: Black Box Testing

| No | Skenario Pengujian | Hasil yang Diharapkan | Status |
|---|---|---|---|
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

### Kesimpulan

Fitur balas komentar dan like komentar dapat berjalan
sesuai dengan hasil yang diharapkan. Perbaikan posisi
scroll membuat interaksi pengguna lebih nyaman tanpa
memuat ulang seluruh halaman berita.

## B. Tujuan Pengujian

Pengujian dilakukan untuk mengetahui apakah fitur
aplikasi NewsHub dapat berjalan sesuai fungsinya
setelah dilakukan enam tahap modifikasi.

## C. Hasil Pengujian

| No | Fitur | Hasil yang Diharapkan | Status |
|----|-------|-----------------------|--------|
| 1 | Menjalankan aplikasi | Aplikasi berhasil dibuka | PASS |
| 2 | Login admin | Berhasil masuk Dashboard Admin | PASS |
| 3 | Login member | Berhasil masuk halaman member | Belum dikonfirmasi |
| 4 | Registrasi | Akun member berhasil dibuat | Belum dikonfirmasi |
| 5 | Beranda | Daftar berita ditampilkan | Belum dikonfirmasi |
| 6 | Eksplorasi | Halaman eksplorasi ditampilkan | Belum dikonfirmasi |
| 7 | Pencarian | Berita sesuai kata kunci | Belum dikonfirmasi |
| 8 | Detail berita | Informasi berita ditampilkan | Belum dikonfirmasi |
| 9 | Dark Mode | Tema berubah menjadi gelap | Belum dikonfirmasi |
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
| 24 | Tambah berita | Berita berhasil ditambahkan | Belum dikonfirmasi |
| 25 | Edit berita | Berita berhasil diperbarui | Belum dikonfirmasi |
| 26 | Hapus berita | Berita berhasil dihapus | Belum dikonfirmasi |
| 27 | Pengelolaan kategori | Kategori berhasil dikelola | Belum dikonfirmasi |
| 28 | Moderasi komentar | Komentar berhasil dikelola | Belum dikonfirmasi |
| 29 | Bookmark | Berita berhasil disimpan | Belum dikonfirmasi |
| 30 | Refresh Dashboard | Statistik berhasil diperbarui | Belum dikonfirmasi |

## D. Kendala Pengujian

Fitur Trending News belum berhasil menampilkan data
karena endpoint trending pada backend lokal belum
dapat diakses.

## E. Kesimpulan

Aplikasi NewsHub berhasil dijalankan setelah dilakukan
enam tahap modifikasi. Tampilan Dashboard Admin,
statistik portal, grafik statistik, dan berita terbaru
berhasil ditampilkan.

Fitur Trending News masih memerlukan perbaikan.
Pengujian fitur lainnya perlu dilengkapi untuk
memastikan seluruh fungsi berjalan dengan baik.