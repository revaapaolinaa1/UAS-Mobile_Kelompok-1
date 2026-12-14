import 'package:flutter/material.dart';
import 'api.dart';

// Warna utama NewsHub
const ink = Color(0xFF14213D);
const blue = Color(0xFF2563EB);
const paper = Color(0xFFF1F5F9);
const softBlue = Color(0xFFDBEAFE);
const muted = Color(0xFF64748B);

// Tema utama aplikasi
final newsTheme = ThemeData(
  useMaterial3: true,

  colorScheme: ColorScheme.fromSeed(
    seedColor: blue,
    primary: blue,
    surface: Colors.white,
  ),

  scaffoldBackgroundColor: paper,

  // Tampilan AppBar
  appBarTheme: const AppBarTheme(
    backgroundColor: Colors.white,
    foregroundColor: ink,
    elevation: 0,
    scrolledUnderElevation: 0,
    centerTitle: false,
    toolbarHeight: 72,
    titleTextStyle: TextStyle(
      color: ink,
      fontSize: 24,
      fontWeight: FontWeight.w800,
    ),
  ),

  // Tampilan input dan pencarian
  inputDecorationTheme: InputDecorationTheme(
    filled: true,
    fillColor: Colors.white,
    contentPadding: const EdgeInsets.symmetric(
      horizontal: 18,
      vertical: 16,
    ),
    hintStyle: const TextStyle(
      color: muted,
      fontSize: 14,
    ),
    prefixIconColor: blue,

    border: OutlineInputBorder(
      borderRadius: BorderRadius.circular(18),
      borderSide: const BorderSide(
        color: Color(0xFFE2E8F0),
      ),
    ),

    enabledBorder: OutlineInputBorder(
      borderRadius: BorderRadius.circular(18),
      borderSide: const BorderSide(
        color: Color(0xFFE2E8F0),
      ),
    ),

    focusedBorder: OutlineInputBorder(
      borderRadius: BorderRadius.circular(18),
      borderSide: const BorderSide(
        color: blue,
        width: 1.8,
      ),
    ),
  ),

  // Tampilan tombol utama
  filledButtonTheme: FilledButtonThemeData(
    style: FilledButton.styleFrom(
      backgroundColor: blue,
      foregroundColor: Colors.white,
      minimumSize: const Size(0, 50),
      padding: const EdgeInsets.symmetric(
        horizontal: 22,
        vertical: 14,
      ),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(14),
      ),
      textStyle: const TextStyle(
        fontSize: 14,
        fontWeight: FontWeight.w600,
      ),
    ),
  ),

  // Tampilan tombol outline
  outlinedButtonTheme: OutlinedButtonThemeData(
    style: OutlinedButton.styleFrom(
      foregroundColor: blue,
      minimumSize: const Size(0, 48),
      side: const BorderSide(color: blue),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(14),
      ),
    ),
  ),

  // Tampilan kartu
  cardTheme: CardThemeData(
    color: Colors.white,
    elevation: 0,
    margin: const EdgeInsets.symmetric(
      vertical: 7,
    ),
    shape: RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(20),
      side: const BorderSide(
        color: Color(0xFFE2E8F0),
      ),
    ),
  ),

  // Tampilan kategori dan chip
  chipTheme: ChipThemeData(
    backgroundColor: Colors.white,
    selectedColor: softBlue,
    secondarySelectedColor: softBlue,
    labelStyle: const TextStyle(
      color: ink,
      fontWeight: FontWeight.w500,
    ),
    side: const BorderSide(
      color: Color(0xFFE2E8F0),
    ),
    padding: const EdgeInsets.symmetric(
      horizontal: 10,
      vertical: 8,
    ),
    shape: RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(30),
    ),
  ),

  // Tampilan navigasi bawah
  navigationBarTheme: NavigationBarThemeData(
    backgroundColor: Colors.white,
    indicatorColor: softBlue,
    elevation: 0,
    height: 76,

    labelTextStyle: WidgetStateProperty.resolveWith(
      (states) {
        if (states.contains(WidgetState.selected)) {
          return const TextStyle(
            color: blue,
            fontSize: 12,
            fontWeight: FontWeight.bold,
          );
        }

        return const TextStyle(
          color: muted,
          fontSize: 12,
        );
      },
    ),

    iconTheme: WidgetStateProperty.resolveWith(
      (states) {
        return IconThemeData(
          color: states.contains(WidgetState.selected)
              ? blue
              : muted,
          size: 24,
        );
      },
    ),
  ),

  // Tampilan notifikasi
  snackBarTheme: SnackBarThemeData(
    backgroundColor: ink,
    contentTextStyle: const TextStyle(
      color: Colors.white,
    ),
    behavior: SnackBarBehavior.floating,
    shape: RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(14),
    ),
  ),

  dividerTheme: const DividerThemeData(
    color: Color(0xFFE2E8F0),
    thickness: 1,
  ),
);

// Notifikasi aplikasi
void notice(BuildContext c, Object x) {
  ScaffoldMessenger.of(c).showSnackBar(
    SnackBar(
      content: Text(
        '$x'.replaceFirst('Exception: ', ''),
      ),
    ),
  );
}

// Dialog konfirmasi penghapusan
Future<bool> confirm(
  BuildContext c,
  String title,
  String text,
) async {
  return await showDialog<bool>(
        context: c,
        builder: (d) => AlertDialog(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(24),
          ),

          icon: const Icon(
            Icons.warning_amber_rounded,
            color: Colors.orange,
            size: 42,
          ),

          title: Text(title),

          content: Text(
            text,
            textAlign: TextAlign.center,
          ),

          actions: [
            TextButton(
              onPressed: () => Navigator.pop(d, false),
              child: const Text('Batal'),
            ),

            FilledButton(
              style: FilledButton.styleFrom(
                backgroundColor: Colors.red.shade600,
              ),
              onPressed: () => Navigator.pop(d, true),
              child: const Text('Hapus'),
            ),
          ],
        ),
      ) ??
      false;
}

// Komponen gambar berita
class NewsImage extends StatelessWidget {
  final String url;
  final double height;

  const NewsImage(
    this.url, {
    super.key,
    this.height = 180,
  });

  @override
  Widget build(BuildContext context) {
    Widget placeholder() {
      return Container(
        height: height,
        width: double.infinity,

        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [ink, blue],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),

        child: const Center(
          child: Icon(
            Icons.newspaper_rounded,
            color: Colors.white70,
            size: 42,
          ),
        ),
      );
    }

    return ClipRRect(
      borderRadius: BorderRadius.circular(16),

      child: url.isEmpty
          ? placeholder()
          : Image.network(
              url,
              height: height,
              width: double.infinity,
              fit: BoxFit.cover,

              loadingBuilder: (context, child, progress) {
                if (progress == null) return child;

                return Container(
                  height: height,
                  width: double.infinity,
                  color: softBlue,
                  child: const Center(
                    child: CircularProgressIndicator(
                      strokeWidth: 2,
                    ),
                  ),
                );
              },

              errorBuilder: (_, __, ___) => placeholder(),
            ),
    );
  }
}

// Tampilan ketika terjadi error
class LoadError extends StatelessWidget {
  final Object error;
  final VoidCallback retry;

  const LoadError(
    this.error,
    this.retry, {
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(24),

        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              padding: const EdgeInsets.all(24),
              decoration: const BoxDecoration(
                color: softBlue,
                shape: BoxShape.circle,
              ),
              child: const Icon(
                Icons.cloud_off_rounded,
                color: blue,
                size: 48,
              ),
            ),

            const SizedBox(height: 20),

            const Text(
              'Gagal memuat data',
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
                color: ink,
              ),
            ),

            const SizedBox(height: 8),

            Text(
              '$error'.replaceFirst('Exception: ', ''),
              textAlign: TextAlign.center,
              style: const TextStyle(
                color: muted,
                fontSize: 14,
              ),
            ),

            const SizedBox(height: 20),

            FilledButton.icon(
              onPressed: retry,
              icon: const Icon(Icons.refresh),
              label: const Text('Coba Lagi'),
            ),
          ],
        ),
      ),
    );
  }
}

// Komponen kartu berita
class NewsCard extends StatelessWidget {
  final Json article;
  final VoidCallback onTap;
  final bool featured;

  const NewsCard(
    this.article,
    this.onTap, {
    super.key,
    this.featured = false,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      clipBehavior: Clip.antiAlias,

      child: InkWell(
        onTap: onTap,

        child: Padding(
          padding: const EdgeInsets.all(12),

          child: featured
              ? Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Stack(
                      children: [
                        NewsImage(
                          str(article['image_url']),
                          height: 230,
                        ),

                        Positioned(
                          top: 12,
                          left: 12,
                          child: Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 12,
                              vertical: 7,
                            ),
                            decoration: BoxDecoration(
                              color: blue,
                              borderRadius:
                                  BorderRadius.circular(20),
                            ),
                            child: const Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Icon(
                                  Icons.bolt_rounded,
                                  color: Colors.white,
                                  size: 16,
                                ),
                                SizedBox(width: 4),
                                Text(
                                  'BERITA UTAMA',
                                  style: TextStyle(
                                    color: Colors.white,
                                    fontSize: 10,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ],
                    ),

                    const SizedBox(height: 16),

                    info(),
                  ],
                )
              : Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    SizedBox(
                      width: 110,
                      child: NewsImage(
                        str(article['image_url']),
                        height: 125,
                      ),
                    ),

                    const SizedBox(width: 14),

                    Expanded(
                      child: info(),
                    ),
                  ],
                ),
        ),
      ),
    );
  }

  Widget info() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Label kategori berita
        Container(
          padding: const EdgeInsets.symmetric(
            horizontal: 10,
            vertical: 5,
          ),

          decoration: BoxDecoration(
            color: softBlue,
            borderRadius: BorderRadius.circular(8),
          ),

          child: Text(
            str(article['category']).toUpperCase(),
            style: const TextStyle(
              color: blue,
              fontSize: 10,
              fontWeight: FontWeight.w700,
              letterSpacing: 0.6,
            ),
          ),
        ),

        const SizedBox(height: 8),

        // Judul berita
        Text(
          str(article['title']),
          maxLines: 3,
          overflow: TextOverflow.ellipsis,

          style: TextStyle(
            fontSize: featured ? 24 : 16,
            fontWeight: FontWeight.w800,
            color: ink,
            height: 1.3,
          ),
        ),

        const SizedBox(height: 10),

        // Informasi penulis
        Row(
          children: [
            const Icon(
              Icons.person_outline,
              color: muted,
              size: 15,
            ),

            const SizedBox(width: 5),

            Expanded(
              child: Text(
                str(article['author']),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: const TextStyle(
                  fontSize: 11,
                  color: muted,
                ),
              ),
            ),
          ],
        ),

        const SizedBox(height: 5),

        // Tanggal berita
        Row(
          children: [
            const Icon(
              Icons.calendar_today_outlined,
              color: muted,
              size: 13,
            ),

            const SizedBox(width: 5),

            Text(
              str(article['created_at']).split(' ').first,
              style: const TextStyle(
                fontSize: 11,
                color: muted,
              ),
            ),
          ],
        ),

        const SizedBox(height: 12),

        // Jumlah like dan komentar
        Row(
          children: [
            const Icon(
              Icons.thumb_up_alt_outlined,
              color: blue,
              size: 17,
            ),

            const SizedBox(width: 5),

            Text(
              str(article['likes'] ?? 0),
              style: const TextStyle(
                fontSize: 12,
                color: muted,
                fontWeight: FontWeight.w600,
              ),
            ),

            const SizedBox(width: 16),

            const Icon(
              Icons.chat_bubble_outline_rounded,
              color: blue,
              size: 17,
            ),

            const SizedBox(width: 5),

            Text(
              str(article['comment_count'] ?? 0),
              style: const TextStyle(
                fontSize: 12,
                color: muted,
                fontWeight: FontWeight.w600,
              ),
            ),

            const Spacer(),

            const Icon(
              Icons.arrow_forward_rounded,
              color: blue,
              size: 18,
            ),
          ],
        ),
      ],
    );
  }
}