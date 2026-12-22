import 'package:flutter/material.dart';
import 'api.dart';
import 'app_typography.dart';

// Warna utama NewsHub
const ink = Color(0xFF14213D);
const blue = Color(0xFF2563EB);
const paper = Color(0xFFF1F5F9);
const softBlue = Color(0xFFDBEAFE);
const muted = Color(0xFF64748B);

// Warna adaptif Light Mode dan Dark Mode
bool isDarkMode(BuildContext context) {
  return Theme.of(context).brightness == Brightness.dark;
}

Color adaptiveText(BuildContext context) {
  return isDarkMode(context)
      ? const Color(0xFFF1F5F9)
      : ink;
}

Color adaptiveMuted(BuildContext context) {
  return isDarkMode(context)
      ? const Color(0xFFCBD5E1)
      : muted;
}

Color adaptiveBlue(BuildContext context) {
  return isDarkMode(context)
      ? const Color(0xFF93C5FD)
      : blue;
}

Color adaptiveSurface(BuildContext context) {
  return isDarkMode(context)
      ? const Color(0xFF1E293B)
      : Colors.white;
}

Color adaptiveSoftBlue(BuildContext context) {
  return isDarkMode(context)
      ? const Color(0xFF253B59)
      : softBlue;
}

// Tema utama aplikasi
final newsTheme = ThemeData(
  useMaterial3: true,

  colorScheme: ColorScheme.fromSeed(
    seedColor: blue,
    primary: blue,
    surface: Colors.white,
  ),

  scaffoldBackgroundColor: paper,

  textTheme: AppTypography.lightTextTheme,

  appBarTheme: AppBarTheme(
    backgroundColor: Colors.white,
    foregroundColor: ink,
    elevation: 0,
    scrolledUnderElevation: 0,
    centerTitle: false,
    toolbarHeight: 72,
    titleTextStyle: AppTypography.lightTextTheme.titleLarge,
  ),

  inputDecorationTheme: InputDecorationTheme(
    filled: true,
    fillColor: Colors.white,

    contentPadding: const EdgeInsets.symmetric(
      horizontal: 18,
      vertical: 16,
    ),

    hintStyle: AppTypography.lightTextTheme.bodyMedium?.copyWith(
      color: muted,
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

      textStyle: AppTypography.lightTextTheme.labelLarge,
    ),
  ),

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

  chipTheme: ChipThemeData(
    backgroundColor: Colors.white,
    selectedColor: softBlue,
    secondarySelectedColor: softBlue,

    labelStyle: AppTypography.lightTextTheme.labelLarge,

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

  navigationBarTheme: NavigationBarThemeData(
    backgroundColor: Colors.white,
    indicatorColor: softBlue,
    elevation: 0,
    height: 76,

    labelTextStyle: WidgetStateProperty.resolveWith(
      (states) {
        if (states.contains(WidgetState.selected)) {
          return AppTypography.lightTextTheme.labelMedium?.copyWith(
            color: blue,
            fontWeight: FontWeight.w700,
          );
        }

        return AppTypography.lightTextTheme.labelMedium?.copyWith(
          color: muted,
          fontWeight: FontWeight.w500,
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

// Tema Dark Mode
final newsDarkTheme = ThemeData(
  useMaterial3: true,
  brightness: Brightness.dark,

  colorScheme: ColorScheme.fromSeed(
    seedColor: blue,
    brightness: Brightness.dark,
    primary: const Color(0xFF93C5FD),
    surface: const Color(0xFF1E293B),
    onSurface: const Color(0xFFF1F5F9),
  ),

  scaffoldBackgroundColor: const Color(0xFF111827),

  textTheme: AppTypography.darkTextTheme,

  appBarTheme: AppBarTheme(
    backgroundColor: const Color(0xFF1E293B),
    foregroundColor: Colors.white,
    elevation: 0,
    scrolledUnderElevation: 0,
    centerTitle: false,
    toolbarHeight: 72,

    titleTextStyle: AppTypography.darkTextTheme.titleLarge?.copyWith(
      color: Colors.white,
    ),
  ),

  inputDecorationTheme: InputDecorationTheme(
    filled: true,
    fillColor: const Color(0xFF1E293B),

    contentPadding: const EdgeInsets.symmetric(
      horizontal: 18,
      vertical: 16,
    ),

    hintStyle: AppTypography.darkTextTheme.bodyMedium?.copyWith(
      color: const Color(0xFF94A3B8),
    ),

    prefixIconColor: const Color(0xFF93C5FD),

    border: OutlineInputBorder(
      borderRadius: BorderRadius.circular(18),
      borderSide: const BorderSide(
        color: Color(0xFF334155),
      ),
    ),

    enabledBorder: OutlineInputBorder(
      borderRadius: BorderRadius.circular(18),
      borderSide: const BorderSide(
        color: Color(0xFF334155),
      ),
    ),

    focusedBorder: OutlineInputBorder(
      borderRadius: BorderRadius.circular(18),
      borderSide: const BorderSide(
        color: Color(0xFF93C5FD),
        width: 1.8,
      ),
    ),
  ),

  filledButtonTheme: FilledButtonThemeData(
    style: FilledButton.styleFrom(
      backgroundColor: blue,
      foregroundColor: Colors.white,
      minimumSize: const Size(0, 50),

      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(14),
      ),
    ),
  ),

  outlinedButtonTheme: OutlinedButtonThemeData(
    style: OutlinedButton.styleFrom(
      foregroundColor: const Color(0xFF93C5FD),
      minimumSize: const Size(0, 48),

      side: const BorderSide(
        color: Color(0xFF93C5FD),
      ),

      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(14),
      ),
    ),
  ),

  cardTheme: CardThemeData(
    color: const Color(0xFF1E293B),
    elevation: 0,

    margin: const EdgeInsets.symmetric(
      vertical: 7,
    ),

    shape: RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(20),

      side: const BorderSide(
        color: Color(0xFF334155),
      ),
    ),
  ),

  chipTheme: ChipThemeData(
    backgroundColor: const Color(0xFF1E293B),
    selectedColor: const Color(0xFF253B59),
    secondarySelectedColor: const Color(0xFF253B59),

    labelStyle: AppTypography.darkTextTheme.labelLarge,

    side: const BorderSide(
      color: Color(0xFF334155),
    ),

    padding: const EdgeInsets.symmetric(
      horizontal: 10,
      vertical: 8,
    ),

    shape: RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(30),
    ),
  ),

  navigationBarTheme: NavigationBarThemeData(
    backgroundColor: const Color(0xFF1E293B),
    indicatorColor: const Color(0xFF334155),
    elevation: 0,
    height: 76,

    labelTextStyle: WidgetStateProperty.resolveWith(
      (states) {
        if (states.contains(WidgetState.selected)) {
          return AppTypography.darkTextTheme.labelMedium?.copyWith(
            color: const Color(0xFF93C5FD),
            fontWeight: FontWeight.w700,
          );
        }

        return AppTypography.darkTextTheme.labelMedium?.copyWith(
          color: const Color(0xFFCBD5E1),
          fontWeight: FontWeight.w500,
        );
      },
    ),

    iconTheme: WidgetStateProperty.resolveWith(
      (states) {
        return IconThemeData(
          color: states.contains(WidgetState.selected)
              ? const Color(0xFF93C5FD)
              : const Color(0xFFCBD5E1),
          size: 24,
        );
      },
    ),
  ),

  snackBarTheme: SnackBarThemeData(
    backgroundColor: const Color(0xFF334155),

    contentTextStyle: const TextStyle(
      color: Colors.white,
    ),

    behavior: SnackBarBehavior.floating,

    shape: RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(14),
    ),
  ),

  dividerTheme: const DividerThemeData(
    color: Color(0xFF334155),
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
          backgroundColor: adaptiveSurface(d),

          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(24),
          ),

          icon: const Icon(
            Icons.warning_amber_rounded,
            color: Colors.orange,
            size: 42,
          ),

          title: Text(
            title,
            style: TextStyle(
              color: adaptiveText(d),
            ),
          ),

          content: Text(
            text,
            textAlign: TextAlign.center,
            style: TextStyle(
              color: adaptiveMuted(d),
            ),
          ),

          actions: [
            TextButton(
              onPressed: () => Navigator.pop(d, false),
              child: const Text('Batal'),
            ),

            FilledButton(
              style: FilledButton.styleFrom(
                backgroundColor: Colors.red.shade600,
                foregroundColor: Colors.white,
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
                  color: adaptiveSoftBlue(context),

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

              decoration: BoxDecoration(
                color: adaptiveSoftBlue(context),
                shape: BoxShape.circle,
              ),

              child: Icon(
                Icons.cloud_off_rounded,
                color: adaptiveBlue(context),
                size: 48,
              ),
            ),

            const SizedBox(height: 20),

            Text(
              'Gagal memuat data',

              style: AppTypography.of(context).titleLarge?.copyWith(
                color: adaptiveText(context),
              ),
            ),

            const SizedBox(height: 8),

            Text(
              '$error'.replaceFirst('Exception: ', ''),
              textAlign: TextAlign.center,

              style: AppTypography.of(context).bodyMedium?.copyWith(
                color: adaptiveMuted(context),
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
      color: adaptiveSurface(context),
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

                            child: Row(
                              mainAxisSize: MainAxisSize.min,

                              children: [
                                const Icon(
                                  Icons.bolt_rounded,
                                  color: Colors.white,
                                  size: 16,
                                ),

                                const SizedBox(width: 4),

                                Text(
                                  'BERITA UTAMA',

                                  style: AppTypography.of(context)
                                      .labelSmall
                                      ?.copyWith(
                                        color: Colors.white,
                                        letterSpacing: 0.6,
                                      ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ],
                    ),

                    const SizedBox(height: 16),

                    info(context),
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
                      child: info(context),
                    ),
                  ],
                ),
        ),
      ),
    );
  }

  Widget info(BuildContext context) {
    final textColor = adaptiveText(context);
    final mutedColor = adaptiveMuted(context);
    final accentColor = adaptiveBlue(context);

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
            color: adaptiveSoftBlue(context),
            borderRadius: BorderRadius.circular(8),
          ),

          child: Text(
            str(article['category']).toUpperCase(),

            style: AppTypography.of(context).labelSmall?.copyWith(
              color: accentColor,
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

          style: (featured
                  ? AppTypography.of(context).titleLarge
                  : AppTypography.of(context).titleSmall)
              ?.copyWith(
                color: textColor,
              ),
        ),

        const SizedBox(height: 10),

        // Informasi penulis
        Row(
          children: [
            Icon(
              Icons.person_outline,
              color: mutedColor,
              size: 15,
            ),

            const SizedBox(width: 5),

            Expanded(
              child: Text(
                str(article['author']),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,

                style: AppTypography.of(context).labelMedium?.copyWith(
                  color: mutedColor,
                  fontWeight: FontWeight.w400,
                ),
              ),
            ),
          ],
        ),

        const SizedBox(height: 5),

        // Tanggal berita
        Row(
          children: [
            Icon(
              Icons.calendar_today_outlined,
              color: mutedColor,
              size: 13,
            ),

            const SizedBox(width: 5),

            Text(
              str(article['created_at']).split(' ').first,

              style: AppTypography.of(context).labelMedium?.copyWith(
                color: mutedColor,
                fontWeight: FontWeight.w400,
              ),
            ),
          ],
        ),

        const SizedBox(height: 12),

        // Jumlah like dan komentar
        Row(
          children: [
            Icon(
              Icons.thumb_up_alt_outlined,
              color: accentColor,
              size: 17,
            ),

            const SizedBox(width: 5),

            Text(
              str(article['likes'] ?? 0),

              style: AppTypography.of(context).labelMedium?.copyWith(
                color: mutedColor,
              ),
            ),

            const SizedBox(width: 16),

            Icon(
              Icons.chat_bubble_outline_rounded,
              color: accentColor,
              size: 17,
            ),

            const SizedBox(width: 5),

            Text(
              str(article['comment_count'] ?? 0),

              style: AppTypography.of(context).labelMedium?.copyWith(
                color: mutedColor,
              ),
            ),

            const Spacer(),

            Icon(
              Icons.arrow_forward_rounded,
              color: accentColor,
              size: 18,
            ),
          ],
        ),
      ],
    );
  }
}