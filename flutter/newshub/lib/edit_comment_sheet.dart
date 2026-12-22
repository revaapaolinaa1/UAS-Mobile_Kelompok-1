import 'package:flutter/material.dart';
import 'api.dart';
import 'app_typography.dart';
import 'ui.dart';

/// Menampilkan bottom sheet untuk mengedit komentar milik pengguna saat ini.
///
/// Mengembalikan [Json] data komentar yang telah diperbarui jika berhasil,
/// atau `null` jika dibatalkan.
Future<Json?> showEditCommentSheet(
  BuildContext context, {
  required int commentId,
  required String initialComment,
}) {
  return showModalBottomSheet<Json>(
    context: context,
    isScrollControlled: true,
    useSafeArea: true,
    backgroundColor: Colors.transparent,
    builder: (_) => _EditCommentSheet(
      commentId: commentId,
      initialComment: initialComment,
    ),
  );
}

class _EditCommentSheet extends StatefulWidget {
  final int commentId;
  final String initialComment;

  const _EditCommentSheet({
    required this.commentId,
    required this.initialComment,
  });

  @override
  State<_EditCommentSheet> createState() =>
      _EditCommentSheetState();
}

class _EditCommentSheetState extends State<_EditCommentSheet> {
  late final TextEditingController controller;
  bool saving = false;
  String? errorText;

  @override
  void initState() {
    super.initState();
    controller = TextEditingController(
      text: widget.initialComment,
    );
  }

  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }

  bool get hasChanges {
    return controller.text.trim() !=
        widget.initialComment.trim();
  }

  Future<void> save() async {
    if (saving) return;

    final trimmed = controller.text.trim();

    if (trimmed.isEmpty) {
      setState(() {
        errorText = 'Komentar tidak boleh kosong.';
      });
      return;
    }

    if (trimmed.length > 1000) {
      setState(() {
        errorText = 'Komentar maksimal 1000 karakter.';
      });
      return;
    }

    if (!hasChanges) {
      Navigator.pop(context);
      return;
    }

    FocusScope.of(context).unfocus();

    setState(() {
      saving = true;
      errorText = null;
    });

    try {
      final updated = await api.editComment(
        widget.commentId,
        trimmed,
      );

      if (!mounted) return;

      Navigator.pop(context, updated);
    } catch (e) {
      if (!mounted) return;

      setState(() {
        saving = false;
        errorText = '$e'.replaceFirst('Exception: ', '');
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final textTheme = AppTypography.of(context);
    final dark = isDarkMode(context);
    final borderColor = dark
        ? const Color(0xFF334155)
        : const Color(0xFFE2E8F0);
    final bottomInset = MediaQuery.viewInsetsOf(context).bottom;

    return PopScope(
      canPop: !saving,
      child: Padding(
        padding: EdgeInsets.only(bottom: bottomInset),
        child: Container(
          decoration: BoxDecoration(
            color: adaptiveSurface(context),
            borderRadius: const BorderRadius.vertical(
              top: Radius.circular(24),
            ),
            border: Border.all(color: borderColor),
          ),
          padding: const EdgeInsets.fromLTRB(20, 12, 20, 20),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              // Handle drag
              Center(
                child: Container(
                  width: 40,
                  height: 4,
                  decoration: BoxDecoration(
                    color: borderColor,
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
              ),

              const SizedBox(height: 14),

              // Header
              Row(
                children: [
                  Container(
                    padding: const EdgeInsets.all(8),
                    decoration: BoxDecoration(
                      color: adaptiveSoftBlue(context),
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Icon(
                      Icons.edit_outlined,
                      size: 18,
                      color: adaptiveBlue(context),
                    ),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Text(
                      'Edit Komentar',
                      style: textTheme.titleMedium?.copyWith(
                        color: adaptiveText(context),
                      ),
                    ),
                  ),
                  IconButton(
                    tooltip: 'Tutup',
                    onPressed: saving
                        ? null
                        : () => Navigator.pop(context),
                    icon: Icon(
                      Icons.close_rounded,
                      color: adaptiveMuted(context),
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 12),

              // Kolom edit komentar
              TextField(
                controller: controller,
                enabled: !saving,
                autofocus: true,
                minLines: 3,
                maxLines: 6,
                maxLength: 1000,
                style: textTheme.bodyMedium?.copyWith(
                  color: adaptiveText(context),
                ),
                cursorColor: adaptiveBlue(context),
                onChanged: (_) {
                  if (errorText != null) {
                    setState(() => errorText = null);
                  } else {
                    setState(() {});
                  }
                },
                decoration: InputDecoration(
                  hintText: 'Tulis perubahan komentar Anda...',
                  hintStyle: textTheme.bodyMedium?.copyWith(
                    color: adaptiveMuted(context),
                  ),
                  filled: true,
                  fillColor: dark
                      ? const Color(0xFF111827)
                      : paper,
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(16),
                    borderSide: BorderSide(color: borderColor),
                  ),
                  enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(16),
                    borderSide: BorderSide(color: borderColor),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(16),
                    borderSide: BorderSide(
                      color: adaptiveBlue(context),
                      width: 1.6,
                    ),
                  ),
                ),
              ),

              // Pesan validasi / error API
              if (errorText != null) ...[
                const SizedBox(height: 6),
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Icon(
                      Icons.error_outline_rounded,
                      size: 16,
                      color: Colors.redAccent,
                    ),
                    const SizedBox(width: 6),
                    Expanded(
                      child: Text(
                        errorText!,
                        style: textTheme.bodySmall?.copyWith(
                          color: Colors.redAccent,
                        ),
                      ),
                    ),
                  ],
                ),
              ],

              const SizedBox(height: 16),

              // Tombol Batal & Simpan
              Row(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  TextButton(
                    onPressed: saving
                        ? null
                        : () => Navigator.pop(context),
                    style: TextButton.styleFrom(
                      foregroundColor: adaptiveMuted(context),
                    ),
                    child: const Text('Batal'),
                  ),
                  const SizedBox(width: 10),
                  FilledButton(
                    onPressed:
                        saving || !hasChanges ? null : save,
                    style: FilledButton.styleFrom(
                      backgroundColor: blue,
                      foregroundColor: Colors.white,
                      minimumSize: const Size(120, 46),
                    ),
                    child: saving
                        ? const SizedBox.square(
                            dimension: 18,
                            child: CircularProgressIndicator(
                              strokeWidth: 2,
                              color: Colors.white,
                            ),
                          )
                        : const Text('Simpan'),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

