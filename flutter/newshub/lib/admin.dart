import 'package:flutter/material.dart';
import 'api.dart';
import 'ui.dart';
import 'reader.dart';

// Warna border sesuai tema
Color adminBorder(BuildContext context) {
  return isDarkMode(context)
      ? const Color(0xFF334155)
      : const Color(0xFFE2E8F0);
}

// Dekorasi input sesuai tema
InputDecoration adminInput(
  BuildContext context,
  String label, {
  IconData? icon,
  bool alignLabel = false,
}) {
  return InputDecoration(
    labelText: label,
    alignLabelWithHint: alignLabel,
    labelStyle: TextStyle(
      color: adaptiveMuted(context),
    ),
    prefixIcon: icon == null
        ? null
        : Icon(
            icon,
            color: adaptiveBlue(context),
          ),
    filled: true,
    fillColor: adaptiveSurface(context),
    counterStyle: TextStyle(
      color: adaptiveMuted(context),
    ),
    border: OutlineInputBorder(
      borderRadius: BorderRadius.circular(16),
      borderSide: BorderSide(
        color: adminBorder(context),
      ),
    ),
    enabledBorder: OutlineInputBorder(
      borderRadius: BorderRadius.circular(16),
      borderSide: BorderSide(
        color: adminBorder(context),
      ),
    ),
    focusedBorder: OutlineInputBorder(
      borderRadius: BorderRadius.circular(16),
      borderSide: BorderSide(
        color: adaptiveBlue(context),
        width: 1.5,
      ),
    ),
  );
}

// ==========================================
// MODIFIKASI 6 - DASHBOARD ADMIN
// ==========================================

class Dashboard extends StatefulWidget {
  const Dashboard({super.key});

  @override
  State<Dashboard> createState() => _DashboardState();
}

class _DashboardState extends State<Dashboard> {
  late Future<Json> future;

  DateTime updatedAt = DateTime.now();

  static const keys = [
    'articles',
    'categories',
    'members',
    'comments',
    'reactions',
  ];

  static const labels = [
    'Berita',
    'Kategori',
    'Member',
    'Komentar',
    'Reaksi',
  ];

  static const icons = [
    Icons.newspaper_rounded,
    Icons.category_rounded,
    Icons.people_alt_rounded,
    Icons.chat_bubble_outline,
    Icons.thumb_up_alt_outlined,
  ];

  static const colors = [
    Color(0xFF2563EB),
    Color(0xFF0891B2),
    Color(0xFF7C3AED),
    Color(0xFFEA580C),
    Color(0xFF16A34A),
  ];

  @override
  void initState() {
    super.initState();
    reload();
  }

  void reload() {
    future = loadDashboard();
  }

  // Mengambil data dashboard dari API
  Future<Json> loadDashboard() async {
    final stats = await api.request('GET', 'stats');
    final articles = await api.list('articles');

    List<Json>? trending;

    try {
      trending = await api.list('trending');
    } catch (_) {
      trending = null;
    }

    updatedAt = DateTime.now();

    return {
      'stats': stats['data'],
      'articles': articles,
      'trending': trending,
    };
  }

  // Memperbarui data dashboard
  Future<void> refresh() async {
    setState(reload);

    try {
      await future;
    } catch (_) {}
  }

  String get updateTime {
    final hour =
        updatedAt.hour.toString().padLeft(2, '0');

    final minute =
        updatedAt.minute.toString().padLeft(2, '0');

    return '$hour:$minute';
  }

  BoxDecoration panelDecoration() {
    return BoxDecoration(
      color: adaptiveSurface(context),
      borderRadius: BorderRadius.circular(22),
      border: Border.all(
        color: adminBorder(context),
      ),
    );
  }

  // Banner dashboard
  Widget header() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(26),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(24),
        gradient: LinearGradient(
          colors: isDarkMode(context)
              ? [
                  const Color(0xFF1E293B),
                  const Color(0xFF1E40AF),
                ]
              : [ink, blue],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: Colors.white.withOpacity(0.15),
                  borderRadius: BorderRadius.circular(14),
                ),
                child: const Icon(
                  Icons.dashboard_customize_rounded,
                  color: Colors.white,
                  size: 30,
                ),
              ),

              const SizedBox(width: 12),

              const Expanded(
                child: Text(
                  'NEWSHUB ADMIN CENTER',
                  style: TextStyle(
                    color: Colors.white70,
                    fontSize: 12,
                    letterSpacing: 1.5,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ],
          ),

          const SizedBox(height: 24),

          Text(
            'Halo, ${api.user?['name'] ?? 'Admin'}!',
            style: const TextStyle(
              color: Colors.white,
              fontSize: 30,
              fontWeight: FontWeight.w900,
            ),
          ),

          const SizedBox(height: 8),

          const Text(
            'Pantau statistik, kelola berita, dan aktivitas '
            'komunitas NewsHub dalam satu dashboard.',
            style: TextStyle(
              color: Colors.white70,
              fontSize: 14,
              height: 1.6,
            ),
          ),

          const SizedBox(height: 20),

          Wrap(
            spacing: 10,
            runSpacing: 10,
            children: [
              headerBadge(
                Icons.admin_panel_settings_outlined,
                'Administrator',
              ),
              headerBadge(
                Icons.schedule_rounded,
                'Diperbarui $updateTime',
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget headerBadge(
    IconData icon,
    String label,
  ) {
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: 13,
        vertical: 9,
      ),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.15),
        borderRadius: BorderRadius.circular(30),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(
            icon,
            color: Colors.white,
            size: 16,
          ),

          const SizedBox(width: 7),

          Text(
            label,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 12,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }

  // Judul bagian dashboard
  Widget sectionTitle(
    String title,
    IconData icon, {
    Widget? trailing,
  }) {
    return Row(
      children: [
        Container(
          padding: const EdgeInsets.all(10),
          decoration: BoxDecoration(
            color: adaptiveSoftBlue(context),
            borderRadius: BorderRadius.circular(12),
          ),
          child: Icon(
            icon,
            color: adaptiveBlue(context),
            size: 22,
          ),
        ),

        const SizedBox(width: 12),

        Expanded(
          child: Text(
            title,
            style: TextStyle(
              color: adaptiveText(context),
              fontSize: 21,
              fontWeight: FontWeight.w800,
            ),
          ),
        ),

        if (trailing != null) trailing,
      ],
    );
  }

  // Kartu statistik
  Widget statCard(
    String label,
    int value,
    IconData icon,
    Color color,
  ) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: panelDecoration(),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
            padding: const EdgeInsets.all(11),
            decoration: BoxDecoration(
              color: color.withOpacity(0.13),
              borderRadius: BorderRadius.circular(13),
            ),
            child: Icon(
              icon,
              color: isDarkMode(context)
                  ? Color.lerp(color, Colors.white, 0.35)
                  : color,
              size: 25,
            ),
          ),

          const SizedBox(height: 14),

          Text(
            '$value',
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: TextStyle(
              color: adaptiveText(context),
              fontSize: 30,
              fontWeight: FontWeight.w900,
            ),
          ),

          const SizedBox(height: 4),

          Text(
            label,
            style: TextStyle(
              color: adaptiveMuted(context),
              fontSize: 13,
              fontWeight: FontWeight.w600,
            ),
          ),

          const SizedBox(height: 10),

          Container(
            height: 4,
            width: 35,
            decoration: BoxDecoration(
              color: color,
              borderRadius: BorderRadius.circular(10),
            ),
          ),
        ],
      ),
    );
  }

  // Statistik responsif
  Widget statistics(Map data) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final columns = constraints.maxWidth >= 1000
            ? 5
            : constraints.maxWidth >= 650
                ? 3
                : constraints.maxWidth < 300
                    ? 1
                    : 2;

        return GridView.count(
          crossAxisCount: columns,
          shrinkWrap: true,
          physics:
              const NeverScrollableScrollPhysics(),
          mainAxisSpacing: 12,
          crossAxisSpacing: 12,
          mainAxisExtent: 180,
          children: List.generate(
            keys.length,
            (i) => statCard(
              labels[i],
              number(data[keys[i]]),
              icons[i],
              colors[i],
            ),
          ),
        );
      },
    );
  }

  // Grafik batang statistik
  Widget statisticsChart(Map data) {
    final values = keys
        .map((key) => number(data[key]))
        .toList();

    int maximum = 1;

    for (final value in values) {
      if (value > maximum) {
        maximum = value;
      }
    }

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(22),
      decoration: panelDecoration(),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          sectionTitle(
            'Grafik Statistik',
            Icons.bar_chart_rounded,
          ),

          const SizedBox(height: 10),

          Text(
            'Perbandingan jumlah data yang tersedia '
            'pada portal NewsHub.',
            style: TextStyle(
              color: adaptiveMuted(context),
              fontSize: 13,
              height: 1.5,
            ),
          ),

          const SizedBox(height: 24),

          ...List.generate(
            keys.length,
            (i) => Padding(
              padding: const EdgeInsets.only(
                bottom: 20,
              ),
              child: Column(
                children: [
                  Row(
                    children: [
                      Icon(
                        icons[i],
                        color: colors[i],
                        size: 19,
                      ),

                      const SizedBox(width: 8),

                      Expanded(
                        child: Text(
                          labels[i],
                          style: TextStyle(
                            color: adaptiveText(context),
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),

                      Text(
                        '${values[i]}',
                        style: TextStyle(
                          color: adaptiveText(context),
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: 10),

                  ClipRRect(
                    borderRadius: BorderRadius.circular(10),
                    child: LinearProgressIndicator(
                      value: (values[i] / maximum)
                          .clamp(0.0, 1.0)
                          .toDouble(),
                      minHeight: 13,
                      backgroundColor:
                          adaptiveSoftBlue(context),
                      valueColor:
                          AlwaysStoppedAnimation<Color>(
                        colors[i],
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
  }

  // Ringkasan interaksi pengguna
  Widget interactionSummary(Map data) {
    final comments = number(data['comments']);
    final reactions = number(data['reactions']);
    final total = comments + reactions;

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(22),
      decoration: panelDecoration(),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          sectionTitle(
            'Interaksi Pengguna',
            Icons.insights_rounded,
          ),

          const SizedBox(height: 20),

          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: adaptiveSoftBlue(context),
              borderRadius: BorderRadius.circular(18),
            ),
            child: Column(
              children: [
                Icon(
                  Icons.groups_rounded,
                  color: adaptiveBlue(context),
                  size: 38,
                ),

                const SizedBox(height: 10),

                Text(
                  '$total',
                  style: TextStyle(
                    color: adaptiveText(context),
                    fontSize: 36,
                    fontWeight: FontWeight.w900,
                  ),
                ),

                Text(
                  'Total komentar dan reaksi',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    color: adaptiveMuted(context),
                  ),
                ),
              ],
            ),
          ),

          const SizedBox(height: 20),

          interactionRow(
            'Komentar',
            comments,
            Icons.chat_bubble_outline,
            colors[3],
          ),

          Divider(
            color: adminBorder(context),
          ),

          interactionRow(
            'Reaksi',
            reactions,
            Icons.thumb_up_alt_outlined,
            colors[4],
          ),

          const SizedBox(height: 10),

          Text(
            'Ringkasan berdasarkan data interaksi '
            'yang tercatat pada sistem.',
            style: TextStyle(
              color: adaptiveMuted(context),
              fontSize: 12,
              height: 1.5,
            ),
          ),
        ],
      ),
    );
  }

  Widget interactionRow(
    String label,
    int value,
    IconData icon,
    Color color,
  ) {
    return Padding(
      padding: const EdgeInsets.symmetric(
        vertical: 10,
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              color: color.withOpacity(0.12),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(
              icon,
              color: color,
              size: 22,
            ),
          ),

          const SizedBox(width: 12),

          Expanded(
            child: Text(
              label,
              style: TextStyle(
                color: adaptiveText(context),
                fontWeight: FontWeight.w600,
              ),
            ),
          ),

          Text(
            '$value',
            style: TextStyle(
              color: adaptiveText(context),
              fontSize: 20,
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }

  // Membuka halaman pengelolaan
  Future<void> openManagement(
    String type,
    String title,
  ) async {
    await Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => Scaffold(
          appBar: AppBar(
            title: Text(title),
          ),
          body: ManagePage(type),
        ),
      ),
    );

    if (mounted) {
      await refresh();
    }
  }

  // Tombol akses cepat
  Widget quickAction(
    String title,
    String subtitle,
    IconData icon,
    Color color,
    VoidCallback onTap,
  ) {
    return Material(
      color: adaptiveSurface(context),
      borderRadius: BorderRadius.circular(18),
      child: InkWell(
        borderRadius: BorderRadius.circular(18),
        onTap: onTap,
        child: Container(
          padding: const EdgeInsets.all(15),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(18),
            border: Border.all(
              color: adminBorder(context),
            ),
          ),
          child: Row(
            children: [
              Container(
                padding: const EdgeInsets.all(11),
                decoration: BoxDecoration(
                  color: color.withOpacity(0.13),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Icon(
                  icon,
                  color: color,
                  size: 24,
                ),
              ),

              const SizedBox(width: 12),

              Expanded(
                child: Column(
                  crossAxisAlignment:
                      CrossAxisAlignment.start,
                  mainAxisAlignment:
                      MainAxisAlignment.center,
                  children: [
                    Text(
                      title,
                      style: TextStyle(
                        color: adaptiveText(context),
                        fontWeight: FontWeight.bold,
                        fontSize: 14,
                      ),
                    ),

                    const SizedBox(height: 5),

                    Text(
                      subtitle,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        color: adaptiveMuted(context),
                        fontSize: 12,
                      ),
                    ),
                  ],
                ),
              ),

              Icon(
                Icons.chevron_right_rounded,
                color: adaptiveMuted(context),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget quickActions() {
    return LayoutBuilder(
      builder: (context, constraints) {
        return GridView.count(
          crossAxisCount:
              constraints.maxWidth >= 700 ? 2 : 1,
          shrinkWrap: true,
          physics:
              const NeverScrollableScrollPhysics(),
          mainAxisSpacing: 12,
          crossAxisSpacing: 12,
          mainAxisExtent: 100,
          children: [
            quickAction(
              'Tulis Berita',
              'Buat dan terbitkan artikel baru',
              Icons.edit_note_rounded,
              colors[0],
              () async {
                final changed =
                    await Navigator.push<bool>(
                  context,
                  MaterialPageRoute(
                    builder: (_) =>
                        const ArticleEditor(),
                  ),
                );

                if (changed == true && mounted) {
                  await refresh();
                }
              },
            ),

            quickAction(
              'Kelola Berita',
              'Edit dan hapus artikel',
              Icons.article_outlined,
              colors[0],
              () => openManagement(
                'articles',
                'Kelola Berita',
              ),
            ),

            quickAction(
              'Kelola Kategori',
              'Atur kategori berita',
              Icons.category_outlined,
              colors[1],
              () => openManagement(
                'categories',
                'Kelola Kategori',
              ),
            ),

            quickAction(
              'Kelola Member',
              'Pengelolaan pengguna',
              Icons.people_outline,
              colors[2],
              () => openManagement(
                'members',
                'Kelola Member',
              ),
            ),

            quickAction(
              'Moderasi Komentar',
              'Pantau komentar pengguna',
              Icons.forum_outlined,
              colors[3],
              () => openManagement(
                'moderation',
                'Moderasi Komentar',
              ),
            ),

            quickAction(
              'Refresh Dashboard',
              'Perbarui statistik terbaru',
              Icons.refresh_rounded,
              colors[4],
              () => refresh(),
            ),
          ],
        );
      },
    );
  }

  // Statistik interaksi berita
  Widget articleStat(
    IconData icon,
    int value,
  ) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(
          icon,
          color: adaptiveMuted(context),
          size: 15,
        ),

        const SizedBox(width: 5),

        Text(
          '$value',
          style: TextStyle(
            color: adaptiveMuted(context),
            fontSize: 12,
          ),
        ),
      ],
    );
  }

  // Kartu berita
  Widget articleTile(
    Json article, {
    int? rank,
  }) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      decoration: BoxDecoration(
        color: adaptiveSurface(context),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: adminBorder(context),
        ),
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          borderRadius: BorderRadius.circular(16),
          onTap: () async {
            await Navigator.push(
              context,
              MaterialPageRoute(
                builder: (_) => BasicDetail(
                  number(article['id']),
                ),
              ),
            );

            if (mounted) {
              await refresh();
            }
          },
          child: Padding(
            padding: const EdgeInsets.all(13),
            child: Row(
              children: [
                if (rank != null) ...[
                  Container(
                    width: 30,
                    height: 35,
                    alignment: Alignment.center,
                    decoration: BoxDecoration(
                      color: adaptiveSoftBlue(context),
                      borderRadius:
                          BorderRadius.circular(10),
                    ),
                    child: Text(
                      '$rank',
                      style: TextStyle(
                        color: adaptiveBlue(context),
                        fontWeight: FontWeight.w900,
                        fontSize: 16,
                      ),
                    ),
                  ),

                  const SizedBox(width: 10),
                ],

                SizedBox(
                  width: 70,
                  height: 70,
                  child: ClipRRect(
                    borderRadius:
                        BorderRadius.circular(12),
                    child: NewsImage(
                      str(article['image_url']),
                      height: 70,
                    ),
                  ),
                ),

                const SizedBox(width: 12),

                Expanded(
                  child: Column(
                    crossAxisAlignment:
                        CrossAxisAlignment.start,
                    children: [
                      Text(
                        str(article['category'])
                            .toUpperCase(),
                        style: TextStyle(
                          color: adaptiveBlue(context),
                          fontSize: 10,
                          fontWeight: FontWeight.bold,
                        ),
                      ),

                      const SizedBox(height: 5),

                      Text(
                        str(article['title']),
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(
                          color: adaptiveText(context),
                          fontSize: 14,
                          fontWeight: FontWeight.w700,
                          height: 1.4,
                        ),
                      ),

                      const SizedBox(height: 8),

                      Wrap(
                        spacing: 10,
                        runSpacing: 6,
                        children: [
                          articleStat(
                            Icons.thumb_up_alt_outlined,
                            number(article['likes']),
                          ),

                          articleStat(
                            Icons.chat_bubble_outline,
                            number(article['comment_count']),
                          ),

                          if (article.containsKey(
                            'bookmark_count',
                          ))
                            articleStat(
                              Icons.bookmark_border,
                              number(
                                article['bookmark_count'],
                              ),
                            ),
                        ],
                      ),
                    ],
                  ),
                ),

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

  // Berita terpopuler
  Widget trendingSection(List<Json>? articles) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: panelDecoration(),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          sectionTitle(
            'Berita Terpopuler',
            Icons.local_fire_department_rounded,
          ),

          const SizedBox(height: 10),

          Text(
            'Peringkat berita berdasarkan interaksi pembaca.',
            style: TextStyle(
              color: adaptiveMuted(context),
              fontSize: 13,
            ),
          ),

          const SizedBox(height: 18),

          if (articles == null)
            emptyMessage(
              'Data trending belum dapat dimuat.',
            )
          else if (articles.isEmpty)
            emptyMessage(
              'Belum ada berita populer.',
            )
          else
            ...List.generate(
              articles.take(5).length,
              (i) => articleTile(
                articles[i],
                rank: i + 1,
              ),
            ),
        ],
      ),
    );
  }

  // Berita terbaru
  Widget latestSection(List<Json> articles) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: panelDecoration(),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          sectionTitle(
            'Berita Terbaru',
            Icons.newspaper_rounded,
          ),

          const SizedBox(height: 10),

          Text(
            'Artikel terbaru yang diterbitkan pada NewsHub.',
            style: TextStyle(
              color: adaptiveMuted(context),
              fontSize: 13,
            ),
          ),

          const SizedBox(height: 18),

          if (articles.isEmpty)
            emptyMessage('Belum ada berita.')
          else
            ...articles.take(5).map(
              (article) => articleTile(article),
            ),

          const SizedBox(height: 8),

          Align(
            alignment: Alignment.centerRight,
            child: TextButton.icon(
              onPressed: () => openManagement(
                'articles',
                'Kelola Berita',
              ),
              icon: const Icon(
                Icons.arrow_forward_rounded,
              ),
              label: const Text(
                'Lihat Semua Berita',
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget emptyMessage(String message) {
    return Padding(
      padding: const EdgeInsets.all(24),
      child: Center(
        child: Column(
          children: [
            Icon(
              Icons.inbox_outlined,
              color: adaptiveMuted(context),
              size: 42,
            ),

            const SizedBox(height: 12),

            Text(
              message,
              textAlign: TextAlign.center,
              style: TextStyle(
                color: adaptiveMuted(context),
              ),
            ),
          ],
        ),
      ),
    );
  }

  // Layout responsif
  Widget responsivePanels(
    Widget first,
    Widget second,
  ) {
    return LayoutBuilder(
      builder: (context, constraints) {
        if (constraints.maxWidth >= 900) {
          return Row(
            crossAxisAlignment:
                CrossAxisAlignment.start,
            children: [
              Expanded(child: first),

              const SizedBox(width: 16),

              Expanded(child: second),
            ],
          );
        }

        return Column(
          children: [
            first,

            const SizedBox(height: 16),

            second,
          ],
        );
      },
    );
  }

  // Footer dashboard
  Widget footer() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(18),
      decoration: panelDecoration(),
      child: Column(
        children: [
          Icon(
            Icons.admin_panel_settings_outlined,
            color: adaptiveBlue(context),
            size: 28,
          ),

          const SizedBox(height: 8),

          Text(
            'NewsHub Admin Dashboard',
            style: TextStyle(
              color: adaptiveText(context),
              fontWeight: FontWeight.bold,
            ),
          ),

          const SizedBox(height: 5),

          Text(
            'Sistem Informasi Portal Berita',
            style: TextStyle(
              color: adaptiveMuted(context),
              fontSize: 12,
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<Json>(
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

        final data = s.data!['stats'] as Map;

        final articles =
            s.data!['articles'] as List<Json>;

        final trending =
            s.data!['trending'] as List<Json>?;

        return RefreshIndicator(
          onRefresh: refresh,
          child: ListView(
            physics:
                const AlwaysScrollableScrollPhysics(),
            padding: const EdgeInsets.all(20),
            children: [
              Center(
                child: ConstrainedBox(
                  constraints: const BoxConstraints(
                    maxWidth: 1250,
                  ),
                  child: Column(
                    crossAxisAlignment:
                        CrossAxisAlignment.start,
                    children: [
                      header(),

                      const SizedBox(height: 26),

                      sectionTitle(
                        'Ringkasan Portal',
                        Icons.analytics_outlined,
                        trailing: IconButton(
                          tooltip: 'Muat ulang',
                          onPressed: refresh,
                          icon: Icon(
                            Icons.refresh_rounded,
                            color: adaptiveBlue(context),
                          ),
                        ),
                      ),

                      const SizedBox(height: 16),

                      statistics(data),

                      const SizedBox(height: 24),

                      responsivePanels(
                        statisticsChart(data),
                        interactionSummary(data),
                      ),

                      const SizedBox(height: 26),

                      sectionTitle(
                        'Akses Cepat',
                        Icons.flash_on_rounded,
                      ),

                      const SizedBox(height: 16),

                      quickActions(),

                      const SizedBox(height: 26),

                      responsivePanels(
                        trendingSection(trending),
                        latestSection(articles),
                      ),

                      const SizedBox(height: 24),

                      footer(),

                      const SizedBox(height: 20),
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
// HALAMAN PENGELOLAAN DATA
// ==========================================

class ManagePage extends StatefulWidget {
  final String type;

  const ManagePage(
    this.type, {
    super.key,
  });

  @override
  State<ManagePage> createState() =>
      _ManagePageState();
}

class _ManagePageState extends State<ManagePage> {
  late Future<List<Json>> future;

  bool busy = false;

  bool get news => widget.type == 'articles';

  bool get cats => widget.type == 'categories';

  bool get moderation =>
      widget.type == 'moderation';

  String get label => news
      ? 'Berita'
      : cats
          ? 'Kategori'
          : moderation
              ? 'Komentar'
              : 'Member';

  @override
  void initState() {
    super.initState();
    reload();
  }

  void reload() {
    future = api.list(widget.type);
  }

  // Tambah dan edit data
  Future<void> edit([Json? row]) async {
    if (news) {
      final changed = await Navigator.push<bool>(
        context,
        MaterialPageRoute(
          builder: (_) => ArticleEditor(row: row),
        ),
      );

      if (changed == true && mounted) {
        setState(reload);
      }

      return;
    }

    if (!cats) return;

    final value = await showDialog<String>(
      context: context,
      builder: (_) => NameDialog(
        initial: str(row?['name']),
        title: row == null
            ? 'Kategori baru'
            : 'Edit kategori',
      ),
    );

    if (value == null || !mounted) return;

    setState(() => busy = true);

    try {
      await api.request(
        row == null ? 'POST' : 'PUT',
        'categories',
        id: row == null
            ? null
            : number(row['id']),
        body: {'name': value},
      );

      if (mounted) {
        notice(context, 'Kategori disimpan');
        setState(reload);
      }
    } catch (e) {
      if (mounted) {
        notice(context, e);
      }
    } finally {
      if (mounted) {
        setState(() => busy = false);
      }
    }
  }

  // Hapus data
  Future<void> remove(Json row) async {
    if (!await confirm(
          context,
          'Hapus $label?',
          'Data terkait dapat ikut terhapus. Lanjutkan?',
        ) ||
        !mounted) {
      return;
    }

    setState(() => busy = true);

    try {
      await api.request(
        'DELETE',
        moderation
            ? 'comments'
            : widget.type,
        id: number(row['id']),
      );

      if (mounted) {
        notice(context, 'Data dihapus');
        setState(reload);
      }
    } catch (e) {
      if (mounted) {
        notice(context, e);
      }
    } finally {
      if (mounted) {
        setState(() => busy = false);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        // Header pengelolaan
        Padding(
          padding: const EdgeInsets.all(16),
          child: Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment:
                      CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Kelola $label',
                      style: TextStyle(
                        fontSize: 25,
                        fontWeight: FontWeight.w800,
                        color: adaptiveText(context),
                      ),
                    ),

                    const SizedBox(height: 4),

                    Text(
                      'Pengelolaan data NewsHub',
                      style: TextStyle(
                        fontSize: 13,
                        color: adaptiveMuted(context),
                      ),
                    ),
                  ],
                ),
              ),

              IconButton(
                tooltip: 'Muat ulang',
                onPressed: busy
                    ? null
                    : () => setState(reload),
                icon: Icon(
                  Icons.refresh,
                  color: adaptiveBlue(context),
                ),
              ),

              if (news || cats)
                FilledButton.icon(
                  onPressed: busy
                      ? null
                      : () => edit(),
                  icon: const Icon(Icons.add),
                  label: const Text('Tambah'),
                ),
            ],
          ),
        ),

        Expanded(
          child: FutureBuilder<List<Json>>(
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

              // Jika data kosong
              if (s.data!.isEmpty) {
                return Center(
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(
                        Icons.folder_open_outlined,
                        size: 64,
                        color: adaptiveMuted(context),
                      ),

                      const SizedBox(height: 16),

                      Text(
                        'Belum ada data.',
                        style: TextStyle(
                          fontSize: 16,
                          color: adaptiveText(context),
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ],
                  ),
                );
              }

              // Daftar data
              return ListView.builder(
                padding: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 8,
                ),
                itemCount: s.data!.length,
                itemBuilder: (c, i) {
                  final row = s.data![i];

                  return Container(
                    margin: const EdgeInsets.only(
                      bottom: 12,
                    ),
                    decoration: BoxDecoration(
                      color: adaptiveSurface(context),
                      borderRadius:
                          BorderRadius.circular(18),
                      border: Border.all(
                        color: adminBorder(context),
                      ),
                    ),
                    child: ListTile(
                      contentPadding:
                          const EdgeInsets.symmetric(
                        horizontal: 16,
                        vertical: 10,
                      ),

                      // Membuka detail berita
                      onTap: news
                          ? () => Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (_) =>
                                      BasicDetail(
                                    number(row['id']),
                                  ),
                                ),
                              )
                          : null,

                      // Ikon data
                      leading: Container(
                        padding:
                            const EdgeInsets.all(12),
                        decoration: BoxDecoration(
                          color:
                              adaptiveSoftBlue(context),
                          borderRadius:
                              BorderRadius.circular(12),
                        ),
                        child: Icon(
                          news
                              ? Icons.article_outlined
                              : cats
                                  ? Icons.category_outlined
                                  : moderation
                                      ? Icons.chat_outlined
                                      : Icons.person_outline,
                          color: adaptiveBlue(context),
                        ),
                      ),

                      // Judul data
                      title: Text(
                        str(
                          news
                              ? row['title']
                              : row['name'],
                        ),
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(
                          color: adaptiveText(context),
                          fontWeight: FontWeight.w700,
                        ),
                      ),

                      // Keterangan data
                      subtitle: Padding(
                        padding:
                            const EdgeInsets.only(top: 5),
                        child: Text(
                          str(
                            news
                                ? row['category']
                                : moderation
                                    ? '${row['title']}\n${row['comment']}'
                                    : row['email'],
                          ),
                          maxLines: 3,
                          overflow: TextOverflow.ellipsis,
                          style: TextStyle(
                            color: adaptiveMuted(context),
                            fontSize: 13,
                          ),
                        ),
                      ),

                      // Menu edit dan hapus
                      trailing: PopupMenuButton<String>(
                        enabled: !busy,
                        color: adaptiveSurface(context),
                        icon: Icon(
                          Icons.more_vert,
                          color: adaptiveMuted(context),
                        ),
                        shape: RoundedRectangleBorder(
                          borderRadius:
                              BorderRadius.circular(16),
                        ),
                        onSelected: (v) {
                          if (v == 'edit') {
                            edit(row);
                          } else {
                            remove(row);
                          }
                        },
                        itemBuilder: (_) => [
                          if (news || cats)
                            PopupMenuItem(
                              value: 'edit',
                              child: Row(
                                children: [
                                  Icon(
                                    Icons.edit_outlined,
                                    color:
                                        adaptiveBlue(context),
                                    size: 20,
                                  ),

                                  const SizedBox(width: 12),

                                  Text(
                                    'Edit',
                                    style: TextStyle(
                                      color:
                                          adaptiveText(context),
                                    ),
                                  ),
                                ],
                              ),
                            ),

                          PopupMenuItem(
                            value: 'delete',
                            child: Row(
                              children: [
                                Icon(
                                  Icons.delete_outline,
                                  color: isDarkMode(context)
                                      ? Colors.redAccent
                                      : Colors.red.shade600,
                                  size: 20,
                                ),

                                const SizedBox(width: 12),

                                Text(
                                  'Hapus',
                                  style: TextStyle(
                                    color: isDarkMode(context)
                                        ? Colors.redAccent
                                        : Colors.red.shade600,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                  );
                },
              );
            },
          ),
        ),
      ],
    );
  }
}

// ==========================================
// DIALOG TAMBAH DAN EDIT KATEGORI
// ==========================================

class NameDialog extends StatefulWidget {
  final String initial, title;

  const NameDialog({
    super.key,
    required this.initial,
    required this.title,
  });

  @override
  State<NameDialog> createState() =>
      _NameDialogState();
}

class _NameDialogState extends State<NameDialog> {
  late final ctrl = TextEditingController(
    text: widget.initial,
  );

  @override
  void dispose() {
    ctrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      backgroundColor: adaptiveSurface(context),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(24),
      ),
      icon: Icon(
        Icons.category_outlined,
        color: adaptiveBlue(context),
        size: 38,
      ),
      title: Text(
        widget.title,
        style: TextStyle(
          color: adaptiveText(context),
          fontWeight: FontWeight.bold,
        ),
      ),
      content: TextField(
        controller: ctrl,
        maxLength: 60,
        style: TextStyle(
          color: adaptiveText(context),
        ),
        cursorColor: adaptiveBlue(context),
        decoration: adminInput(
          context,
          'Nama kategori',
          icon: Icons.category_outlined,
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context),
          style: TextButton.styleFrom(
            foregroundColor: adaptiveBlue(context),
          ),
          child: const Text('Batal'),
        ),

        FilledButton(
          onPressed: () => Navigator.pop(
            context,
            ctrl.text,
          ),
          child: const Text('Simpan'),
        ),
      ],
    );
  }
}

// ==========================================
// HALAMAN TAMBAH DAN EDIT BERITA
// ==========================================

class ArticleEditor extends StatefulWidget {
  final Json? row;

  const ArticleEditor({
    super.key,
    this.row,
  });

  @override
  State<ArticleEditor> createState() =>
      _ArticleEditorState();
}

class _ArticleEditorState
    extends State<ArticleEditor> {
  final form = GlobalKey<FormState>();

  late final title = TextEditingController(
    text: str(widget.row?['title']),
  );

  late final content = TextEditingController(
    text: str(widget.row?['content']),
  );

  late final image = TextEditingController(
    text: str(widget.row?['image_url']),
  );

  final extraImages = <TextEditingController>[];
  final removedImages = <TextEditingController>[];
  late Future<List<Json>> cats;

  Future<List<Json>> loadData() async {
    final rows = await api.list('categories');
    if (widget.row != null) {
      final article = await api.detail(number(widget.row!['id']));
      if (!article.containsKey('images')) {
        throw Exception('API foto tambahan belum tersedia. Periksa news.php.');
      }
      if (mounted) {
        title.text = str(article['title']);
        content.text = str(article['content']);
        image.text = str(article['image_url']);
        category = number(article['category_id']);
        removedImages.addAll(extraImages);
        extraImages.clear();
        for (final url in api.articleImages(article)) {
          if (url != image.text.trim()) {
            extraImages.add(TextEditingController(text: url));
          }
        }
      }
    }
    return rows;
  }

  String? validateImage(String? value) {
    final url = (value ?? '').trim();
    if (url.isEmpty) return null;
    final uri = Uri.tryParse(url);
    if (url.length > 500 || uri == null || uri.host.isEmpty ||
        !['http', 'https'].contains(uri.scheme)) {
      return 'Masukkan URL HTTP/HTTPS yang valid (maksimal 500 karakter)';
    }
    return null;
  }

  List<String> get allImages => [image.text, ...extraImages.map((c) => c.text)]
      .map((s) => s.trim())
      .where((s) => s.isNotEmpty && validateImage(s) == null)
      .toSet().toList();

  Widget photoField(TextEditingController controller, String label) {
    return TextFormField(
      controller: controller,
      enabled: !busy,
      maxLength: 500,
      keyboardType: TextInputType.url,
      decoration: adminInput(context, label, icon: Icons.image_outlined),
      style: TextStyle(color: adaptiveText(context)),
      validator: validateImage,
      onChanged: (_) => setState(() {}),
    );
  }

  Widget photoSection() {
    final images = allImages;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        photoField(image, 'URL foto utama (opsional)'),
        for (final controller in extraImages)
          Padding(
            key: ObjectKey(controller),
            padding: const EdgeInsets.only(top: 12),
            child: Row(children: [
              Expanded(child: photoField(controller, 'URL foto tambahan')),
              IconButton(
                tooltip: 'Hapus foto',
                icon: const Icon(Icons.delete_outline, color: Colors.redAccent),
                onPressed: busy ? null : () => setState(() {
                  extraImages.remove(controller);
                  removedImages.add(controller);
                }),
              ),
            ]),
          ),
        OutlinedButton.icon(
          onPressed: busy ? null : () => setState(() {
            extraImages.add(TextEditingController());
          }),
          icon: const Icon(Icons.add_photo_alternate_outlined),
          label: const Text('Tambah Foto'),
        ),
        const SizedBox(height: 16),
        Text('Preview slide - ${images.length} foto',
          style: TextStyle(color: adaptiveText(context), fontWeight: FontWeight.bold)),
        const SizedBox(height: 10),
        ArticleImageSlider(key: ValueKey(images.join('|')), images: images),
      ],
    );
  }

  int? category;

  bool busy = false;

  @override
  void initState() {
    super.initState();

    category = widget.row == null
        ? null
        : number(widget.row!['category_id']);

    cats = loadData();
  }

  @override
  void dispose() {
    title.dispose();
    content.dispose();
    image.dispose();
    for (final c in [...extraImages, ...removedImages]) { c.dispose(); }

    super.dispose();
  }

  // Menyimpan berita
  Future<void> save() async {
    if (busy || !form.currentState!.validate()) return;

    setState(() => busy = true);

    try {
      await api.request(
        widget.row == null ? 'POST' : 'PUT',
        'articles',
        id: widget.row == null
            ? null
            : number(widget.row!['id']),
        body: {
          'title': title.text,
          'content': content.text,
          'image_url': image.text.trim(),
          'images': api.cleanImages(extraImages.map((c) => c.text).toList(), image.text),
          'category_id': category,
        },
      );

      if (mounted) {
        Navigator.pop(context, true);
      }
    } catch (e) {
      if (mounted) {
        notice(context, e);
      }
    } finally {
      if (mounted) {
        setState(() => busy = false);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor:
          Theme.of(context).scaffoldBackgroundColor,

      appBar: AppBar(
        title: Text(
          widget.row == null
              ? 'Tulis berita'
              : 'Edit berita',
          style: const TextStyle(
            fontWeight: FontWeight.bold,
          ),
        ),
      ),

      body: FutureBuilder<List<Json>>(
        future: cats,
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
              () => setState(
                () => cats = loadData(),
              ),
            );
          }

          final rows = s.data!;

          final selected = rows.any(
            (r) => number(r['id']) == category,
          )
              ? category
              : null;

          return Form(
            key: form,
            child: ListView(
              padding: const EdgeInsets.all(20),
              children: [
                Center(
                  child: ConstrainedBox(
                    constraints: const BoxConstraints(
                      maxWidth: 850,
                    ),
                    child: Container(
                      width: double.infinity,
                      padding:
                          const EdgeInsets.all(24),
                      decoration: BoxDecoration(
                        color: adaptiveSurface(context),
                        borderRadius:
                            BorderRadius.circular(24),
                        border: Border.all(
                          color: adminBorder(context),
                        ),
                      ),
                      child: Column(
                        crossAxisAlignment:
                            CrossAxisAlignment.stretch,
                        children: [
                          // Header ruang redaksi
                          Row(
                            children: [
                              Container(
                                padding:
                                    const EdgeInsets.all(12),
                                decoration: BoxDecoration(
                                  color:
                                      adaptiveSoftBlue(context),
                                  borderRadius:
                                      BorderRadius.circular(14),
                                ),
                                child: Icon(
                                  Icons.edit_note_rounded,
                                  color: adaptiveBlue(context),
                                  size: 32,
                                ),
                              ),

                              const SizedBox(width: 14),

                              Expanded(
                                child: Text(
                                  'Ruang redaksi',
                                  style: TextStyle(
                                    fontSize: 28,
                                    fontWeight: FontWeight.bold,
                                    color:
                                        adaptiveText(context),
                                  ),
                                ),
                              ),
                            ],
                          ),

                          const SizedBox(height: 10),

                          Text(
                            'Lengkapi informasi berita sebelum diterbitkan.',
                            style: TextStyle(
                              color: adaptiveMuted(context),
                              height: 1.5,
                            ),
                          ),

                          const SizedBox(height: 24),

                          // Input judul berita
                          TextFormField(
                            controller: title,
                            maxLength: 180,
                            style: TextStyle(
                              color: adaptiveText(context),
                            ),
                            cursorColor:
                                adaptiveBlue(context),
                            decoration: adminInput(
                              context,
                              'Judul berita',
                              icon: Icons.title,
                            ),
                            validator: (v) =>
                                (v ?? '').trim().length < 5
                                    ? 'Minimal 5 karakter'
                                    : null,
                          ),

                          const SizedBox(height: 12),

                          // Pilihan kategori
                          DropdownButtonFormField<int>(
                            value: selected,
                            isExpanded: true,
                            dropdownColor:
                                adaptiveSurface(context),
                            iconEnabledColor:
                                adaptiveBlue(context),
                            style: TextStyle(
                              color: adaptiveText(context),
                              fontSize: 15,
                            ),
                            decoration: adminInput(
                              context,
                              'Kategori',
                              icon: Icons.category_outlined,
                            ),
                            items: rows.map(
                              (r) => DropdownMenuItem(
                                value: number(r['id']),
                                child: Text(
                                  str(r['name']),
                                  style: TextStyle(
                                    color:
                                        adaptiveText(context),
                                  ),
                                ),
                              ),
                            ).toList(),
                            onChanged: busy
                                ? null
                                : (v) => setState(
                                      () => category = v,
                                    ),
                            validator: (v) => v == null
                                ? 'Pilih kategori'
                                : null,
                          ),

                          const SizedBox(height: 16),

                          // MODIFIKASI 9 - MULTIPLE IMAGE SLIDER
                          photoSection(),
                          const SizedBox(height: 20),

                          // Input isi berita
                          TextFormField(
                            controller: content,
                            minLines: 8,
                            maxLines: 15,
                            maxLength: 20000,
                            style: TextStyle(
                              color: adaptiveText(context),
                              height: 1.6,
                            ),
                            cursorColor:
                                adaptiveBlue(context),
                            decoration: adminInput(
                              context,
                              'Isi berita',
                              alignLabel: true,
                            ),
                            validator: (v) =>
                                (v ?? '').trim().length < 20
                                    ? 'Minimal 20 karakter'
                                    : null,
                          ),

                          const SizedBox(height: 20),

                          // Tombol simpan berita
                          FilledButton.icon(
                            onPressed: busy ? null : save,
                            style: FilledButton.styleFrom(
                              backgroundColor: blue,
                              foregroundColor: Colors.white,
                              minimumSize:
                                  const Size(0, 52),
                              shape: RoundedRectangleBorder(
                                borderRadius:
                                    BorderRadius.circular(14),
                              ),
                            ),
                            icon: busy
                                ? const SizedBox.square(
                                    dimension: 20,
                                    child:
                                        CircularProgressIndicator(
                                      strokeWidth: 2,
                                      color: Colors.white,
                                    ),
                                  )
                                : const Icon(Icons.publish),
                            label: Text(
                              busy
                                  ? 'Menyimpan...'
                                  : 'Simpan dan terbitkan',
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}