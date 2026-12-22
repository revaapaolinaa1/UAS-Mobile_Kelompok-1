import 'package:flutter/material.dart';
import 'api.dart';
import 'ui.dart';
import 'reader.dart';
import 'auth.dart';
import 'admin.dart';
import 'member.dart';

void main() => runApp(const NewsHub());

class NewsHub extends StatefulWidget {
  const NewsHub({super.key});

  static void toggleTheme(BuildContext context) {
    context
        .findAncestorStateOfType<_NewsHubState>()
        ?.toggleTheme();
  }

  @override
  State<NewsHub> createState() => _NewsHubState();
}

class _NewsHubState extends State<NewsHub> {
  bool isDarkMode = false;

  // Mengubah Light Mode dan Dark Mode
  void toggleTheme() {
    setState(() {
      isDarkMode = !isDarkMode;
    });
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'NewsHub',
themeAnimationDuration: Duration.zero,
      theme: newsTheme,
      darkTheme: newsDarkTheme,
      themeMode: isDarkMode
          ? ThemeMode.dark
          : ThemeMode.light,
      home: Hub(
        isDarkMode: isDarkMode,
        onToggleTheme: toggleTheme,
      ),
    );
  }
}

class Hub extends StatefulWidget {
  final bool? isDarkMode;
  final VoidCallback? onToggleTheme;

  const Hub({
    super.key,
    this.isDarkMode,
    this.onToggleTheme,
  });

  @override
  State<Hub> createState() => _HubState();
}

class _HubState extends State<Hub> {
  int tab = 0;

  void changed() {
    if (mounted) {
      setState(() => tab = 0);
    }
  }

  // Membuka halaman login
  Future<bool> login() async {
    final ok = await Navigator.push<bool>(
      context,
      MaterialPageRoute(
        builder: (_) => const AuthPage(),
      ),
    );

    if (!mounted) return false;

    if (ok == true) {
      changed();
      return true;
    }

    return false;
  }

  // Membuka halaman detail berita
  Future<void> openArticle(BuildContext c, int id) async {
    await Navigator.push(
      c,
      MaterialPageRoute(
        builder: (_) => InteractiveDetail(
          id,
          login: login,
        ),
      ),
    );

    if (mounted) {
      setState(() {});
    }
  }

  @override
  Widget build(BuildContext context) {
    final pages = <Widget>[];
    final destinations = <NavigationDestination>[];

    void add(Widget page, IconData icon, String label) {
      pages.add(page);

      destinations.add(
        NavigationDestination(
          icon: Icon(icon),
          label: label,
        ),
      );
    }

    // Navigasi khusus Admin
    if (api.admin) {
      add(
        const Dashboard(),
        Icons.dashboard_outlined,
        'Dashboard',
      );

      add(
        const ManagePage('articles'),
        Icons.newspaper,
        'Berita',
      );

      add(
        const ManagePage('categories'),
        Icons.category_outlined,
        'Kategori',
      );

      add(
        const ManagePage('moderation'),
        Icons.chat_bubble_outline,
        'Komentar',
      );

      add(
        ProfilePage(changed: changed),
        Icons.person_outline,
        'Profil',
      );
    } else {
      // Navigasi Guest dan Member
      add(
        ReaderPage(
          key: const ValueKey('beranda'),
          openArticle: openArticle,
        ),
        Icons.home_outlined,
        'Beranda',
      );

      add(
        ReaderPage(
          key: const ValueKey('eksplorasi'),
          openArticle: openArticle,
          explore: true,
        ),
        Icons.explore_outlined,
        'Eksplorasi',
      );

      // Halaman berita tersimpan khusus Member
      if (api.member) {
        add(
          ReaderPage(
            key: const ValueKey('tersimpan'),
            openArticle: openArticle,
            saved: true,
          ),
          Icons.bookmark_border,
          'Tersimpan',
        );
      }

      // Halaman profil pengguna
      if (api.user != null) {
        add(
          ProfilePage(changed: changed),
          Icons.person_outline,
          'Profil',
        );
      } else {
        add(
          Center(
            child: FilledButton.icon(
              onPressed: login,
              icon: const Icon(Icons.login),
              label: const Text('Login / Register'),
            ),
          ),
          Icons.login,
          'Masuk',
        );
      }
    }

    final selected = tab >= 0 && tab < pages.length
        ? tab
        : 0;

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'NewsHub.',
          style: TextStyle(
            fontWeight: FontWeight.w900,
            fontSize: 28,
            letterSpacing: -1,
          ),
        ),

        actions: [
          // Pengelolaan Member khusus Admin
          if (api.admin)
            IconButton(
              tooltip: 'Kelola member',
              onPressed: () => Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => Scaffold(
                    appBar: AppBar(
                      title: const Text('Member'),
                    ),
                    body: const ManagePage('members'),
                  ),
                ),
              ),
              icon: const Icon(Icons.people_outline),
            ),

          // Tombol Dark Mode dan Light Mode
          IconButton(
            tooltip: isDarkMode(context)
                ? 'Aktifkan Light Mode'
                : 'Aktifkan Dark Mode',

            onPressed: widget.onToggleTheme ??
                () => NewsHub.toggleTheme(context),

            icon: Icon(
              isDarkMode(context)
                  ? Icons.light_mode_rounded
                  : Icons.dark_mode_rounded,

              color: isDarkMode(context)
                  ? Colors.amber
                  : const Color(0xFF2563EB),
            ),
          ),

          const Padding(
            padding: EdgeInsets.only(right: 18),
            child: Icon(Icons.newspaper_outlined),
          ),
        ],
      ),

      // Menampilkan halaman yang dipilih
      body: pages[selected],

      // Navigasi bagian bawah
      bottomNavigationBar: NavigationBar(
        selectedIndex: selected,

        onDestinationSelected: (i) {
          if (i != selected) {
            setState(() => tab = i);
          }
        },

        destinations: destinations,
      ),
    );
  }
}