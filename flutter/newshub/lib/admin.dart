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

// DASHBOARD ADMIN
class Dashboard extends StatefulWidget {
  const Dashboard({super.key});

  @override
  State<Dashboard> createState() => _DashboardState();
}

class _DashboardState extends State<Dashboard> {
  late Future<Json> future;

  @override
  void initState() {
    super.initState();
    reload();
  }

  void reload() {
    future = api.request('GET', 'stats');
  }

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<Json>(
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

        final data = s.data!['data'] as Map;

        const keys = [
          'articles',
          'categories',
          'members',
          'comments',
          'reactions',
        ];

        const labels = [
          'Berita',
          'Kategori',
          'Member',
          'Komentar',
          'Reaksi',
        ];

        const icons = [
          Icons.newspaper,
          Icons.category,
          Icons.people,
          Icons.chat_bubble_outline,
          Icons.thumb_up_alt_outlined,
        ];

        return ListView(
          padding: const EdgeInsets.all(20),

          children: [
            // Banner dashboard
            Container(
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
                crossAxisAlignment:
                    CrossAxisAlignment.start,

                children: [
                  const Icon(
                    Icons.dashboard_customize_outlined,
                    color: Colors.white,
                    size: 36,
                  ),

                  const SizedBox(height: 18),

                  const Text(
                    'REDAKSI / CONTROL CENTER',

                    style: TextStyle(
                      color: Colors.white70,
                      letterSpacing: 1.2,
                      fontSize: 12,
                    ),
                  ),

                  const SizedBox(height: 12),

                  Text(
                    'Halo, ${api.user?['name']}',

                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 28,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  const SizedBox(height: 8),

                  const Text(
                    'Kelola konten dan komunitas NewsHub.',

                    style: TextStyle(
                      color: Colors.white70,
                      fontSize: 14,
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 24),

            // Judul ringkasan
            Row(
              children: [
                Expanded(
                  child: Text(
                    'Ringkasan portal',

                    style: TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                      color: adaptiveText(context),
                    ),
                  ),
                ),

                IconButton(
                  tooltip: 'Muat ulang',

                  onPressed: () => setState(reload),

                  icon: Icon(
                    Icons.refresh_rounded,
                    color: adaptiveBlue(context),
                  ),
                ),
              ],
            ),

            const SizedBox(height: 12),

            // Statistik dashboard
            LayoutBuilder(
              builder: (context, constraints) {
                final columns =
                    constraints.maxWidth >= 1000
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
                  mainAxisExtent: 170,

                  children: List.generate(
                    keys.length,

                    (i) => Container(
                      padding: const EdgeInsets.all(16),

                      decoration: BoxDecoration(
                        color: adaptiveSurface(context),

                        borderRadius:
                            BorderRadius.circular(20),

                        border: Border.all(
                          color: adminBorder(context),
                        ),
                      ),

                      child: Column(
                        mainAxisAlignment:
                            MainAxisAlignment.center,

                        crossAxisAlignment:
                            CrossAxisAlignment.start,

                        children: [
                          Container(
                            padding:
                                const EdgeInsets.all(10),

                            decoration: BoxDecoration(
                              color:
                                  adaptiveSoftBlue(context),

                              borderRadius:
                                  BorderRadius.circular(12),
                            ),

                            child: Icon(
                              icons[i],
                              color: adaptiveBlue(context),
                              size: 24,
                            ),
                          ),

                          const SizedBox(height: 12),

                          Text(
                            '${data[keys[i]] ?? 0}',

                            style: TextStyle(
                              fontSize: 28,
                              fontWeight: FontWeight.w900,
                              color: adaptiveText(context),
                            ),
                          ),

                          const SizedBox(height: 4),

                          Text(
                            labels[i],

                            style: TextStyle(
                              color: adaptiveMuted(context),
                              fontSize: 14,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                );
              },
            ),
          ],
        );
      },
    );
  }
}

// HALAMAN PENGELOLAAN DATA
class ManagePage extends StatefulWidget {
  final String type;

  const ManagePage(this.type, {super.key});

  @override
  State<ManagePage> createState() => _ManagePageState();
}

class _ManagePageState extends State<ManagePage> {
  late Future<List<Json>> future;

  bool busy = false;

  bool get news => widget.type == 'articles';
  bool get cats => widget.type == 'categories';
  bool get moderation => widget.type == 'moderation';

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
      if (mounted) notice(context, e);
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
      if (mounted) notice(context, e);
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
                                  builder: (_) => BasicDetail(
                                    number(row['id']),
                                  ),
                                ),
                              )
                          : null,

                      // Ikon data
                      leading: Container(
                        padding: const EdgeInsets.all(12),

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

// DIALOG TAMBAH DAN EDIT KATEGORI
class NameDialog extends StatefulWidget {
  final String initial, title;

  const NameDialog({
    super.key,
    required this.initial,
    required this.title,
  });

  @override
  State<NameDialog> createState() => _NameDialogState();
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

// HALAMAN TAMBAH DAN EDIT BERITA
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

class _ArticleEditorState extends State<ArticleEditor> {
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

  late Future<List<Json>> cats;

  int? category;
  bool busy = false;

  @override
  void initState() {
    super.initState();

    category = widget.row == null
        ? null
        : number(widget.row!['category_id']);

    cats = api.list('categories');
  }

  @override
  void dispose() {
    title.dispose();
    content.dispose();
    image.dispose();
    super.dispose();
  }

  // Menyimpan berita
  Future<void> save() async {
    if (!form.currentState!.validate()) return;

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
          'image_url': image.text,
          'category_id': category,
        },
      );

      if (mounted) {
        Navigator.pop(context, true);
      }
    } catch (e) {
      if (mounted) notice(context, e);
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
                () => cats = api.list('categories'),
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

                      padding: const EdgeInsets.all(24),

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

                            validator: (v) =>
                                v == null
                                    ? 'Pilih kategori'
                                    : null,
                          ),

                          const SizedBox(height: 16),

                          // Input URL gambar
                          TextFormField(
                            controller: image,

                            style: TextStyle(
                              color: adaptiveText(context),
                            ),

                            cursorColor:
                                adaptiveBlue(context),

                            decoration: adminInput(
                              context,
                              'URL gambar HTTPS (opsional)',
                              icon: Icons.image_outlined,
                            ),

                            onChanged: (_) => setState(() {}),
                          ),

                          const SizedBox(height: 16),

                          Text(
                            'Preview gambar',

                            style: TextStyle(
                              fontWeight: FontWeight.w600,
                              color: adaptiveText(context),
                            ),
                          ),

                          const SizedBox(height: 10),

                          // Preview gambar berita
                          ClipRRect(
                            borderRadius:
                                BorderRadius.circular(16),

                            child: NewsImage(
                              image.text,
                              height: 180,
                            ),
                          ),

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
                            onPressed: busy
                                ? null
                                : save,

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