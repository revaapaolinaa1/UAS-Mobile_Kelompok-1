
import 'package:flutter/material.dart';
import 'api.dart';
import 'ui.dart';

typedef OpenArticle = Future<void> Function(
  BuildContext context,
  int id,
);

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

  final TextEditingController searchController =
      TextEditingController();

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
    ]);
  }

  Future<void> refresh() async {
    setState(reload);

    try {
      await future;
    } catch (_) {}
  }

  Future<void> open(Json a) async {
    await widget.openArticle(
      context,
      number(a['id']),
    );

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
          colors: [
            Color(0xFF14213D),
            Color(0xFF2563EB),
          ],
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
              const Text(
                'NEWSHUB DAILY',
                style: TextStyle(
                  color: Color(0xFFBFDBFE),
                  fontSize: 12,
                  fontWeight: FontWeight.bold,
                  letterSpacing: 2,
                ),
              ),
            ],
          ),
          const SizedBox(height: 18),
          Text(
            title,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 30,
              fontWeight: FontWeight.w900,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            subtitle,
            style: const TextStyle(
              color: Color(0xFFDBEAFE),
              fontSize: 14,
              height: 1.5,
            ),
          ),
          const SizedBox(height: 18),
          Container(
            padding: const EdgeInsets.symmetric(
              horizontal: 14,
              vertical: 9,
            ),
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
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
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
    return TextField(
      controller: searchController,
      onChanged: (v) {
        setState(() => search = v);
      },
      decoration: InputDecoration(
        hintText: 'Cari berita menarik...',
        prefixIcon: const Icon(
          Icons.search_rounded,
          color: blue,
        ),
        suffixIcon: search.isNotEmpty
            ? IconButton(
                icon: const Icon(Icons.close_rounded),
                onPressed: () {
                  searchController.clear();
                  setState(() => search = '');
                },
              )
            : null,
        filled: true,
        fillColor: Colors.white,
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
          borderSide: const BorderSide(
            color: Color(0xFFE2E8F0),
          ),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(30),
          borderSide: const BorderSide(
            color: blue,
            width: 1.5,
          ),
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
  Widget categoryList(
    List<String> names,
    String chosen,
  ) {
    return SizedBox(
      height: 48,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        itemCount: names.length,
        separatorBuilder: (_, __) =>
            const SizedBox(width: 8),
        itemBuilder: (context, index) {
          final name = names[index];
          final selected = chosen == name;

          return ChoiceChip(
            avatar: Icon(
              categoryIcon(name),
              size: 17,
              color: selected ? Colors.white : blue,
            ),
            label: Text(name),
            selected: selected,
            showCheckmark: false,
            selectedColor: blue,
            backgroundColor: Colors.white,
            labelStyle: TextStyle(
              color: selected ? Colors.white : ink,
              fontWeight: FontWeight.w600,
              fontSize: 13,
            ),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(30),
            ),
            side: BorderSide(
              color: selected
                  ? blue
                  : const Color(0xFFE2E8F0),
            ),
            onSelected: (_) {
              setState(() => category = name);
            },
          );
        },
      ),
    );
  }

  // Judul bagian berita
  Widget sectionTitle(
    String title,
    IconData icon, {
    String? trailing,
  }) {
    return Row(
      children: [
        Container(
          padding: const EdgeInsets.all(9),
          decoration: BoxDecoration(
            color: const Color(0xFFDBEAFE),
            borderRadius: BorderRadius.circular(12),
          ),
          child: Icon(
            icon,
            color: blue,
            size: 20,
          ),
        ),
        const SizedBox(width: 10),
        Expanded(
          child: Text(
            title,
            style: const TextStyle(
              fontSize: 21,
              fontWeight: FontWeight.w800,
              color: ink,
            ),
          ),
        ),
        if (trailing != null)
          Text(
            trailing,
            style: const TextStyle(
              color: Colors.black54,
              fontSize: 12,
            ),
          ),
      ],
    );
  }

  // Tampilan ketika berita kosong
  Widget emptyState() {
    return Container(
      padding: const EdgeInsets.symmetric(
        vertical: 40,
        horizontal: 20,
      ),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Column(
        children: [
          Container(
            padding: const EdgeInsets.all(22),
            decoration: const BoxDecoration(
              color: Color(0xFFEFF6FF),
              shape: BoxShape.circle,
            ),
            child: Icon(
              widget.saved
                  ? Icons.bookmark_border_rounded
                  : Icons.search_off_rounded,
              color: blue,
              size: 48,
            ),
          ),
          const SizedBox(height: 18),
          Text(
            widget.saved && search.isEmpty &&
                    category == 'Semua'
                ? 'Belum ada koleksi'
                : 'Berita tidak ditemukan',
            style: const TextStyle(
              color: ink,
              fontSize: 19,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            widget.saved && search.isEmpty &&
                    category == 'Semua'
                ? 'Berita yang disimpan akan muncul di sini.'
                : 'Coba gunakan kata kunci atau kategori lain.',
            textAlign: TextAlign.center,
            style: const TextStyle(
              color: Colors.black54,
              height: 1.5,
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
          return const Center(
            child: CircularProgressIndicator(),
          );
        }

        if (s.hasError) {
          return LoadError(
            s.error!,
            () => setState(reload),
          );
        }

        final all = s.data![0];
        final cats = s.data![1];

        final names = [
          'Semua',
          ...cats.map((e) => str(e['name'])),
        ];

        final chosen = names.contains(category)
            ? category
            : 'Semua';

        final rows = all.where((a) {
          final matchCategory =
              chosen == 'Semua' ||
              a['category'] == chosen;

          final matchSearch =
              '${a['title']} ${a['content']}'
                  .toLowerCase()
                  .contains(search.toLowerCase());

          return matchCategory && matchSearch;
        }).toList();

        final showFeatured =
            rows.isNotEmpty &&
            !widget.explore &&
            !widget.saved;

        return RefreshIndicator(
          onRefresh: refresh,
          child: ListView(
            physics:
                const AlwaysScrollableScrollPhysics(),
            padding: const EdgeInsets.fromLTRB(
              18, 16, 18, 30,
            ),
            children: [
              Center(
                child: ConstrainedBox(
                  constraints: const BoxConstraints(
                    maxWidth: 1100,
                  ),
                  child: Column(
                    crossAxisAlignment:
                        CrossAxisAlignment.start,
                    children: [
                      header(all.length),
                      const SizedBox(height: 24),

                      searchBox(),
                      const SizedBox(height: 16),

                      const Text(
                        'Kategori berita',
                        style: TextStyle(
                          color: ink,
                          fontSize: 17,
                          fontWeight: FontWeight.w800,
                        ),
                      ),

                      const SizedBox(height: 10),

                      categoryList(names, chosen),

                      const SizedBox(height: 24),

                      if (rows.isEmpty)
                        emptyState(),

                      if (showFeatured) ...[
                        sectionTitle(
                          'Berita Utama',
                          Icons.local_fire_department_rounded,
                          trailing: 'Top Story',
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
                            'Berita Terbaru',
                            Icons.article_outlined,
                            trailing:
                                '${rows.length - 1} berita',
                          ),
                          const SizedBox(height: 12),
                        ],
                      ],

                      if (!showFeatured &&
                          rows.isNotEmpty) ...[
                        sectionTitle(
                          widget.saved
                              ? 'Berita Tersimpan'
                              : 'Hasil Eksplorasi',
                          widget.saved
                              ? Icons.bookmark_outline
                              : Icons.explore_outlined,
                          trailing:
                              '${rows.length} berita',
                        ),

                        const SizedBox(height: 12),
                      ],

                      ...rows
                          .skip(showFeatured ? 1 : 0)
                          .map(
                            (a) => Padding(
                              padding:
                                  const EdgeInsets.only(
                                bottom: 10,
                              ),
                              child: NewsCard(
                                a,
                                () => open(a),
                              ),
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

// Halaman detail berita
class BasicDetail extends StatefulWidget {
  final int id;

  const BasicDetail(
    this.id, {
    super.key,
  });

  @override
  State<BasicDetail> createState() =>
      _BasicDetailState();
}

class _BasicDetailState extends State<BasicDetail> {
  late Future<List<dynamic>> future;

  @override
  void initState() {
    super.initState();
    reload();
  }

  void reload() {
    future = Future.wait([
      api.detail(widget.id),
      api.list(
        'comments',
        id: widget.id,
      ),
    ]);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Detail Berita',
          style: TextStyle(
            fontWeight: FontWeight.bold,
          ),
        ),
        centerTitle: true,
      ),
      body: FutureBuilder<List<dynamic>>(
        future: future,
        builder: (c, s) {
          if (s.connectionState !=
              ConnectionState.done) {
            return const Center(
              child: CircularProgressIndicator(),
            );
          }

          if (s.hasError) {
            return LoadError(
              s.error!,
              () => setState(reload),
            );
          }

          final a = s.data![0] as Json;
          final comments = s.data![1] as List<Json>;

          return ListView(
            padding: const EdgeInsets.all(18),
            children: [
              Center(
                child: ConstrainedBox(
                  constraints: const BoxConstraints(
                    maxWidth: 850,
                  ),
                  child: Column(
                    crossAxisAlignment:
                        CrossAxisAlignment.start,
                    children: [
                      Container(
                        padding: const EdgeInsets.all(22),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius:
                              BorderRadius.circular(24),
                        ),
                        child: ArticleBody(a),
                      ),

                      const SizedBox(height: 24),

                      Container(
                        width: double.infinity,
                        padding: const EdgeInsets.all(20),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius:
                              BorderRadius.circular(24),
                        ),
                        child: Column(
                          crossAxisAlignment:
                              CrossAxisAlignment.start,
                          children: [
                            Row(
                              children: [
                                const Icon(
                                  Icons.forum_outlined,
                                  color: blue,
                                ),
                                const SizedBox(width: 10),
                                Text(
                                  'Komentar (${comments.length})',
                                  style: const TextStyle(
                                    fontSize: 21,
                                    fontWeight:
                                        FontWeight.bold,
                                    color: ink,
                                  ),
                                ),
                              ],
                            ),

                            const SizedBox(height: 18),

                            if (comments.isEmpty)
                              const Center(
                                child: Padding(
                                  padding: EdgeInsets.all(20),
                                  child: Column(
                                    children: [
                                      Icon(
                                        Icons.chat_bubble_outline,
                                        color: Colors.grey,
                                        size: 38,
                                      ),
                                      SizedBox(height: 12),
                                      Text(
                                        'Belum ada komentar.',
                                        style: TextStyle(
                                          color: Colors.black54,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ),

                            ...comments.map(
                              (m) => Container(
                                margin:
                                    const EdgeInsets.only(
                                  bottom: 12,
                                ),
                                decoration: BoxDecoration(
                                  color: paper,
                                  borderRadius:
                                      BorderRadius.circular(16),
                                ),
                                child: ListTile(
                                  contentPadding:
                                      const EdgeInsets.all(12),
                                  leading: const CircleAvatar(
                                    backgroundColor:
                                        Color(0xFFDBEAFE),
                                    child: Icon(
                                      Icons.person_rounded,
                                      color: blue,
                                    ),
                                  ),
                                  title: Text(
                                    str(m['name']),
                                    style: const TextStyle(
                                      fontWeight:
                                          FontWeight.bold,
                                    ),
                                  ),
                                  subtitle: Padding(
                                    padding:
                                        const EdgeInsets.only(
                                      top: 5,
                                    ),
                                    child: Text(
                                      str(m['comment']),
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

// Isi artikel
class ArticleBody extends StatelessWidget {
  final Json a;

  const ArticleBody(
    this.a, {
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          padding: const EdgeInsets.symmetric(
            horizontal: 13,
            vertical: 7,
          ),
          decoration: BoxDecoration(
            color: const Color(0xFFDBEAFE),
            borderRadius: BorderRadius.circular(20),
          ),
          child: Text(
            str(a['category']).toUpperCase(),
            style: const TextStyle(
              color: blue,
              fontWeight: FontWeight.bold,
              fontSize: 12,
              letterSpacing: 1,
            ),
          ),
        ),

        const SizedBox(height: 16),

        Text(
          str(a['title']),
          style: const TextStyle(
            fontSize: 30,
            fontWeight: FontWeight.w900,
            color: ink,
            height: 1.25,
          ),
        ),

        const SizedBox(height: 20),

        Row(
          children: [
            const CircleAvatar(
              radius: 22,
              backgroundColor: Color(0xFFDBEAFE),
              child: Icon(
                Icons.person_rounded,
                color: blue,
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
                    style: const TextStyle(
                      color: ink,
                      fontSize: 14,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  const SizedBox(height: 5),

                  Row(
                    children: [
                      const Icon(
                        Icons.calendar_today_outlined,
                        size: 13,
                        color: Colors.grey,
                      ),

                      const SizedBox(width: 6),

                      Expanded(
                        child: Text(
                          str(a['created_at'])
                              .split(' ')
                              .first,
                          style: const TextStyle(
                            color: Colors.black54,
                            fontSize: 12,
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

        const SizedBox(height: 22),

        NewsImage(
          str(a['image_url']),
          height: 260,
        ),

        const SizedBox(height: 24),

        Container(
          width: 45,
          height: 4,
          decoration: BoxDecoration(
            color: blue,
            borderRadius: BorderRadius.circular(10),
          ),
        ),

        const SizedBox(height: 18),

        Text(
          str(a['content']),
          style: const TextStyle(
            fontSize: 17,
            height: 1.85,
            color: Color(0xFF334155),
          ),
        ),

        const SizedBox(height: 24),
      ],
    );
  }
}
