import 'package:flutter/material.dart';
import 'api.dart';
import 'ui.dart';
import 'reader.dart';

class InteractiveDetail extends StatefulWidget {
  final int id;
  final Future<bool> Function() login;

  const InteractiveDetail(
    this.id, {
    super.key,
    required this.login,
  });

  @override
  State<InteractiveDetail> createState() =>
      _InteractiveDetailState();
}

class _InteractiveDetailState
    extends State<InteractiveDetail> {
  final comment = TextEditingController();

  late Future<List<dynamic>> future;

  bool busy = false;

  @override
  void initState() {
    super.initState();
    reload();
  }

  @override
  void dispose() {
    comment.dispose();
    super.dispose();
  }

  // Memuat detail berita dan komentar
  void reload() {
    future = Future.wait([
      api.detail(widget.id),
      api.list('comments', id: widget.id),
    ]);
  }

  // Proses interaksi pengguna
  Future<void> action(
    String method,
    String endpoint, {
    int? id,
    Json? body,
  }) async {
    if (!api.member) {
      if (api.admin) {
        notice(
          context,
          'Interaksi hanya tersedia untuk member.',
        );
        return;
      }

      final ok = await showDialog<bool>(
        context: context,

        builder: (d) => AlertDialog(
          backgroundColor: adaptiveSurface(d),

          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(24),
          ),

          icon: Icon(
            Icons.person_add_alt_1_rounded,
            color: adaptiveBlue(d),
            size: 42,
          ),

          title: Text(
            'Gabung dengan NewsHub',

            style: TextStyle(
              color: adaptiveText(d),
              fontWeight: FontWeight.bold,
            ),
          ),

          content: Text(
            'Masuk atau daftar untuk berinteraksi dengan berita.',

            textAlign: TextAlign.center,

            style: TextStyle(
              color: adaptiveMuted(d),
              height: 1.5,
            ),
          ),

          actions: [
            TextButton(
              onPressed: () => Navigator.pop(d, false),

              style: TextButton.styleFrom(
                foregroundColor: adaptiveBlue(d),
              ),

              child: const Text('Nanti'),
            ),

            FilledButton(
              onPressed: () => Navigator.pop(d, true),
              child: const Text('Masuk / Daftar'),
            ),
          ],
        ),
      );

      if (ok == true && mounted) {
        await widget.login();

        if (mounted) {
          setState(reload);
        }
      }

      // Tekan aksi lagi setelah login
      return;
    }

    if (!mounted) return;

    setState(() => busy = true);

    try {
      await api.request(
        method,
        endpoint,
        id: id ?? widget.id,
        body: body,
      );

      if (mounted) {
        if (endpoint == 'comments' && method == 'POST') {
          comment.clear();
        }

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

  // Warna border adaptif
  Color borderColor(BuildContext context) {
    return isDarkMode(context)
        ? const Color(0xFF334155)
        : const Color(0xFFE2E8F0);
  }

  // Komponen tombol Like dan Dislike
  Widget reactionChip({
    required String label,
    required IconData icon,
    required bool selected,
    required VoidCallback onTap,
  }) {
    return FilterChip(
      label: Text(label),

      avatar: Icon(
        icon,
        size: 18,

        color: selected
            ? Colors.white
            : adaptiveBlue(context),
      ),

      selected: selected,
      showCheckmark: false,

      backgroundColor: adaptiveSurface(context),
      selectedColor: blue,

      labelStyle: TextStyle(
        color: selected
            ? Colors.white
            : adaptiveText(context),

        fontWeight: FontWeight.w600,
      ),

      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(24),
      ),

      side: BorderSide(
        color: selected
            ? blue
            : borderColor(context),
      ),

      padding: const EdgeInsets.symmetric(
        horizontal: 10,
        vertical: 8,
      ),

      onSelected: busy
          ? null
          : (_) => onTap(),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor:
          Theme.of(context).scaffoldBackgroundColor,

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

          final reaction = str(a['my_reaction']);
          final saved = a['bookmarked'] == true;

          return ListView(
            padding: const EdgeInsets.all(20),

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
                      // Kartu detail artikel
                      Container(
                        width: double.infinity,
                        padding: const EdgeInsets.all(22),

                        decoration: BoxDecoration(
                          color: adaptiveSurface(context),

                          borderRadius:
                              BorderRadius.circular(24),

                          border: Border.all(
                            color: borderColor(context),
                          ),
                        ),

                        child: Column(
                          crossAxisAlignment:
                              CrossAxisAlignment.start,

                          children: [
                            ArticleBody(a),

                            // Tombol interaksi berita
                            Wrap(
                              spacing: 8,
                              runSpacing: 8,

                              children: [
                                // Tombol Like
                                reactionChip(
                                  label:
                                      '${a['likes'] ?? 0} Like',

                                  icon:
                                      Icons.thumb_up_alt_outlined,

                                  selected:
                                      reaction == 'like',

                                  onTap: () {
                                    action(
                                      'PUT',
                                      'reactions',

                                      body: {
                                        'reaction_type':
                                            reaction == 'like'
                                                ? 'none'
                                                : 'like',
                                      },
                                    );
                                  },
                                ),

                                // Tombol Dislike
                                reactionChip(
                                  label:
                                      '${a['dislikes'] ?? 0} Dislike',

                                  icon:
                                      Icons.thumb_down_alt_outlined,

                                  selected:
                                      reaction == 'dislike',

                                  onTap: () {
                                    action(
                                      'PUT',
                                      'reactions',

                                      body: {
                                        'reaction_type':
                                            reaction == 'dislike'
                                                ? 'none'
                                                : 'dislike',
                                      },
                                    );
                                  },
                                ),

                                // Tombol Bookmark
                                ActionChip(
                                  avatar: Icon(
                                    saved
                                        ? Icons.bookmark_rounded
                                        : Icons.bookmark_border,

                                    color: saved
                                        ? Colors.white
                                        : adaptiveBlue(context),
                                  ),

                                  label: Text(
                                    saved
                                        ? 'Tersimpan'
                                        : 'Simpan',
                                  ),

                                  backgroundColor: saved
                                      ? blue
                                      : adaptiveSurface(context),

                                  labelStyle: TextStyle(
                                    color: saved
                                        ? Colors.white
                                        : adaptiveText(context),

                                    fontWeight: FontWeight.w600,
                                  ),

                                  shape: RoundedRectangleBorder(
                                    borderRadius:
                                        BorderRadius.circular(24),
                                  ),

                                  side: BorderSide(
                                    color: saved
                                        ? blue
                                        : borderColor(context),
                                  ),

                                  padding:
                                      const EdgeInsets.symmetric(
                                    horizontal: 10,
                                    vertical: 8,
                                  ),

                                  onPressed: busy
                                      ? null
                                      : () => action(
                                            saved
                                                ? 'DELETE'
                                                : 'PUT',
                                            'bookmarks',
                                          ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),

                      const SizedBox(height: 24),

                      // Bagian diskusi dan komentar
                      Container(
                        width: double.infinity,
                        padding: const EdgeInsets.all(22),

                        decoration: BoxDecoration(
                          color: adaptiveSurface(context),

                          borderRadius:
                              BorderRadius.circular(24),

                          border: Border.all(
                            color: borderColor(context),
                          ),
                        ),

                        child: Column(
                          crossAxisAlignment:
                              CrossAxisAlignment.start,

                          children: [
                            // Judul diskusi
                            Row(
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
                                    Icons.forum_outlined,
                                    color: adaptiveBlue(context),
                                    size: 23,
                                  ),
                                ),

                                const SizedBox(width: 12),

                                Expanded(
                                  child: Text(
                                    'Diskusi (${comments.length})',

                                    style: TextStyle(
                                      fontSize: 23,
                                      fontWeight: FontWeight.w800,
                                      color: adaptiveText(context),
                                    ),
                                  ),
                                ),
                              ],
                            ),

                            const SizedBox(height: 20),

                            // Kolom komentar khusus Member
                            if (api.member) ...[
                              TextField(
                                controller: comment,
                                maxLength: 1000,
                                maxLines: 3,

                                style: TextStyle(
                                  color: adaptiveText(context),
                                ),

                                cursorColor:
                                    adaptiveBlue(context),

                                decoration: InputDecoration(
                                  hintText:
                                      'Tulis komentar Anda...',

                                  hintStyle: TextStyle(
                                    color:
                                        adaptiveMuted(context),
                                  ),

                                  counterStyle: TextStyle(
                                    color:
                                        adaptiveMuted(context),
                                  ),

                                  filled: true,

                                  fillColor: isDarkMode(context)
                                      ? const Color(0xFF111827)
                                      : paper,

                                  border: OutlineInputBorder(
                                    borderRadius:
                                        BorderRadius.circular(16),

                                    borderSide: BorderSide(
                                      color: borderColor(context),
                                    ),
                                  ),

                                  enabledBorder:
                                      OutlineInputBorder(
                                    borderRadius:
                                        BorderRadius.circular(16),

                                    borderSide: BorderSide(
                                      color: borderColor(context),
                                    ),
                                  ),

                                  focusedBorder:
                                      OutlineInputBorder(
                                    borderRadius:
                                        BorderRadius.circular(16),

                                    borderSide: BorderSide(
                                      color:
                                          adaptiveBlue(context),

                                      width: 1.5,
                                    ),
                                  ),
                                ),
                              ),

                              const SizedBox(height: 8),

                              // Tombol kirim komentar
                              Align(
                                alignment: Alignment.centerRight,

                                child: FilledButton.icon(
                                  onPressed: busy
                                      ? null
                                      : () {
                                          if (comment.text
                                              .trim()
                                              .isEmpty) {
                                            notice(
                                              context,
                                              'Komentar tidak boleh kosong',
                                            );
                                            return;
                                          }

                                          action(
                                            'POST',
                                            'comments',

                                            body: {
                                              'comment':
                                                  comment.text,
                                            },
                                          );
                                        },

                                  icon: const Icon(
                                    Icons.send_rounded,
                                  ),

                                  label: const Text('Kirim'),
                                ),
                              ),

                              const SizedBox(height: 16),
                            ] else if (!api.admin) ...[
                              // Guest harus login
                              OutlinedButton.icon(
                                onPressed: busy
                                    ? null
                                    : () => action(
                                          'POST',
                                          'comments',
                                        ),

                                style: OutlinedButton.styleFrom(
                                  foregroundColor:
                                      adaptiveBlue(context),

                                  side: BorderSide(
                                    color: adaptiveBlue(context),
                                  ),
                                ),

                                icon: const Icon(Icons.login),

                                label: const Text(
                                  'Masuk untuk berkomentar',
                                ),
                              ),

                              const SizedBox(height: 16),
                            ],

                            Divider(
                              color: borderColor(context),
                            ),

                            const SizedBox(height: 12),

                            // Tampilan jika belum ada komentar
                            if (comments.isEmpty)
                              Container(
                                width: double.infinity,

                                padding:
                                    const EdgeInsets.all(24),

                                child: Column(
                                  children: [
                                    Icon(
                                      Icons.chat_bubble_outline,
                                      color:
                                          adaptiveMuted(context),
                                      size: 40,
                                    ),

                                    const SizedBox(height: 12),

                                    Text(
                                      'Belum ada komentar.',

                                      style: TextStyle(
                                        color:
                                            adaptiveText(context),

                                        fontWeight:
                                            FontWeight.w600,
                                      ),
                                    ),

                                    const SizedBox(height: 6),

                                    Text(
                                      'Jadilah yang pertama memberikan komentar.',

                                      textAlign: TextAlign.center,

                                      style: TextStyle(
                                        color:
                                            adaptiveMuted(context),

                                        fontSize: 13,
                                      ),
                                    ),
                                  ],
                                ),
                              ),

                            // Daftar komentar
                            ...comments.map(
                              (m) => Container(
                                margin: const EdgeInsets.only(
                                  bottom: 12,
                                ),

                                decoration: BoxDecoration(
                                  color: isDarkMode(context)
                                      ? const Color(0xFF111827)
                                      : paper,

                                  borderRadius:
                                      BorderRadius.circular(16),

                                  border: Border.all(
                                    color: borderColor(context),
                                  ),
                                ),

                                child: ListTile(
                                  contentPadding:
                                      const EdgeInsets.all(14),

                                  // Avatar pengguna
                                  leading: CircleAvatar(
                                    backgroundColor:
                                        adaptiveSoftBlue(context),

                                    child: Icon(
                                      Icons.person_outline,

                                      color:
                                          adaptiveBlue(context),
                                    ),
                                  ),

                                  // Nama pengguna
                                  title: Text(
                                    str(m['name']),

                                    style: TextStyle(
                                      fontWeight:
                                          FontWeight.bold,

                                      color:
                                          adaptiveText(context),
                                    ),
                                  ),

                                  // Isi dan tanggal komentar
                                  subtitle: Padding(
                                    padding:
                                        const EdgeInsets.only(
                                      top: 6,
                                    ),

                                    child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,

                                      children: [
                                        Text(
                                          str(m['comment']),

                                          style: TextStyle(
                                            color:
                                                adaptiveText(context),

                                            height: 1.5,
                                          ),
                                        ),

                                        const SizedBox(height: 8),

                                        Text(
                                          str(m['created_at']),

                                          style: TextStyle(
                                            color:
                                                adaptiveMuted(context),

                                            fontSize: 11,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),

                                  // Hapus komentar milik sendiri
                                  trailing: api.member &&
                                          number(m['user_id']) ==
                                              number(api.user?['id'])
                                      ? IconButton(
                                          tooltip:
                                              'Hapus komentar',

                                          icon: Icon(
                                            Icons.delete_outline,

                                            color: isDarkMode(context)
                                                ? Colors.redAccent
                                                : Colors.red.shade600,
                                          ),

                                          onPressed: busy
                                              ? null
                                              : () async {
                                                  if (await confirm(
                                                        context,
                                                        'Hapus komentar?',
                                                        'Komentar Anda akan dihapus.',
                                                      ) &&
                                                      mounted) {
                                                    await action(
                                                      'DELETE',
                                                      'comments',

                                                      id: number(
                                                        m['id'],
                                                      ),
                                                    );
                                                  }
                                                },
                                        )
                                      : null,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),

                      const SizedBox(height: 24),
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