import 'package:flutter/material.dart';
import 'api.dart';
import 'app_typography.dart';
import 'author_profile_page.dart';
import 'edit_comment_sheet.dart';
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
  final commentFocus = FocusNode();
  final scrollController = ScrollController();

  Json? articleData;
  List<Json> comments = [];
  Set<int> likedComments = {};
  final Set<int> expandedReplies = {};

  bool loading = true;
  bool busy = false;
  Object? loadError;

  int? replyingTo;
  String replyingName = '';

  @override
  void initState() {
    super.initState();
    loadData();
  }

  @override
  void dispose() {
    comment.dispose();
    commentFocus.dispose();
    scrollController.dispose();
    super.dispose();
  }

  // Memuat data tanpa menghilangkan halaman
  Future<void> loadData() async {
    try {
      final data = await Future.wait<dynamic>([
        api.detail(widget.id),
        api.getComments(widget.id),
        if (api.member)
          api.getLikedComments()
        else
          Future.value(<int>{}),
      ]);

      if (!mounted) return;

      setState(() {
        articleData = data[0] as Json;
        comments = data[1] as List<Json>;
        likedComments = data[2] as Set<int>;
        loading = false;
        loadError = null;
      });
    } catch (e) {
      if (!mounted) return;

      setState(() {
        loading = false;
        loadError = e;
      });

      if (articleData != null) {
        notice(context, e);
      }
    }
  }

  // Memeriksa hak akses pengguna
  Future<bool> checkMember() async {
    if (api.member) return true;

    if (api.admin) {
      notice(
        context,
        'Interaksi hanya tersedia untuk member.',
      );
      return false;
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
        await loadData();
      }
    }

    return false;
  }

  // Interaksi tanpa reload seluruh halaman
  Future<void> action(
    String method,
    String endpoint, {
    int? id,
    Json? body,
  }) async {
    if (busy) return;
    if (!await checkMember()) return;
    if (!mounted || busy) return;

    setState(() => busy = true);

    try {
      await api.request(
        method,
        endpoint,
        id: id ?? widget.id,
        body: body,
      );

      if (!mounted) return;

      if (endpoint == 'comments' && method == 'POST') {
        comment.clear();
        replyingTo = null;
        replyingName = '';
        commentFocus.unfocus();
      }

      await loadData();
    } catch (e) {
      if (mounted) notice(context, e);
    } finally {
      if (mounted) {
        setState(() => busy = false);
      }
    }
  }

  // Memilih komentar yang akan dibalas
  Future<void> startReply(Json m, int rootId) async {
    if (busy) return;
    if (!await checkMember()) return;
    if (!mounted || busy) return;

    setState(() {
      replyingTo = number(m['id']);
      replyingName = str(m['name']);
      expandedReplies.add(rootId);
    });

    commentFocus.requestFocus();
  }

  // Membatalkan balasan
  void cancelReply() {
    setState(() {
      replyingTo = null;
      replyingName = '';
    });
  }

  // Mengirim komentar atau balasan
  Future<void> sendComment() async {
    final text = comment.text.trim();

    if (text.isEmpty) {
      notice(context, 'Komentar tidak boleh kosong');
      return;
    }

    await action(
      'POST',
      'comments',
      body: {
        'comment': text,
        if (replyingTo != null)
          'parent_id': replyingTo,
      },
    );
  }

  // Mengedit komentar milik pengguna tanpa mengubah posisi scroll
  Future<void> editComment(Json m) async {
    if (busy) return;
    if (!await checkMember()) return;
    if (!mounted) return;

    final id = number(m['id']);

    final updated = await showEditCommentSheet(
      context,
      commentId: id,
      initialComment: str(m['comment']),
    );

    if (updated == null || !mounted) return;

    final index = comments.indexWhere(
      (item) => number(item['id']) == id,
    );

    if (index != -1) {
      setState(() {
        comments[index]['comment'] = str(updated['comment']);
        comments[index]['edited_at'] = updated['edited_at'];
      });
    }

    notice(context, 'Komentar diperbarui');
  }

  // MODIFIKASI 7:
  // Like dan unlike tanpa berpindah posisi scroll
  Future<void> toggleCommentLike(
    int commentId,
  ) async {
    if (busy) return;
    if (!await checkMember()) return;
    if (!mounted || busy) return;

    final index = comments.indexWhere(
      (m) => number(m['id']) == commentId,
    );

    if (index == -1) return;

    final liked = likedComments.contains(commentId);
    final oldCount = number(
      comments[index]['like_count'],
    );

    // Mengubah ikon dan jumlah like secara langsung
    setState(() {
      busy = true;

      if (liked) {
        likedComments.remove(commentId);

        comments[index]['like_count'] =
            oldCount > 0 ? oldCount - 1 : 0;
      } else {
        likedComments.add(commentId);

        comments[index]['like_count'] =
            oldCount + 1;
      }
    });

    try {
      // Menyimpan perubahan ke database
      if (liked) {
        await api.unlikeComment(commentId);
      } else {
        await api.likeComment(commentId);
      }
    } catch (e) {
      // Mengembalikan kondisi jika API gagal
      if (mounted) {
        setState(() {
          if (liked) {
            likedComments.add(commentId);
          } else {
            likedComments.remove(commentId);
          }

          comments[index]['like_count'] = oldCount;
        });

        notice(context, e);
      }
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

  // Tombol Like dan Dislike berita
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
        color: selected ? blue : borderColor(context),
      ),
      padding: const EdgeInsets.symmetric(
        horizontal: 10,
        vertical: 8,
      ),
      onSelected: busy ? null : (_) => onTap(),
    );
  }

  // Mengambil seluruh balasan dalam satu diskusi
  List<Json> getReplies(int parentId) {
    final result = <Json>[];
    final visited = <int>{parentId};

    void collect(int id) {
      final children = comments
          .where((m) => number(m['parent_id']) == id)
          .toList();

      children.sort(
        (a, b) =>
            number(a['id']).compareTo(number(b['id'])),
      );

      for (final child in children) {
        final childId = number(child['id']);

        if (visited.add(childId)) {
          result.add(child);
          collect(childId);
        }
      }
    }

    collect(parentId);
    return result;
  }

  // Tampilan komentar seperti Instagram
  Widget commentTile(
    Json m, {
    required int rootId,
    bool isReply = false,
  }) {
    final id = number(m['id']);
    final liked = likedComments.contains(id);
    final likeCount = number(m['like_count']);

    final ownComment = api.member &&
        number(m['user_id']) == number(api.user?['id']);

    String parentName = '';

    if (isReply) {
      for (final item in comments) {
        if (number(item['id']) ==
            number(m['parent_id'])) {
          parentName = str(item['name']);
          break;
        }
      }
    }

    return Padding(
      key: ValueKey('comment-$id'),
      padding: EdgeInsets.only(
        top: 12,
        bottom: 8,
        left: isReply ? 30 : 0,
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Avatar pengguna
          CircleAvatar(
            radius: isReply ? 15 : 20,
            backgroundColor: adaptiveSoftBlue(context),
            child: Icon(
              Icons.person_outline,
              size: isReply ? 18 : 23,
              color: adaptiveBlue(context),
            ),
          ),

          const SizedBox(width: 10),

          Expanded(
            child: Column(
              crossAxisAlignment:
                  CrossAxisAlignment.start,
              children: [
                // Nama pengguna
                Text(
                  str(m['name']),
                  style: TextStyle(
                    color: adaptiveText(context),
                    fontWeight: FontWeight.bold,
                    fontSize: 13,
                  ),
                ),

                const SizedBox(height: 5),

                // Mention dan isi komentar
                Text.rich(
                  TextSpan(
                    style: TextStyle(
                      color: adaptiveText(context),
                      fontSize: 14,
                      height: 1.5,
                    ),
                    children: [
                      if (parentName.isNotEmpty)
                        TextSpan(
                          text: '@$parentName ',
                          style: TextStyle(
                            color: adaptiveBlue(context),
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      TextSpan(
                        text: str(m['comment']),
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 5),

                // Tanggal, Balas, dan Hapus
                Wrap(
                  spacing: 14,
                  runSpacing: 4,
                  crossAxisAlignment:
                      WrapCrossAlignment.center,
                  children: [
                    Text(
                      str(m['created_at']),
                      style: AppTypography.of(context).labelSmall?.copyWith(
                        color: adaptiveMuted(context),
                        fontWeight: FontWeight.w400,
                        letterSpacing: 0.1,
                      ),
                    ),

                    if (str(m['edited_at']).isNotEmpty)
                      Text(
                        '(diedit)',
                        style: AppTypography.of(context).labelSmall?.copyWith(
                          color: adaptiveMuted(context),
                          fontWeight: FontWeight.w500,
                          fontStyle: FontStyle.italic,
                          letterSpacing: 0.1,
                        ),
                      ),

                    if (!api.admin)
                      InkWell(
                        onTap: busy
                            ? null
                            : () => startReply(m, rootId),
                        child: Padding(
                          padding:
                              const EdgeInsets.symmetric(
                            vertical: 5,
                          ),
                          child: Text(
                            'Balas',
                            style: TextStyle(
                              color: adaptiveMuted(context),
                              fontSize: 12,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ),

                    if (ownComment)
                      InkWell(
                        onTap: busy
                            ? null
                            : () => editComment(m),
                        child: Padding(
                          padding:
                              const EdgeInsets.symmetric(
                            vertical: 5,
                          ),
                          child: Text(
                            'Edit',
                            style: AppTypography.of(context)
                                .labelMedium
                                ?.copyWith(
                                  color: adaptiveBlue(context),
                                ),
                          ),
                        ),
                      ),

                    if (ownComment)
                      InkWell(
                        onTap: busy
                            ? null
                            : () async {
                                final ok = await confirm(
                                  context,
                                  'Hapus komentar?',
                                  'Komentar dan balasannya akan dihapus.',
                                );

                                if (ok && mounted) {
                                  await action(
                                    'DELETE',
                                    'comments',
                                    id: id,
                                  );
                                }
                              },
                        child: const Text(
                          'Hapus',
                          style: TextStyle(
                            color: Colors.redAccent,
                            fontSize: 11,
                          ),
                        ),
                      ),
                  ],
                ),
              ],
            ),
          ),

          // Ikon love kecil seperti TikTok
          Column(
            children: [
              IconButton(
                tooltip: liked
                    ? 'Batalkan suka'
                    : 'Sukai komentar',
                onPressed: busy || api.admin
                    ? null
                    : () => toggleCommentLike(id),
                padding: EdgeInsets.zero,
                constraints: const BoxConstraints(
                  minWidth: 36,
                  minHeight: 36,
                ),
                icon: AnimatedSwitcher(
                  duration:
                      const Duration(milliseconds: 180),
                  transitionBuilder: (child, animation) {
                    return ScaleTransition(
                      scale: animation,
                      child: child,
                    );
                  },
                  child: Icon(
                    liked
                        ? Icons.favorite_rounded
                        : Icons.favorite_border_rounded,
                    key: ValueKey(liked),
                    size: 19,
                    color: liked
                        ? Colors.redAccent
                        : adaptiveMuted(context),
                  ),
                ),
              ),

              // Jumlah like komentar
              Text(
                '$likeCount',
                style: TextStyle(
                  color: adaptiveMuted(context),
                  fontSize: 11,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  // Lihat dan sembunyikan balasan
  Widget commentThread(Json m) {
    final id = number(m['id']);
    final replies = getReplies(id);
    final expanded = expandedReplies.contains(id);

    return Column(
      key: ValueKey('thread-$id'),
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        commentTile(
          m,
          rootId: id,
        ),

        if (replies.isNotEmpty)
          Padding(
            padding: const EdgeInsets.only(left: 50),
            child: TextButton(
              onPressed: () {
                setState(() {
                  if (expanded) {
                    expandedReplies.remove(id);
                  } else {
                    expandedReplies.add(id);
                  }
                });
              },
              child: Text(
                expanded
                    ? '— Sembunyikan balasan'
                    : '— Lihat ${replies.length} balasan',
                style: TextStyle(
                  color: adaptiveBlue(context),
                  fontSize: 12,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          ),

        if (expanded)
          ...replies.map(
            (r) => commentTile(
              r,
              rootId: id,
              isReply: true,
            ),
          ),

        Divider(
          color: borderColor(context),
          height: 18,
        ),
      ],
    );
  }

  // Tampilan detail berita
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
                builder: (_) => InteractiveDetail(
                  articleId,
                  login: widget.login,
                ),
              ),
            );
          },
        ),
      ),
    );
  }

  Widget articleCard(Json a) {
    final reaction = str(a['my_reaction']);
    final saved = a['bookmarked'] == true;

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(22),
      decoration: BoxDecoration(
        color: adaptiveSurface(context),
        borderRadius: BorderRadius.circular(24),
        border: Border.all(
          color: borderColor(context),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ArticleBody(
            a,
            onAuthorTap: () => openAuthorProfile(
              number(a['author_id']),
            ),
          ),

          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              // Like berita
              reactionChip(
                label: '${a['likes'] ?? 0} Like',
                icon: Icons.thumb_up_alt_outlined,
                selected: reaction == 'like',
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

              // Dislike berita
              reactionChip(
                label: '${a['dislikes'] ?? 0} Dislike',
                icon: Icons.thumb_down_alt_outlined,
                selected: reaction == 'dislike',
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

              // Bookmark berita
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
                  saved ? 'Tersimpan' : 'Simpan',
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
                  borderRadius: BorderRadius.circular(24),
                ),
                side: BorderSide(
                  color: saved
                      ? blue
                      : borderColor(context),
                ),
                padding: const EdgeInsets.symmetric(
                  horizontal: 10,
                  vertical: 8,
                ),
                onPressed: busy
                    ? null
                    : () => action(
                          saved ? 'DELETE' : 'PUT',
                          'bookmarks',
                        ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  // Tampilan kolom komentar
  Widget commentInput() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Indikator membalas komentar
        if (replyingTo != null)
          Container(
            margin: const EdgeInsets.only(bottom: 10),
            padding: const EdgeInsets.symmetric(
              horizontal: 12,
              vertical: 5,
            ),
            decoration: BoxDecoration(
              color: adaptiveSoftBlue(context),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Row(
              children: [
                Icon(
                  Icons.reply_rounded,
                  size: 18,
                  color: adaptiveBlue(context),
                ),

                const SizedBox(width: 8),

                Expanded(
                  child: Text(
                    'Membalas @$replyingName',
                    style: TextStyle(
                      color: adaptiveBlue(context),
                      fontWeight: FontWeight.w600,
                      fontSize: 13,
                    ),
                  ),
                ),

                IconButton(
                  tooltip: 'Batalkan balasan',
                  onPressed: busy ? null : cancelReply,
                  icon: Icon(
                    Icons.close,
                    size: 18,
                    color: adaptiveMuted(context),
                  ),
                ),
              ],
            ),
          ),

        TextField(
          controller: comment,
          focusNode: commentFocus,
          enabled: !busy,
          maxLength: 1000,
          maxLines: 3,
          style: TextStyle(
            color: adaptiveText(context),
          ),
          cursorColor: adaptiveBlue(context),
          decoration: InputDecoration(
            hintText: replyingTo != null
                ? 'Tulis balasan...'
                : 'Tulis komentar Anda...',
            hintStyle: TextStyle(
              color: adaptiveMuted(context),
            ),
            counterStyle: TextStyle(
              color: adaptiveMuted(context),
            ),
            filled: true,
            fillColor: isDarkMode(context)
                ? const Color(0xFF111827)
                : paper,
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(16),
              borderSide: BorderSide(
                color: borderColor(context),
              ),
            ),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(16),
              borderSide: BorderSide(
                color: borderColor(context),
              ),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(16),
              borderSide: BorderSide(
                color: adaptiveBlue(context),
                width: 1.5,
              ),
            ),
          ),
        ),

        const SizedBox(height: 8),

        Align(
          alignment: Alignment.centerRight,
          child: FilledButton.icon(
            onPressed: busy ? null : sendComment,
            icon: const Icon(Icons.send_rounded),
            label: Text(
              replyingTo != null
                  ? 'Kirim Balasan'
                  : 'Kirim',
            ),
          ),
        ),

        const SizedBox(height: 16),
      ],
    );
  }

  // Bagian diskusi dan komentar
  Widget discussionCard() {
    final mainComments = comments
        .where((m) => number(m['parent_id']) == 0)
        .toList();

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(22),
      decoration: BoxDecoration(
        color: adaptiveSurface(context),
        borderRadius: BorderRadius.circular(24),
        border: Border.all(
          color: borderColor(context),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Judul diskusi
          Row(
            children: [
              Container(
                padding: const EdgeInsets.all(10),
                decoration: BoxDecoration(
                  color: adaptiveSoftBlue(context),
                  borderRadius: BorderRadius.circular(12),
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

          // Kolom komentar khusus member
          if (api.member)
            commentInput()
          else if (!api.admin) ...[
            OutlinedButton.icon(
              onPressed: busy
                  ? null
                  : () => checkMember(),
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

          // Jika belum ada komentar
          if (mainComments.isEmpty)
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(24),
              child: Column(
                children: [
                  Icon(
                    Icons.chat_bubble_outline,
                    color: adaptiveMuted(context),
                    size: 40,
                  ),

                  const SizedBox(height: 12),

                  Text(
                    'Belum ada komentar.',
                    style: TextStyle(
                      color: adaptiveText(context),
                      fontWeight: FontWeight.w600,
                    ),
                  ),

                  const SizedBox(height: 6),

                  Text(
                    'Jadilah yang pertama memberikan komentar.',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      color: adaptiveMuted(context),
                      fontSize: 13,
                    ),
                  ),
                ],
              ),
            ),

          // Daftar komentar dan balasan
          ...mainComments.map(
            (m) => commentThread(m),
          ),
        ],
      ),
    );
  }

  // Tampilan utama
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

      // Loading hanya saat pertama membuka berita
      body: loading
          ? const Center(
              child: CircularProgressIndicator(),
            )
          : articleData == null
              ? LoadError(
                  loadError ?? 'Data tidak tersedia',
                  () {
                    setState(() => loading = true);
                    loadData();
                  },
                )
              : ListView(
                  // Mempertahankan posisi scroll
                  controller: scrollController,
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
                            articleCard(articleData!),

                            const SizedBox(height: 24),

                            discussionCard(),

                            const SizedBox(height: 24),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
    );
  }
}