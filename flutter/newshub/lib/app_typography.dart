import 'package:flutter/material.dart';

/// Skala tipografi terstruktur untuk NewsHub.
///
/// Mengikuti palet warna pada `ui.dart`:
/// - Light: teks utama `#14213D`, body `#334155`, sekunder `#64748B`
/// - Dark: teks utama `#F1F5F9`, body `#E2E8F0`, sekunder `#CBD5E1`
abstract final class AppTypography {
  // Warna teks default Light & Dark Mode (selaras dengan ui.dart)
  static const Color _lightText = Color(0xFF14213D);
  static const Color _lightBody = Color(0xFF334155);
  static const Color _lightMuted = Color(0xFF64748B);

  static const Color _darkText = Color(0xFFF1F5F9);
  static const Color _darkBody = Color(0xFFE2E8F0);
  static const Color _darkMuted = Color(0xFFCBD5E1);

  /// Membangun [TextTheme] sesuai mode terang/gelap.
  static TextTheme buildTextTheme({required bool isDark}) {
    final primary = isDark ? _darkText : _lightText;
    final body = isDark ? _darkBody : _lightBody;
    final muted = isDark ? _darkMuted : _lightMuted;

    return TextTheme(
      // Display / Hero banner title (mis. "Wawasan hari ini")
      headlineMedium: TextStyle(
        fontSize: 24,
        fontWeight: FontWeight.w800,
        height: 1.22,
        letterSpacing: -0.5,
        color: primary,
      ),

      // Judul halaman detail artikel
      headlineSmall: TextStyle(
        fontSize: 22,
        fontWeight: FontWeight.w800,
        height: 1.28,
        letterSpacing: -0.3,
        color: primary,
      ),

      // Judul kartu utama (featured) / AppBar default / judul state
      titleLarge: TextStyle(
        fontSize: 18,
        fontWeight: FontWeight.w800,
        height: 1.3,
        letterSpacing: -0.2,
        color: primary,
      ),

      // Section header (mis. "Trending News", "Berita Utama", "Komentar")
      titleMedium: TextStyle(
        fontSize: 16,
        fontWeight: FontWeight.w700,
        height: 1.3,
        letterSpacing: -0.1,
        color: primary,
      ),

      // Judul artikel pada kartu biasa / trending / sub-label section
      titleSmall: TextStyle(
        fontSize: 14.5,
        fontWeight: FontWeight.w700,
        height: 1.35,
        letterSpacing: 0.0,
        color: primary,
      ),

      // Isi paragraf artikel pada halaman detail
      bodyLarge: TextStyle(
        fontSize: 15,
        fontWeight: FontWeight.w400,
        height: 1.7,
        letterSpacing: 0.0,
        color: body,
      ),

      // Subtitle / body standar / input pencarian / state info
      bodyMedium: TextStyle(
        fontSize: 13.5,
        fontWeight: FontWeight.w400,
        height: 1.5,
        letterSpacing: 0.0,
        color: body,
      ),

      // Deskripsi sekunder / komentar ringkas / helper
      bodySmall: TextStyle(
        fontSize: 12.5,
        fontWeight: FontWeight.w400,
        height: 1.45,
        letterSpacing: 0.0,
        color: muted,
      ),

      // Label tombol & chip kategori
      labelLarge: TextStyle(
        fontSize: 13,
        fontWeight: FontWeight.w600,
        height: 1.2,
        letterSpacing: 0.1,
        color: primary,
      ),

      // Label navigasi bawah / statistik / counter / meta singkat
      labelMedium: TextStyle(
        fontSize: 11.5,
        fontWeight: FontWeight.w600,
        height: 1.2,
        letterSpacing: 0.2,
        color: muted,
      ),

      // Caption mikro / badge kategori / eyebrow / tanggal ringkas
      labelSmall: TextStyle(
        fontSize: 10.5,
        fontWeight: FontWeight.w700,
        height: 1.2,
        letterSpacing: 0.4,
        color: muted,
      ),
    );
  }

  /// TextTheme untuk Light Mode.
  static final TextTheme lightTextTheme = buildTextTheme(isDark: false);

  /// TextTheme untuk Dark Mode.
  static final TextTheme darkTextTheme = buildTextTheme(isDark: true);

  /// Mengambil [TextTheme] aktif dari [BuildContext].
  static TextTheme of(BuildContext context) {
    return Theme.of(context).textTheme;
  }

  /// Style khusus wordmark brand "NewsHub." agar tetap berkarakter.
  static TextStyle brandWordmark(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return TextStyle(
      fontSize: 26,
      fontWeight: FontWeight.w900,
      letterSpacing: -0.8,
      height: 1.1,
      color: isDark ? Colors.white : _lightText,
    );
  }
}

