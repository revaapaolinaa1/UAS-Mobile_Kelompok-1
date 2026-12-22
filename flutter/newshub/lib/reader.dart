import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:share_plus/share_plus.dart';

import 'api.dart';
import 'app_typography.dart';
import 'author_profile_page.dart';
import 'ui.dart';

typedef OpenArticle = Future<void> Function(BuildContext context, int id);

class ReaderPage extends StatefulWidget {
  final OpenArticle openArticle;
  final bool explore, saved;

  const ReaderPage({
    super.key,
    required this.openArticle,
    this.explore = false,
    this.saved = false,
  });

  @override
  State<ReaderPage> createState() => _ReaderPageState();
}

class _ReaderPageState extends State<ReaderPage> {
  late Future<List<List<Json>>> future;

  String search = '';
  String category = 'Semua';

  final TextEditingController searchController = TextEditingController();

  @override
  void initState() {
    super.initState();
    reload();
  }

  @override
  void dispose() {
    searchController.dispose();
    super.dispose();
  }

  void reload() {
    future = Future.wait([
      api.list(widget.saved ? 'bookmarks' : 'articles'),
      api.list('categories'),
      if (!widget.explore && !widget.saved)
        loadTrending()
      else
        Future.value(<Json>[]),
    ]);
  }

  // Mengambil berita populer
  Future<List<Json>> loadTrending() async {
    try {
      return await api.list('trending');
    } catch (_) {
      return <Json>[];
    }
  }

  Future<void> refresh() async {
    setState(reload);

    try {
      await future;
    } catch (_) {}
  }

  Future<void> open(Json a) async {
    await widget.openArticle(context, number(a['id']));

    if (mounted) {
      await refresh();
    }
  }

  // Banner utama
  Widget header(int total) {
    final title = widget.saved
        ? 'Koleksi Anda'
        : widget.explore
        ? 'Eksplorasi berita'
        : 'Wawasan hari ini';

    final subtitle = widget.saved
        ? 'Baca kembali berita pilihan Anda.'
        : widget.explore
        ? 'Jelajahi berbagai kategori berita menarik.'
        : 'Temukan informasi dan inspirasi terbaru.';

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [Color(0xFF14213D), Color(0xFF2563EB)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(24),
        boxShadow: [
          BoxShadow(
            color: blue.withOpacity(0.18),
            blurRadius: 20,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.all(9),
                decoration: BoxDecoration(
                  color: Colors.white.withOpacity(0.15),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Icon(
                  widget.saved
                      ? Icons.bookmark_rounded
                      : widget.explore
                      ? Icons.explore_rounded
                      : Icons.newspaper_rounded,
                  color: Colors.white,
                  size: 22,
                ),
              ),
              const SizedBox(width: 10),
              Text(
                'NEWSHUB DAILY',
                style: AppTypography.of(context).labelSmall?.copyWith(
                  color: const Color(0xFFBFDBFE),
                  letterSpacing: 1.6,
                ),
              ),
            ],
          ),
          const SizedBox(height: 18),
          Text(
            title,
            style: AppTypography.of(context).headlineMedium?.copyWith(
              color: Colors.white,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            subtitle,
            style: AppTypography.of(context).bodyMedium?.copyWith(
              color: const Color(0xFFDBEAFE),
            ),
          ),
          const SizedBox(height: 18),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 9),
            decoration: BoxDecoration(
              color: Colors.white.withOpacity(0.15),
              borderRadius: BorderRadius.circular(30),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Icon(
                  Icons.article_outlined,
                  color: Colors.white,
                  size: 17,
                ),
                const SizedBox(width: 8),
                Text(
                  '$total berita tersedia',
                  style: AppTypography.of(context).labelMedium?.copyWith(
                    color: Colors.white,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // Kolom pencarian
  Widget searchBox() {
    final dark = isDarkMode(context);

    final borderColor = dark
        ? const Color(0xFF334155)
        : const Color(0xFFE2E8F0);

    return TextField(
      controller: searchController,
      style: AppTypography.of(context).bodyMedium?.copyWith(
        color: adaptiveText(context),
      ),
      cursorColor: adaptiveBlue(context),
      onChanged: (v) {
        setState(() => search = v);
      },
      decoration: InputDecoration(
        hintText: 'Cari berita menarik...',
        hintStyle: AppTypography.of(context).bodyMedium?.copyWith(
          color: adaptiveMuted(context),
        ),
        prefixIcon: Icon(
          Icons.search_rounded,
          color: adaptiveBlue(context),
        ),
        suffixIcon: search.isNotEmpty
            ? IconButton(
                icon: Icon(Icons.close_rounded, color: adaptiveMuted(context)),
                onPressed: () {
                  searchController.clear();
                  setState(() => search = '');
                },
              )
            : null,
        filled: true,
        fillColor: adaptiveSurface(context),
        contentPadding: const EdgeInsets.symmetric(
          horizontal: 20,
          vertical: 18,
        ),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(30),
          borderSide: BorderSide.none,
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(30),
          borderSide: BorderSide(color: borderColor),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(30),
          borderSide: BorderSide(color: adaptiveBlue(context), width: 1.5),
        ),
      ),
    );
  }

  // Ikon kategori
  IconData categoryIcon(String name) {
    switch (name.toLowerCase()) {
      case 'semua':
        return Icons.apps_rounded;

      case 'gaya hidup':
        return Icons.favorite_border_rounded;

      case 'kesehatan':
        return Icons.health_and_safety_outlined;

      case 'olahraga':
        return Icons.sports_soccer_rounded;

      case 'pendidikan':
        return Icons.school_outlined;

      case 'teknologi':
        return Icons.devices_rounded;

      default:
        return Icons.category_outlined;
    }
  }

  // Filter kategori
  Widget categoryList(List<String> names, String chosen) {
    return SizedBox(
      height: 48,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        itemCount: names.length,
        separatorBuilder: (_, __) => const SizedBox(width: 8),
        itemBuilder: (context, index) {
          final name = names[index];
          final selected = chosen == name;

          final borderColor = isDarkMode(context)
              ? const Color(0xFF334155)
              : const Color(0xFFE2E8F0);

          return ChoiceChip(
            avatar: Icon(
              categoryIcon(name),
              size: 17,
              color: selected ? Colors.white : adaptiveBlue(context),
            ),
            label: Text(name),
            selected: selected,
            showCheckmark: false,
            selectedColor: blue,
            backgroundColor: adaptiveSurface(context),
            labelStyle: AppTypography.of(context).labelLarge?.copyWith(
              color: selected
                  ? Colors.white
                  : adaptiveText(context),
            ),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(30),
            ),
            side: BorderSide(color: selected ? blue : borderColor),
            onSelected: (_) {
              setState(() => category = name);
            },
          );
        },
      ),
    );
  }

  // Judul bagian berita
  Widget sectionTitle(String title, IconData icon, {String? trailing}) {
    return Row(
      children: [
        Container(
          padding: const EdgeInsets.all(9),
          decoration: BoxDecoration(
            color: adaptiveSoftBlue(context),
            borderRadius: BorderRadius.circular(12),
          ),
          child: Icon(icon, color: adaptiveBlue(context), size: 20),
        ),
        const SizedBox(width: 10),
        Expanded(
          child: Text(
            title,
            style: AppTypography.of(context).titleMedium?.copyWith(
              color: adaptiveText(context),
            ),
          ),
        ),
        if (trailing != null)
          Text(
            trailing,
            style: AppTypography.of(context).labelMedium?.copyWith(
              color: adaptiveMuted(context),
              fontWeight: FontWeight.w500,
            ),
          ),
      ],
    );
  }

  // ==========================================
  // MODIFIKASI 4 - TRENDING NEWS
  // ==========================================

  Widget trendingStat(IconData icon, int total) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(icon, size: 15, color: adaptiveMuted(context)),
        const SizedBox(width: 5),
        Text(
          '$total',
          style: AppTypography.of(context).labelMedium?.copyWith(
            color: adaptiveMuted(context),
          ),
        ),
      ],
    );
  }

  // Kartu berita populer
  Widget trendingCard(Json a, int index) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      decoration: BoxDecoration(
        color: adaptiveSurface(context),
        borderRadius: BorderRadius.circular(18),
        border: Border.all(
          color: isDarkMode(context)
              ? const Color(0xFF334155)
              : const Color(0xFFE2E8F0),
        ),
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          borderRadius: BorderRadius.circular(18),
          onTap: () => open(a),
          child: Padding(
            padding: const EdgeInsets.all(14),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Container(
                  width: 38,
                  height: 44,
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                    color: adaptiveSoftBlue(context),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Text(
                    '${index + 1}'.padLeft(2, '0'),
                    style: AppTypography.of(context).titleMedium?.copyWith(
                      color: adaptiveBlue(context),
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                ),

                const SizedBox(width: 12),

                SizedBox(
                  width: 82,
                  height: 82,
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(12),
                    child: NewsImage(str(a['image_url']), height: 82),
                  ),
                ),

                const SizedBox(width: 12),

                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        str(a['category']).toUpperCase(),
                        style: AppTypography.of(context).labelSmall?.copyWith(
                          color: adaptiveBlue(context),
                          letterSpacing: 0.6,
                        ),
                      ),

                      const SizedBox(height: 6),

                      Text(
                        str(a['title']),
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        style: AppTypography.of(context).titleSmall?.copyWith(
                          color: adaptiveText(context),
                          fontSize: 14,
                        ),
                      ),

                      const SizedBox(height: 10),

                      Wrap(
                        spacing: 12,
                        runSpacing: 6,
                        children: [
                          trendingStat(
                            Icons.thumb_up_alt_outlined,
                            number(a['likes']),
                          ),
                          trendingStat(
                            Icons.chat_bubble_outline,
                            number(a['comment_count']),
                          ),
                          trendingStat(
                            Icons.bookmark_border_rounded,
                            number(a['bookmark_count']),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),

                const SizedBox(width: 6),

                Icon(
                  Icons.chevron_right_rounded,
                  color: adaptiveMuted(context),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  // Bagian Trending News
  Widget trendingSection(List<Json> articles) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Container(
              padding: const EdgeInsets.all(10),
              decoration: BoxDecoration(
                color: Colors.orange.withOpacity(0.15),
                borderRadius: BorderRadius.circular(12),
              ),
              child: const Icon(
                Icons.local_fire_department_rounded,
                color: Colors.deepOrange,
                size: 24,
              ),
            ),

            const SizedBox(width: 10),

            Expanded(
              child: Text(
                'Trending News',
                style: AppTypography.of(context).titleMedium?.copyWith(
                  color: adaptiveText(context),
                ),
              ),
            ),

            Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
              decoration: BoxDecoration(
                color: adaptiveSoftBlue(context),
                borderRadius: BorderRadius.circular(20),
              ),
              child: Text(
                'Top ${articles.length}',
                style: AppTypography.of(context).labelMedium?.copyWith(
                  color: adaptiveBlue(context),
                ),
              ),
            ),
          ],
        ),

        const SizedBox(height: 10),

        Text(
          'Berita terpopuler berdasarkan interaksi pembaca.',
          style: AppTypography.of(context).bodySmall?.copyWith(
            color: adaptiveMuted(context),
          ),
        ),

        const SizedBox(height: 16),

        ...List.generate(
          articles.length,
          (index) => trendingCard(articles[index], index),
        ),
      ],
    );
  }

  // Tampilan ketika berita kosong
  Widget emptyState() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(vertical: 40, horizontal: 20),
      decoration: BoxDecoration(
        color: adaptiveSurface(context),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Column(
        children: [
          Container(
            padding: const EdgeInsets.all(22),
            decoration: BoxDecoration(
              color: adaptiveSoftBlue(context),
              shape: BoxShape.circle,
            ),
            child: Icon(
              widget.saved
                  ? Icons.bookmark_border_rounded
                  : Icons.search_off_rounded,
              color: adaptiveBlue(context),
              size: 48,
            ),
          ),

          const SizedBox(height: 18),

          Text(
            widget.saved && search.isEmpty && category == 'Semua'
                ? 'Belum ada koleksi'
                : 'Berita tidak ditemukan',
            style: AppTypography.of(context).titleMedium?.copyWith(
              color: adaptiveText(context),
            ),
          ),

          const SizedBox(height: 8),

          Text(
            widget.saved && search.isEmpty && category == 'Semua'
                ? 'Berita yang disimpan akan muncul di sini.'
                : 'Coba gunakan kata kunci atau kategori lain.',
            textAlign: TextAlign.center,
            style: AppTypography.of(context).bodyMedium?.copyWith(
              color: adaptiveMuted(context),
            ),
          ),

          if (search.isNotEmpty || category != 'Semua') ...[
            const SizedBox(height: 18),

            OutlinedButton.icon(
              onPressed: () {
                searchController.clear();

                setState(() {
                  search = '';
                  category = 'Semua';
                });
              },
              icon: const Icon(Icons.refresh_rounded),
              label: const Text('Reset pencarian'),
            ),
          ],
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<List<List<Json>>>(
      future: future,
      builder: (c, s) {
        if (s.connectionState != ConnectionState.done) {
          return const Center(child: CircularProgressIndicator());
        }

        if (s.hasError) {
          return LoadError(s.error!, () => setState(reload));
        }

        final all = s.data![0];
        final cats = s.data![1];
        final trending = s.data![2];

        final names = ['Semua', ...cats.map((e) => str(e['name']))];

        final chosen = names.contains(category) ? category : 'Semua';

        final showTrending =
            !widget.explore &&
            !widget.saved &&
            search.trim().isEmpty &&
            chosen == 'Semua' &&
            trending.isNotEmpty;

        final hasPreferred = api.member &&
            all.any((a) => a['is_preferred'] == true);

        final rows = all.where((a) {
          final matchCategory = chosen == 'Semua' || a['category'] == chosen;

          final matchSearch = '${a['title']} ${a['content']}'
              .toLowerCase()
              .contains(search.toLowerCase());

          return matchCategory && matchSearch;
        }).toList();

        final showFeatured =
            rows.isNotEmpty && !widget.explore && !widget.saved;

        return RefreshIndicator(
          onRefresh: refresh,
          child: ListView(
            physics: const AlwaysScrollableScrollPhysics(),
            padding: const EdgeInsets.fromLTRB(18, 16, 18, 30),
            children: [
              Center(
                child: ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: 1100),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      header(all.length),

                      const SizedBox(height: 24),

                      searchBox(),

                      const SizedBox(height: 16),

                      Text(
                        'Kategori berita',
                        style: AppTypography.of(context).titleSmall?.copyWith(
                          color: adaptiveText(context),
                        ),
                      ),

                      const SizedBox(height: 10),

                      categoryList(names, chosen),

                      const SizedBox(height: 24),

                      if (showTrending) ...[
                        trendingSection(trending),
                        const SizedBox(height: 24),
                      ],

                      if (rows.isEmpty) emptyState(),

                      if (showFeatured) ...[
                        sectionTitle(
                          hasPreferred &&
                                  rows.first['is_preferred'] ==
                                      true
                              ? 'Rekomendasi Utama'
                              : 'Berita Utama',
                          Icons.local_fire_department_rounded,
                          trailing: hasPreferred &&
                                  rows.first['is_preferred'] ==
                                      true
                              ? 'Sesuai Minat'
                              : 'Top Story',
                        ),

                        const SizedBox(height: 12),

                        NewsCard(
                          rows.first,
                          () => open(rows.first),
                          featured: true,
                        ),

                        const SizedBox(height: 24),

                        if (rows.length > 1) ...[
                          sectionTitle(
                            hasPreferred
                                ? 'Rekomendasi & Terbaru'
                                : 'Berita Terbaru',
                            Icons.article_outlined,
                            trailing: '${rows.length - 1} berita',
                          ),

                          const SizedBox(height: 12),
                        ],
                      ],

                      if (!showFeatured && rows.isNotEmpty) ...[
                        sectionTitle(
                          widget.saved
                              ? 'Berita Tersimpan'
                              : 'Hasil Eksplorasi',
                          widget.saved
                              ? Icons.bookmark_outline
                              : Icons.explore_outlined,
                          trailing: '${rows.length} berita',
                        ),

                        const SizedBox(height: 12),
                      ],

                      ...rows
                          .skip(showFeatured ? 1 : 0)
                          .map(
                            (a) => Padding(
                              padding: const EdgeInsets.only(bottom: 10),
                              child: NewsCard(a, () => open(a)),
                            ),
                          ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}

// ==========================================
// HALAMAN DETAIL BERITA
// ==========================================

class BasicDetail extends StatefulWidget {
  final int id;

  const BasicDetail(this.id, {super.key});

  @override
  State<BasicDetail> createState() => _BasicDetailState();
}

class _BasicDetailState extends State<BasicDetail> {
  late Future<List<dynamic>> future;

  Future<void> openAuthorProfile(int authorId) async {
    await Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => AuthorProfilePage(
          authorId: authorId,
          openArticle: (articleId) async {
            await Navigator.push(
              context,
              MaterialPageRoute(
                builder: (_) => BasicDetail(articleId),
              ),
            );
          },
        ),
      ),
    );
  }

  @override
  void initState() {
    super.initState();
    reload();
  }

  void reload() {
    future = Future.wait([
      api.detail(widget.id),
      api.list('comments', id: widget.id),
    ]);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          'Detail Berita',
          style: AppTypography.of(context).titleLarge?.copyWith(
            color: adaptiveText(context),
          ),
        ),
        centerTitle: true,
      ),
      body: FutureBuilder<List<dynamic>>(
        future: future,
        builder: (c, s) {
          if (s.connectionState != ConnectionState.done) {
            return const Center(child: CircularProgressIndicator());
          }

          if (s.hasError) {
            return LoadError(s.error!, () => setState(reload));
          }

          final a = s.data![0] as Json;
          final comments = s.data![1] as List<Json>;

          return ListView(
            padding: const EdgeInsets.all(18),
            children: [
              Center(
                child: ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: 850),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Container(
                        padding: const EdgeInsets.all(22),
                        decoration: BoxDecoration(
                          color: adaptiveSurface(context),
                          borderRadius: BorderRadius.circular(24),
                        ),
                        child: ArticleBody(
                          a,
                          onAuthorTap: () => openAuthorProfile(
                            number(a['author_id']),
                          ),
                        ),
                      ),

                      const SizedBox(height: 24),

                      Container(
                        width: double.infinity,
                        padding: const EdgeInsets.all(20),
                        decoration: BoxDecoration(
                          color: adaptiveSurface(context),
                          borderRadius: BorderRadius.circular(24),
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              children: [
                                Icon(
                                  Icons.forum_outlined,
                                  color: adaptiveBlue(context),
                                ),

                                const SizedBox(width: 10),

                                Expanded(
                                  child: Text(
                                    'Komentar (${comments.length})',
                                    style: AppTypography.of(context)
                                        .titleMedium
                                        ?.copyWith(
                                          color: adaptiveText(context),
                                        ),
                                  ),
                                ),
                              ],
                            ),

                            const SizedBox(height: 18),

                            if (comments.isEmpty)
                              Center(
                                child: Padding(
                                  padding: const EdgeInsets.all(20),
                                  child: Column(
                                    children: [
                                      Icon(
                                        Icons.chat_bubble_outline,
                                        color: adaptiveMuted(context),
                                        size: 38,
                                      ),

                                      const SizedBox(height: 12),

                                      Text(
                                        'Belum ada komentar.',
                                        style: TextStyle(
                                          color: adaptiveMuted(context),
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ),

                            ...comments.map(
                              (m) => Container(
                                margin: const EdgeInsets.only(bottom: 12),
                                decoration: BoxDecoration(
                                  color: isDarkMode(context)
                                      ? const Color(0xFF111827)
                                      : paper,
                                  borderRadius: BorderRadius.circular(16),
                                ),
                                child: ListTile(
                                  contentPadding: const EdgeInsets.all(12),
                                  leading: CircleAvatar(
                                    backgroundColor: adaptiveSoftBlue(context),
                                    child: Icon(
                                      Icons.person_rounded,
                                      color: adaptiveBlue(context),
                                    ),
                                  ),
                                  title: Text(
                                    str(m['name']),
                                    style: TextStyle(
                                      fontWeight: FontWeight.bold,
                                      color: adaptiveText(context),
                                    ),
                                  ),
                                  subtitle: Padding(
                                    padding: const EdgeInsets.only(top: 5),
                                    child: Text(
                                      str(m['comment']),
                                      style: TextStyle(
                                        color: adaptiveMuted(context),
                                        height: 1.5,
                                      ),
                                    ),
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}

// ==========================================
// ISI ARTIKEL
// MODIFIKASI 5 - SHARE BERITA
// ==========================================

class ArticleBody extends StatelessWidget {
  final Json a;
  final VoidCallback? onAuthorTap;
  final OpenArticle? openArticle;

  const ArticleBody(
    this.a, {
    super.key,
    this.onAuthorTap,
    this.openArticle,
  });

  // Informasi berita yang akan dibagikan
  String get shareText {
    return '''
NEWSHUB DAILY

${str(a['title'])}

Kategori: ${str(a['category'])}
Penulis: ${str(a['author'])}
Tanggal: ${str(a['created_at']).split(' ').first}

${str(a['content'])}

Dibagikan melalui aplikasi NewsHub.
''';
  }

  // Membagikan berita
  Future<void> shareArticle(BuildContext context) async {
    try {
      final renderObject = context.findRenderObject();

      final box = renderObject is RenderBox ? renderObject : null;

      await SharePlus.instance.share(
        ShareParams(
          text: shareText,
          subject: str(a['title']),
          sharePositionOrigin: box == null
              ? null
              : box.localToGlobal(Offset.zero) & box.size,
        ),
      );
    } catch (_) {
      if (!context.mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text(
            'Tidak dapat membagikan berita. '
            'Silakan gunakan tombol Salin Informasi.',
          ),
        ),
      );
    }
  }

  // Menyalin informasi berita
  Future<void> copyArticle(BuildContext context) async {
    try {
      await Clipboard.setData(ClipboardData(text: shareText));

      if (!context.mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          behavior: SnackBarBehavior.floating,
          backgroundColor: const Color(0xFF16A34A),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(14),
          ),
          content: const Row(
            children: [
              Icon(Icons.check_circle_outline, color: Colors.white),

              SizedBox(width: 10),

              Expanded(
                child: Text(
                  'Informasi berita berhasil disalin!',
                  style: TextStyle(color: Colors.white),
                ),
              ),
            ],
          ),
        ),
      );
    } catch (_) {
      if (!context.mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Gagal menyalin informasi berita.')),
      );
    }
  }

  // Tampilan Share Berita
  Widget shareSection(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: adaptiveSoftBlue(context),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: adaptiveBlue(context).withOpacity(0.15)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.all(10),
                decoration: BoxDecoration(
                  color: adaptiveBlue(context).withOpacity(0.12),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Icon(
                  Icons.share_rounded,
                  color: adaptiveBlue(context),
                  size: 24,
                ),
              ),

              const SizedBox(width: 12),

              Expanded(
                child: Text(
                  'Bagikan Berita',
                  style: AppTypography.of(context).titleMedium?.copyWith(
                    color: adaptiveText(context),
                  ),
                ),
              ),
            ],
          ),

          const SizedBox(height: 12),

          Text(
            'Bagikan informasi menarik ini kepada teman '
            'dan orang terdekat Anda.',
            style: AppTypography.of(context).bodySmall?.copyWith(
              color: adaptiveMuted(context),
            ),
          ),

          const SizedBox(height: 18),

          Wrap(
            spacing: 12,
            runSpacing: 12,
            children: [
              Builder(
                builder: (buttonContext) {
                  return FilledButton.icon(
                    onPressed: () => shareArticle(buttonContext),

                    icon: const Icon(Icons.share_rounded, size: 19),

                    label: const Text('Bagikan Berita'),

                    style: FilledButton.styleFrom(
                      backgroundColor: blue,
                      foregroundColor: Colors.white,
                      padding: const EdgeInsets.symmetric(
                        horizontal: 20,
                        vertical: 16,
                      ),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(14),
                      ),
                    ),
                  );
                },
              ),

              OutlinedButton.icon(
                onPressed: () => copyArticle(context),

                icon: const Icon(Icons.copy_rounded, size: 19),

                label: const Text('Salin Informasi'),

                style: OutlinedButton.styleFrom(
                  foregroundColor: adaptiveBlue(context),
                  padding: const EdgeInsets.symmetric(
                    horizontal: 20,
                    vertical: 16,
                  ),
                  side: BorderSide(color: adaptiveBlue(context)),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(14),
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Kategori berita
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 13, vertical: 7),
          decoration: BoxDecoration(
            color: adaptiveSoftBlue(context),
            borderRadius: BorderRadius.circular(20),
          ),
          child: Text(
            str(a['category']).toUpperCase(),
            style: AppTypography.of(context).labelSmall?.copyWith(
              color: adaptiveBlue(context),
              letterSpacing: 0.8,
            ),
          ),
        ),

        const SizedBox(height: 16),

        // Judul berita
        Text(
          str(a['title']),
          style: AppTypography.of(context).headlineSmall?.copyWith(
            color: adaptiveText(context),
          ),
        ),

        const SizedBox(height: 20),

        // Informasi penulis dan tanggal
        Row(
          children: [
            Expanded(
              child: InkWell(
                onTap: onAuthorTap,
                borderRadius: BorderRadius.circular(12),
                child: Row(
                  children: [
                    CircleAvatar(
                      radius: 22,
                      backgroundColor:
                          adaptiveSoftBlue(context),
                      child: Icon(
                        Icons.person_rounded,
                        color: adaptiveBlue(context),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment:
                            CrossAxisAlignment.start,
                        children: [
                          Text(
                            str(a['author']),
                            style: AppTypography.of(context)
                                .bodyMedium
                                ?.copyWith(
                                  color: adaptiveText(context),
                                  fontWeight: FontWeight.w700,
                                ),
                          ),
                          const SizedBox(height: 5),
                          Row(
                            children: [
                              Icon(
                                Icons.calendar_today_outlined,
                                size: 13,
                                color: adaptiveMuted(context),
                              ),
                              const SizedBox(width: 6),
                              Expanded(
                                child: Text(
                                  str(a['created_at'])
                                      .split(' ')
                                      .first,
                                  style: AppTypography.of(context)
                                      .labelMedium
                                      ?.copyWith(
                                        color: adaptiveMuted(context),
                                        fontWeight: FontWeight.w400,
                                      ),
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
            Builder(
              builder: (buttonContext) {
                return IconButton(
                  onPressed: () => shareArticle(buttonContext),
                  tooltip: 'Bagikan Berita',
                  icon: Icon(Icons.share_rounded, color: adaptiveBlue(context)),
                );
              },
            ),
          ],
        ),

        const SizedBox(height: 22),

        // ======================================
        // MODIFIKASI 9 - MULTIPLE IMAGE SLIDER
        // ======================================
       
        ArticleImageSlider(
          key: ValueKey('slider-${a['id']}'),
          images: api.articleImages(a),
        ),
        const SizedBox(height: 24),

        Container(
          width: 45,
          height: 4,
          decoration: BoxDecoration(
            color: adaptiveBlue(context),
            borderRadius: BorderRadius.circular(10),
          ),
        ),

        const SizedBox(height: 18),

        // Isi berita
        Text(
          str(a['content']),
          style: AppTypography.of(context).bodyLarge?.copyWith(
            color: isDarkMode(context)
                ? const Color(0xFFE2E8F0)
                : const Color(0xFF334155),
          ),
        ),

        const SizedBox(height: 24),

        // Share berita
        shareSection(context),

        const SizedBox(height: 28),

        RecommendedArticles(
          key: ValueKey('recommendation-${a['id']}'),
          article: a,
          openArticle: openArticle,
        ),

        const SizedBox(height: 24),
      ],
    );
  }
}

// ==========================================
// MODIFIKASI 9 - MULTIPLE IMAGE SLIDER
// ==========================================

class ArticleImageSlider extends StatefulWidget {
  final List<String> images;

  const ArticleImageSlider({super.key, required this.images});

  @override
  State<ArticleImageSlider> createState() => _ArticleImageSliderState();
}

class _ArticleImageSliderState extends State<ArticleImageSlider> {
  final PageController pageController = PageController(keepPage: false);

  int currentIndex = 0;

  @override
  void dispose() {
    pageController.dispose();
    super.dispose();
  }

  @override
  void didUpdateWidget(covariant ArticleImageSlider oldWidget) {
    super.didUpdateWidget(oldWidget);

    if (currentIndex >= widget.images.length) {
      currentIndex = 0;

      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (mounted && pageController.hasClients) {
          pageController.jumpToPage(0);
        }
      });
    }
  }

  // Berpindah ke foto tertentu
  void goToPage(int index) {
    if (index < 0 ||
        index >= widget.images.length ||
        !pageController.hasClients) {
      return;
    }

    pageController.animateToPage(
      index,
      duration: const Duration(milliseconds: 350),
      curve: Curves.easeInOut,
    );
  }

  // Foto sebelumnya
  void previousImage() {
    goToPage(currentIndex - 1);
  }

  // Foto berikutnya
  void nextImage() {
    goToPage(currentIndex + 1);
  }

  // Tombol navigasi slide
  Widget navigationButton({
    required IconData icon,
    required VoidCallback onPressed,
    required String tooltip,
  }) {
    return Material(
      color: Colors.black54,
      shape: const CircleBorder(),
      child: IconButton(
        onPressed: onPressed,
        tooltip: tooltip,
        icon: Icon(icon, color: Colors.white, size: 28),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final images = widget.images;

    // Jika berita tidak memiliki foto
    if (images.isEmpty) {
      return NewsImage('', height: 260);
    }

    // Jika berita hanya memiliki satu foto
    if (images.length == 1) {
      return NewsImage(images.first, height: 260);
    }

    // Jika berita memiliki beberapa foto
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,

      children: [
        ClipRRect(
          borderRadius: BorderRadius.circular(20),

          child: SizedBox(
            height: 260,
            width: double.infinity,

            child: Stack(
              fit: StackFit.expand,

              children: [
                // Slide foto menggunakan PageView
                ScrollConfiguration(
                  behavior: ScrollConfiguration.of(context).copyWith(
                    dragDevices: {
                      PointerDeviceKind.touch,
                      PointerDeviceKind.mouse,
                      PointerDeviceKind.trackpad,
                      PointerDeviceKind.stylus,
                    },
                  ),

                  child: PageView.builder(
                    controller: pageController,

                    itemCount: images.length,

                    physics: const PageScrollPhysics(),

                    onPageChanged: (index) {
                      setState(() {
                        currentIndex = index;
                      });
                    },

                    itemBuilder: (context, index) {
                      return NewsImage(images[index], height: 260);
                    },
                  ),
                ),

                // Tombol panah kiri
                if (currentIndex > 0)
                  Positioned(
                    left: 12,
                    top: 0,
                    bottom: 0,

                    child: Center(
                      child: navigationButton(
                        icon: Icons.chevron_left_rounded,
                        onPressed: previousImage,
                        tooltip: 'Foto sebelumnya',
                      ),
                    ),
                  ),

                // Tombol panah kanan
                if (currentIndex < images.length - 1)
                  Positioned(
                    right: 12,
                    top: 0,
                    bottom: 0,

                    child: Center(
                      child: navigationButton(
                        icon: Icons.chevron_right_rounded,
                        onPressed: nextImage,
                        tooltip: 'Foto berikutnya',
                      ),
                    ),
                  ),

                // Penghitung jumlah foto
                Positioned(
                  top: 14,
                  right: 14,

                  child: Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 13,
                      vertical: 7,
                    ),

                    decoration: BoxDecoration(
                      color: Colors.black54,
                      borderRadius: BorderRadius.circular(20),
                    ),

                    child: Text(
                      '${currentIndex + 1}/${images.length}',

                      style: AppTypography.of(context).labelMedium?.copyWith(
                        color: Colors.white,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),

        const SizedBox(height: 14),

        // Indikator titik slide
        Wrap(
          alignment: WrapAlignment.center,
          spacing: 6,
          runSpacing: 6,

          children: List.generate(images.length, (index) {
            final selected = currentIndex == index;

            return GestureDetector(
              onTap: () => goToPage(index),

              child: AnimatedContainer(
                duration: const Duration(milliseconds: 250),

                width: selected ? 24 : 9,
                height: 9,

                decoration: BoxDecoration(
                  color: selected
                      ? adaptiveBlue(context)
                      : adaptiveMuted(context).withOpacity(0.35),

                  borderRadius: BorderRadius.circular(20),
                ),
              ),
            );
          }),
        ),

        const SizedBox(height: 10),

        // Informasi slide foto
      ],
    );
  }
}

// ==========================================
// MODIFIKASI 11 - REKOMENDASI BERITA
// ==========================================

class RecommendedArticles extends StatefulWidget {
  final Json article;
  final OpenArticle? openArticle;

  const RecommendedArticles({
    super.key,
    required this.article,
    this.openArticle,
  });

  @override
  State<RecommendedArticles> createState() => _RecommendedArticlesState();
}

class _RecommendedArticlesState extends State<RecommendedArticles> {
  late Future<List<Json>> future;

  @override
  void initState() {
    super.initState();
    future = loadRecommendations();
  }

  // Mengambil rekomendasi berita dari database
  Future<List<Json>> loadRecommendations() async {
    final articles = await api.list('articles');

    final currentId = number(widget.article['id']);

    final currentCategory = str(widget.article['category'])
        .trim()
        .toLowerCase();

    final otherArticles = articles.where((article) {
      return number(article['id']) != currentId;
    }).toList();

    final sameCategory = otherArticles.where((article) {
      return str(article['category']).trim().toLowerCase() == currentCategory;
    }).toList();

    final differentCategory = otherArticles.where((article) {
      return str(article['category']).trim().toLowerCase() != currentCategory;
    }).toList();

    return [...sameCategory, ...differentCategory].take(3).toList();
  }

  // Membuka berita rekomendasi
  Future<void> openRecommendation(Json article) async {
    final id = number(article['id']);

    if (widget.openArticle != null) {
      await widget.openArticle!(context, id);
      return;
    }

    await Navigator.of(context)
        .push(MaterialPageRoute(builder: (_) => BasicDetail(id)));
  }

  // Tampilan kartu rekomendasi
  Widget recommendationCard(Json article) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      decoration: BoxDecoration(
        color: adaptiveSurface(context),
        borderRadius: BorderRadius.circular(18),
        border: Border.all(
          color: isDarkMode(context)
              ? const Color(0xFF334155)
              : const Color(0xFFE2E8F0),
        ),
      ),
      child: Material(
        color: Colors.transparent,
        borderRadius: BorderRadius.circular(18),
        child: InkWell(
          borderRadius: BorderRadius.circular(18),
          onTap: () => openRecommendation(article),
          child: Padding(
            padding: const EdgeInsets.all(12),
            child: Row(
              children: [
                SizedBox(
                  width: 88,
                  height: 88,
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(12),
                    child: NewsImage(str(article['image_url']), height: 88),
                  ),
                ),

                const SizedBox(width: 12),

                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        str(article['category']).toUpperCase(),
                        style: TextStyle(
                          color: adaptiveBlue(context),
                          fontSize: 10,
                          fontWeight: FontWeight.w800,
                          letterSpacing: 0.8,
                        ),
                      ),

                      const SizedBox(height: 6),

                      Text(
                        str(article['title']),
                        maxLines: 3,
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(
                          color: adaptiveText(context),
                          fontSize: 15,
                          fontWeight: FontWeight.w800,
                          height: 1.4,
                        ),
                      ),

                      const SizedBox(height: 8),

                      Text(
                        'Baca selengkapnya',
                        style: TextStyle(
                          color: adaptiveMuted(context),
                          fontSize: 12,
                        ),
                      ),
                    ],
                  ),
                ),

                const SizedBox(width: 6),

                Icon(
                  Icons.chevron_right_rounded,
                  color: adaptiveBlue(context),
                  size: 24,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<List<Json>>(
      future: future,
      builder: (context, snapshot) {
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Divider(
              color: isDarkMode(context)
                  ? const Color(0xFF334155)
                  : const Color(0xFFE2E8F0),
            ),

            const SizedBox(height: 18),

            Row(
              children: [
                Container(
                  padding: const EdgeInsets.all(10),
                  decoration: BoxDecoration(
                    color: adaptiveSoftBlue(context),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Icon(
                    Icons.newspaper_rounded,
                    color: adaptiveBlue(context),
                    size: 24,
                  ),
                ),

                const SizedBox(width: 12),

                Expanded(
                  child: Text(
                    'Rekomendasi Berita',
                    style: TextStyle(
                      color: adaptiveText(context),
                      fontSize: 22,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                ),
              ],
            ),

            const SizedBox(height: 10),

            Text(
              'Artikel lainnya yang mungkin kamu sukai.',
              style: TextStyle(
                color: adaptiveMuted(context),
                fontSize: 13,
                height: 1.5,
              ),
            ),

            const SizedBox(height: 18),

            if (snapshot.connectionState != ConnectionState.done)
              const Center(
                child: Padding(
                  padding: EdgeInsets.all(20),
                  child: CircularProgressIndicator(),
                ),
              )
            else if (snapshot.hasError)
              Center(
                child: Column(
                  children: [
                    Text(
                      'Rekomendasi belum dapat dimuat.',
                      style: TextStyle(color: adaptiveMuted(context)),
                    ),

                    const SizedBox(height: 10),

                    OutlinedButton.icon(
                      onPressed: () {
                        setState(() {
                          future = loadRecommendations();
                        });
                      },
                      icon: const Icon(Icons.refresh_rounded),
                      label: const Text('Coba Lagi'),
                    ),
                  ],
                ),
              )
            else if (snapshot.data == null || snapshot.data!.isEmpty)
              Center(
                child: Padding(
                  padding: const EdgeInsets.all(20),
                  child: Text(
                    'Belum ada rekomendasi berita.',
                    style: TextStyle(color: adaptiveMuted(context)),
                  ),
                ),
              )
            else
              ...snapshot.data!.map((article) => recommendationCard(article)),
          ],
        );
      },
    );
  }
}
