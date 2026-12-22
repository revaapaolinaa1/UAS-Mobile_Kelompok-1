import 'package:flutter/material.dart';
import 'api.dart';
import 'select_categories_page.dart';
import 'ui.dart';

class AuthPage extends StatefulWidget {
  const AuthPage({super.key});

  @override
  State<AuthPage> createState() => _AuthPageState();
}

class _AuthPageState extends State<AuthPage> {
  final form = GlobalKey<FormState>();

  final name = TextEditingController();
  final email = TextEditingController();
  final pass = TextEditingController();
  final confirmPass = TextEditingController();

  bool register = false;
  bool busy = false;
  bool hidden = true;
  bool confirmHidden = true;

  @override
  void dispose() {
    name.dispose();
    email.dispose();
    pass.dispose();
    confirmPass.dispose();
    super.dispose();
  }

  // Proses Login dan Register
  Future<void> submit() async {
    if (busy) return;
    if (form.currentState?.validate() != true) return;

    FocusScope.of(context).unfocus();

    setState(() => busy = true);

    try {
      if (register) {
        final res = await api.register(
          name.text.trim(),
          email.text.trim(),
          pass.text,
        );

        if (!mounted) return;

        final hasSession =
            api.token != null && api.user?['id'] != null;

        if (!hasSession &&
            (res['token'] == null || res['user'] == null)) {
          await api.login(
            email.text.trim(),
            pass.text,
          );
        }

        if (!mounted) return;

        notice(
          context,
          'Akun berhasil dibuat. Pilih kategori yang Anda minati.',
        );

        Navigator.pushReplacement(
          context,
          MaterialPageRoute(
            builder: (_) => const SelectCategoriesPage(),
          ),
        );
      } else {
        await api.login(
          email.text.trim(),
          pass.text,
        );

        if (!mounted) return;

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

  // Beralih halaman Login dan Register
  void switchMode() {
    FocusScope.of(context).unfocus();

    form.currentState?.reset();

    setState(() {
      register = !register;
      pass.clear();
      confirmPass.clear();
      hidden = true;
      confirmHidden = true;
    });
  }

  @override
  Widget build(BuildContext context) {
    final passwordMatch =
        confirmPass.text.isNotEmpty &&
        confirmPass.text == pass.text &&
        pass.text.length >= 8;

    return Scaffold(
      backgroundColor:
          Theme.of(context).scaffoldBackgroundColor,

      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(24),

            child: ConstrainedBox(
              constraints: const BoxConstraints(
                maxWidth: 440,
              ),

              child: Form(
                key: form,

                child: Column(
                  crossAxisAlignment:
                      CrossAxisAlignment.stretch,

                  children: [
                    // Banner NewsHub
                    Container(
                      padding: const EdgeInsets.all(25),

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
                            Icons.newspaper_rounded,
                            size: 44,
                            color: Colors.white,
                          ),

                          SizedBox(height: 26),

                          Text(
                            'NewsHub.',

                            style: TextStyle(
                              fontSize: 38,
                              fontWeight: FontWeight.w900,
                              color: Colors.white,
                              letterSpacing: -1.5,
                            ),
                          ),

                          SizedBox(height: 7),

                          Text(
                            'Baca lebih luas. Ceritakan lebih banyak.',

                            style: TextStyle(
                              color: Colors.white70,
                              fontSize: 15,
                            ),
                          ),
                        ],
                      ),
                    ),

                    const SizedBox(height: 30),

                    // Judul Login dan Register
                    Text(
                      register
                          ? 'Buat akun baru'
                          : 'Selamat datang',

                      style: TextStyle(
                        fontSize: 28,
                        fontWeight: FontWeight.w800,
                        color: adaptiveText(context),
                      ),
                    ),

                    const SizedBox(height: 6),

                    Text(
                      register
                          ? 'Mulai perjalanan Anda sebagai pembaca aktif.'
                          : 'Masuk untuk menemukan berita dan berinteraksi dengan berita.',

                      style: TextStyle(
                        color: adaptiveMuted(context),
                        fontSize: 14,
                        height: 1.5,
                      ),
                    ),

                    const SizedBox(height: 22),

                    // Input nama lengkap
                    if (register) ...[
                      TextFormField(
                        controller: name,
                        enabled: !busy,

                        style: TextStyle(
                          color: adaptiveText(context),
                        ),

                        cursorColor: adaptiveBlue(context),

                        decoration: InputDecoration(
                          labelText: 'Nama lengkap',

                          labelStyle: TextStyle(
                            color: adaptiveMuted(context),
                          ),

                          prefixIcon: Icon(
                            Icons.person_outline,
                            color: adaptiveBlue(context),
                          ),

                          filled: true,
                          fillColor: adaptiveSurface(context),
                        ),

                        validator: (s) =>
                            (s ?? '').trim().length < 2
                                ? 'Masukkan nama lengkap'
                                : null,
                      ),

                      const SizedBox(height: 12),
                    ],

                    // Input email
                    TextFormField(
                      controller: email,
                      enabled: !busy,

                      keyboardType:
                          TextInputType.emailAddress,

                      style: TextStyle(
                        color: adaptiveText(context),
                      ),

                      cursorColor: adaptiveBlue(context),

                      decoration: InputDecoration(
                        labelText: 'Email',

                        labelStyle: TextStyle(
                          color: adaptiveMuted(context),
                        ),

                        prefixIcon: Icon(
                          Icons.mail_outline,
                          color: adaptiveBlue(context),
                        ),

                        filled: true,
                        fillColor: adaptiveSurface(context),
                      ),

                      validator: (s) =>
                          !(s ?? '').contains('@')
                              ? 'Masukkan email valid'
                              : null,
                    ),

                    const SizedBox(height: 12),

                    // Input password
                    TextFormField(
                      controller: pass,
                      obscureText: hidden,
                      enabled: !busy,
                      enableSuggestions: false,
                      autocorrect: false,

                      style: TextStyle(
                        color: adaptiveText(context),
                      ),

                      cursorColor: adaptiveBlue(context),

                      decoration: InputDecoration(
                        labelText: 'Password',

                        labelStyle: TextStyle(
                          color: adaptiveMuted(context),
                        ),

                        prefixIcon: Icon(
                          Icons.lock_outline,
                          color: adaptiveBlue(context),
                        ),

                        filled: true,
                        fillColor: adaptiveSurface(context),

                        suffixIcon: IconButton(
                          tooltip: hidden
                              ? 'Tampilkan password'
                              : 'Sembunyikan password',

                          onPressed: () {
                            setState(() {
                              hidden = !hidden;
                            });
                          },

                          icon: Icon(
                            hidden
                                ? Icons.visibility_outlined
                                : Icons.visibility_off_outlined,

                            color: adaptiveMuted(context),
                          ),
                        ),
                      ),

                      onChanged: (_) {
                        setState(() {});
                      },

                      validator: (s) {
                        if (s == null || s.isEmpty) {
                          return 'Password wajib diisi';
                        }

                        if (s.length < 8) {
                          return 'Minimal 8 karakter';
                        }

                        return null;
                      },
                    ),

                    const SizedBox(height: 12),

                    // Input konfirmasi password
                    // Berlaku untuk Login dan Register
                    TextFormField(
                      controller: confirmPass,
                      obscureText: confirmHidden,
                      enabled: !busy,
                      enableSuggestions: false,
                      autocorrect: false,

                      autovalidateMode:
                          AutovalidateMode.onUserInteraction,

                      style: TextStyle(
                        color: adaptiveText(context),
                      ),

                      cursorColor: adaptiveBlue(context),

                      decoration: InputDecoration(
                        labelText: 'Konfirmasi Password',
                        hintText: 'Masukkan ulang password',

                        labelStyle: TextStyle(
                          color: adaptiveMuted(context),
                        ),

                        prefixIcon: Icon(
                          Icons.lock_outline,
                          color: adaptiveBlue(context),
                        ),

                        filled: true,
                        fillColor: adaptiveSurface(context),

                        suffixIcon: IconButton(
                          tooltip: confirmHidden
                              ? 'Tampilkan password'
                              : 'Sembunyikan password',

                          onPressed: () {
                            setState(() {
                              confirmHidden = !confirmHidden;
                            });
                          },

                          icon: Icon(
                            confirmHidden
                                ? Icons.visibility_outlined
                                : Icons.visibility_off_outlined,

                            color: adaptiveMuted(context),
                          ),
                        ),
                      ),

                      onChanged: (_) {
                        setState(() {});
                      },

                      onFieldSubmitted: (_) {
                        if (!busy) submit();
                      },

                      validator: (s) {
                        if (s == null || s.isEmpty) {
                          return 'Konfirmasi password wajib diisi';
                        }

                        if (s != pass.text) {
                          return 'Password tidak sama';
                        }

                        return null;
                      },
                    ),

                    // Indikator validasi password
                    AnimatedSwitcher(
                      duration:
                          const Duration(milliseconds: 250),

                      child: passwordMatch
                          ? const Padding(
                              key: ValueKey('password_match'),

                              padding:
                                  EdgeInsets.only(top: 12),

                              child: Row(
                                children: [
                                  Icon(
                                    Icons.check_circle_outline,
                                    color: Colors.green,
                                    size: 18,
                                  ),

                                  SizedBox(width: 8),

                                  Text(
                                    'Password sudah sesuai',

                                    style: TextStyle(
                                      color: Colors.green,
                                      fontSize: 12,
                                      fontWeight: FontWeight.w500,
                                    ),
                                  ),
                                ],
                              ),
                            )
                          : const SizedBox.shrink(
                              key: ValueKey('password_empty'),
                            ),
                    ),

                    const SizedBox(height: 22),

                    // Tombol Login dan Register
                    FilledButton(
                      onPressed: busy ? null : submit,

                      style: FilledButton.styleFrom(
                        backgroundColor: blue,
                        foregroundColor: Colors.white,

                        minimumSize: const Size(0, 50),

                        shape: RoundedRectangleBorder(
                          borderRadius:
                              BorderRadius.circular(14),
                        ),
                      ),

                      child: busy
                          ? const SizedBox.square(
                              dimension: 22,

                              child: CircularProgressIndicator(
                                strokeWidth: 2,
                                color: Colors.white,
                              ),
                            )
                          : Text(
                              register
                                  ? 'Daftar sekarang'
                                  : 'Masuk',
                            ),
                    ),

                    // Beralih Login dan Register
                    TextButton(
                      onPressed: busy ? null : switchMode,

                      style: TextButton.styleFrom(
                        foregroundColor:
                            adaptiveBlue(context),
                      ),

                      child: Text(
                        register
                            ? 'Sudah punya akun? Masuk'
                            : 'Belum punya akun? Daftar',
                      ),
                    ),

                    const SizedBox(height: 12),

                    // Footer
                    Text(
                      'PROYEK PRAKTIKUM  •  FLUTTER + MYSQL',

                      textAlign: TextAlign.center,

                      style: TextStyle(
                        fontSize: 10,
                        letterSpacing: 1.2,
                        color: adaptiveMuted(context),
                      ),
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

// Halaman profil pengguna
class ProfilePage extends StatefulWidget {
  final VoidCallback changed;

  const ProfilePage({
    super.key,
    required this.changed,
  });

  @override
  State<ProfilePage> createState() =>
      _ProfilePageState();
}

class _ProfilePageState extends State<ProfilePage> {
  bool busy = false;

  // Proses Logout
  Future<void> logout() async {
    if (busy) return;

    setState(() => busy = true);

    try {
      await api.logout();

      if (!mounted) return;

      widget.changed();
    } catch (e) {
      if (mounted) notice(context, e);
    } finally {
      if (mounted) {
        setState(() => busy = false);
      }
    }
  }

  // Edit nama pengguna
  Future<void> edit() async {
    if (busy) return;

    String newName = str(api.user?['name']);

    final value = await showDialog<String>(
      context: context,

      builder: (d) => AlertDialog(
        backgroundColor: adaptiveSurface(d),

        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(24),
        ),

        title: Text(
          'Edit nama',

          style: TextStyle(
            color: adaptiveText(d),
            fontWeight: FontWeight.bold,
          ),
        ),

        content: TextFormField(
          initialValue: newName,

          onChanged: (value) {
            newName = value;
          },

          style: TextStyle(
            color: adaptiveText(d),
          ),

          cursorColor: adaptiveBlue(d),

          decoration: InputDecoration(
            labelText: 'Nama lengkap',

            labelStyle: TextStyle(
              color: adaptiveMuted(d),
            ),

            prefixIcon: Icon(
              Icons.person_outline,
              color: adaptiveBlue(d),
            ),

            filled: true,

            fillColor: isDarkMode(d)
                ? const Color(0xFF111827)
                : paper,
          ),
        ),

        actions: [
          TextButton(
            onPressed: () => Navigator.pop(d),

            style: TextButton.styleFrom(
              foregroundColor: adaptiveBlue(d),
            ),

            child: const Text('Batal'),
          ),

          FilledButton(
            onPressed: () {
              Navigator.pop(d, newName.trim());
            },

            child: const Text('Simpan'),
          ),
        ],
      ),
    );

    if (value == null || !mounted) return;

    // Validasi nama
    if (value.trim().length < 2) {
      notice(context, 'Masukkan nama lengkap yang valid');
      return;
    }

    setState(() => busy = true);

    try {
      final r = await api.request(
        'PUT',
        'profile',
        body: {'name': value.trim()},
      );

      api.user = Map<String, dynamic>.from(
        r['data'] as Map,
      );

      if (mounted) {
        notice(context, 'Profil diperbarui');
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
    return ListView(
      padding: const EdgeInsets.all(24),

      children: [
        // Kartu profil
        Card(
          color: adaptiveSurface(context),

          child: Padding(
            padding: const EdgeInsets.all(28),

            child: Column(
              children: [
                // Foto profil
                CircleAvatar(
                  radius: 38,

                  backgroundColor:
                      adaptiveSoftBlue(context),

                  child: Icon(
                    Icons.person,
                    size: 38,
                    color: adaptiveBlue(context),
                  ),
                ),

                const SizedBox(height: 16),

                // Nama pengguna
                Text(
                  str(api.user?['name']),

                  style: TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                    color: adaptiveText(context),
                  ),
                ),

                const SizedBox(height: 6),

                // Email pengguna
                Text(
                  str(api.user?['email']),

                  style: TextStyle(
                    color: adaptiveMuted(context),
                    fontSize: 14,
                  ),
                ),

                const SizedBox(height: 10),

                // Role pengguna
                Chip(
                  backgroundColor:
                      adaptiveSoftBlue(context),

                  side: BorderSide.none,

                  label: Text(
                    api.role.toUpperCase(),

                    style: TextStyle(
                      color: adaptiveBlue(context),
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),

        const SizedBox(height: 16),

        // Tombol edit profil
        OutlinedButton.icon(
          onPressed: busy ? null : edit,

          style: OutlinedButton.styleFrom(
            foregroundColor: adaptiveBlue(context),

            side: BorderSide(
              color: adaptiveBlue(context),
            ),

            minimumSize: const Size(0, 48),

            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(14),
            ),
          ),

          icon: const Icon(Icons.edit),
          label: const Text('Edit nama'),
        ),

        const SizedBox(height: 10),

        // Tombol Logout
        ElevatedButton.icon(
          onPressed: busy ? null : logout,

          style: ElevatedButton.styleFrom(
            backgroundColor: adaptiveSoftBlue(context),
            foregroundColor: adaptiveBlue(context),
            elevation: 0,

            minimumSize: const Size(0, 48),

            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(14),
            ),
          ),

          icon: const Icon(Icons.logout),
          label: const Text('Keluar'),
        ),
      ],
    );
  }
}