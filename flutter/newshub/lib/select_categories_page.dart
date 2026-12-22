import 'package:flutter/material.dart';
import 'api.dart';
import 'main.dart';
import 'ui.dart';

class SelectCategoriesPage extends StatefulWidget {
  const SelectCategoriesPage({super.key});

  @override
  State<SelectCategoriesPage> createState() =>
      _SelectCategoriesPageState();
}

class _SelectCategoriesPageState
    extends State<SelectCategoriesPage> {
  final Set<int> selectedIds = <int>{};

  late Future<List<Json>> categoriesFuture;
  bool saving = false;
  bool showValidationError = false;

  @override
  void initState() {
    super.initState();
    categoriesFuture = loadCategories();
  }

  Future<List<Json>> loadCategories() async {
    final categories = await api.getCategories();

    if (api.member) {
      try {
        final savedIds = await api.getUserCategoryIds();
        final validIds = categories
            .map((e) => number(e['id']))
            .toSet();

        selectedIds.addAll(
          savedIds.where(validIds.contains),
        );
      } catch (_) {
        // Biarkan onboarding tetap berjalan jika preferensi lama gagal diambil
      }
    }

    return categories;
  }

  void retry() {
    setState(() {
      categoriesFuture = loadCategories();
    });
  }

  IconData categoryIcon(String name) {
    switch (name.toLowerCase()) {
      case 'gaya hidup':
      case 'pola hidup':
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

  void goToDashboard() {
    Navigator.of(context).pushReplacement(
      MaterialPageRoute(
        builder: (_) => const Hub(),
      ),
    );
  }

  Future<void> savePreferences() async {
    if (saving) return;

    if (selectedIds.isEmpty) {
      setState(() => showValidationError = true);
      notice(context, 'Pilih minimal 1 kategori');
      return;
    }

    setState(() {
      saving = true;
      showValidationError = false;
    });

    try {
      await api.saveUserCategories(selectedIds.toList());

      if (!mounted) return;

      notice(
        context,
        'Preferensi kategori berhasil disimpan',
      );

      goToDashboard();
    } catch (e) {
      if (mounted) notice(context, e);
    } finally {
      if (mounted) {
        setState(() => saving = false);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final borderColor = isDarkMode(context)
        ? const Color(0xFF334155)
        : const Color(0xFFE2E8F0);

    return PopScope(
      canPop: !saving,
      child: Scaffold(
        backgroundColor:
            Theme.of(context).scaffoldBackgroundColor,
        body: SafeArea(
          child: Center(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(24),
              child: ConstrainedBox(
                constraints: const BoxConstraints(
                  maxWidth: 520,
                ),
                child: Column(
                  crossAxisAlignment:
                      CrossAxisAlignment.stretch,
                  children: [
                    // Header onboarding
                    Container(
                      padding: const EdgeInsets.all(24),
                      decoration: BoxDecoration(
                        borderRadius:
                            BorderRadius.circular(28),
                        gradient: const LinearGradient(
                          colors: [ink, blue],
                          begin: Alignment.topLeft,
                          end: Alignment.bottomRight,
                        ),
                      ),
                      child: const Column(
                        crossAxisAlignment:
                            CrossAxisAlignment.start,
                        children: [
                          Icon(
                            Icons.tune_rounded,
                            size: 40,
                            color: Colors.white,
                          ),
                          SizedBox(height: 18),
                          Text(
                            'Kategori yang Diminati',
                            style: TextStyle(
                              fontSize: 28,
                              fontWeight: FontWeight.w900,
                              color: Colors.white,
                              letterSpacing: -0.8,
                            ),
                          ),
                          SizedBox(height: 8),
                          Text(
                            'Pilih topik favorit Anda agar berita di Beranda disesuaikan dengan minat Anda.',
                            style: TextStyle(
                              color: Colors.white70,
                              fontSize: 14,
                              height: 1.5,
                            ),
                          ),
                        ],
                      ),
                    ),

                    const SizedBox(height: 24),

                    FutureBuilder<List<Json>>(
                      future: categoriesFuture,
                      builder: (context, snapshot) {
                        if (snapshot.connectionState !=
                            ConnectionState.done) {
                          return const Padding(
                            padding: EdgeInsets.symmetric(
                              vertical: 48,
                            ),
                            child: Center(
                              child:
                                  CircularProgressIndicator(),
                            ),
                          );
                        }

                        if (snapshot.hasError) {
                          return LoadError(
                            snapshot.error!,
                            retry,
                          );
                        }

                        final categories =
                            snapshot.data ?? <Json>[];

                        if (categories.isEmpty) {
                          return Card(
                            color: adaptiveSurface(context),
                            child: Padding(
                              padding:
                                  const EdgeInsets.all(24),
                              child: Column(
                                children: [
                                  Icon(
                                    Icons.category_outlined,
                                    size: 44,
                                    color: adaptiveBlue(
                                      context,
                                    ),
                                  ),
                                  const SizedBox(height: 12),
                                  Text(
                                    'Belum ada kategori tersedia',
                                    style: TextStyle(
                                      fontSize: 16,
                                      fontWeight:
                                          FontWeight.bold,
                                      color: adaptiveText(
                                        context,
                                      ),
                                    ),
                                  ),
                                  const SizedBox(height: 16),
                                  FilledButton(
                                    onPressed: goToDashboard,
                                    child: const Text(
                                      'Lanjut ke Beranda',
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          );
                        }

                        return Column(
                          crossAxisAlignment:
                              CrossAxisAlignment.stretch,
                          children: [
                            // Ringkasan jumlah pilihan
                            Row(
                              children: [
                                Text(
                                  'Pilih topik berita',
                                  style: TextStyle(
                                    fontSize: 18,
                                    fontWeight:
                                        FontWeight.w800,
                                    color: adaptiveText(
                                      context,
                                    ),
                                  ),
                                ),
                                const Spacer(),
                                Container(
                                  padding: const EdgeInsets
                                      .symmetric(
                                    horizontal: 12,
                                    vertical: 6,
                                  ),
                                  decoration: BoxDecoration(
                                    color: selectedIds
                                            .isEmpty
                                        ? adaptiveSurface(
                                            context,
                                          )
                                        : adaptiveSoftBlue(
                                            context,
                                          ),
                                    borderRadius:
                                        BorderRadius
                                            .circular(20),
                                    border: Border.all(
                                      color: selectedIds
                                              .isEmpty
                                          ? borderColor
                                          : adaptiveBlue(
                                              context,
                                            ),
                                    ),
                                  ),
                                  child: Text(
                                    selectedIds.isEmpty
                                        ? 'Min. 1 dipilih'
                                        : '${selectedIds.length} dipilih',
                                    style: TextStyle(
                                      fontSize: 12,
                                      fontWeight:
                                          FontWeight.w700,
                                      color: selectedIds
                                              .isEmpty
                                          ? adaptiveMuted(
                                              context,
                                            )
                                          : adaptiveBlue(
                                              context,
                                            ),
                                    ),
                                  ),
                                ),
                              ],
                            ),

                            const SizedBox(height: 16),

                            // Daftar kategori menggunakan FilterChip
                            Card(
                              color: adaptiveSurface(context),
                              child: Padding(
                                padding:
                                    const EdgeInsets.all(20),
                                child: Wrap(
                                  spacing: 10,
                                  runSpacing: 12,
                                  children: categories.map((cat) {
                                    final id =
                                        number(cat['id']);
                                    final name =
                                        str(cat['name']);
                                    final isSelected =
                                        selectedIds
                                            .contains(id);

                                    return FilterChip(
                                      avatar: isSelected
                                          ? null
                                          : Icon(
                                              categoryIcon(
                                                name,
                                              ),
                                              size: 18,
                                              color:
                                                  adaptiveBlue(
                                                context,
                                              ),
                                            ),
                                      label: Text(name),
                                      selected: isSelected,
                                      showCheckmark: true,
                                      checkmarkColor:
                                          Colors.white,
                                      selectedColor: blue,
                                      backgroundColor:
                                          adaptiveSurface(
                                        context,
                                      ),
                                      labelStyle: TextStyle(
                                        color: isSelected
                                            ? Colors.white
                                            : adaptiveText(
                                                context,
                                              ),
                                        fontWeight:
                                            FontWeight.w600,
                                        fontSize: 14,
                                      ),
                                      shape:
                                          RoundedRectangleBorder(
                                        borderRadius:
                                            BorderRadius
                                                .circular(30),
                                      ),
                                      side: BorderSide(
                                        color: isSelected
                                            ? blue
                                            : borderColor,
                                      ),
                                      padding:
                                          const EdgeInsets
                                              .symmetric(
                                        horizontal: 12,
                                        vertical: 10,
                                      ),
                                      onSelected: saving
                                          ? null
                                          : (selected) {
                                              setState(() {
                                                if (selected) {
                                                  selectedIds
                                                      .add(id);
                                                  showValidationError =
                                                      false;
                                                } else {
                                                  selectedIds
                                                      .remove(
                                                    id,
                                                  );
                                                }
                                              });
                                            },
                                    );
                                  }).toList(),
                                ),
                              ),
                            ),

                            if (showValidationError &&
                                selectedIds.isEmpty) ...[
                              const SizedBox(height: 10),
                              const Row(
                                children: [
                                  Icon(
                                    Icons
                                        .error_outline_rounded,
                                    color: Colors.redAccent,
                                    size: 18,
                                  ),
                                  SizedBox(width: 8),
                                  Expanded(
                                    child: Text(
                                      'Pilih minimal 1 kategori untuk melanjutkan.',
                                      style: TextStyle(
                                        color:
                                            Colors.redAccent,
                                        fontSize: 13,
                                        fontWeight:
                                            FontWeight.w500,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ],

                            const SizedBox(height: 24),

                            // Tombol simpan preferensi
                            FilledButton(
                              onPressed: saving
                                  ? null
                                  : savePreferences,
                              style: FilledButton.styleFrom(
                                backgroundColor: blue,
                                foregroundColor: Colors.white,
                                minimumSize:
                                    const Size(0, 50),
                                shape: RoundedRectangleBorder(
                                  borderRadius:
                                      BorderRadius.circular(
                                    14,
                                  ),
                                ),
                              ),
                              child: saving
                                  ? const SizedBox.square(
                                      dimension: 22,
                                      child:
                                          CircularProgressIndicator(
                                        strokeWidth: 2,
                                        color: Colors.white,
                                      ),
                                    )
                                  : const Text(
                                      'Simpan & Lanjut',
                                    ),
                            ),

                            const SizedBox(height: 8),

                            // Tombol Lewati opsional
                            TextButton(
                              onPressed: saving
                                  ? null
                                  : goToDashboard,
                              style: TextButton.styleFrom(
                                foregroundColor:
                                    adaptiveMuted(context),
                              ),
                              child: const Text('Lewati'),
                            ),
                          ],
                        );
                      },
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
