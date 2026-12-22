import 'package:flutter/material.dart';

import 'api.dart';
import 'ui.dart';

class AuthorProfilePage extends StatefulWidget {
  final int authorId;
  final Future<void> Function(int articleId) openArticle;

  const AuthorProfilePage({
    super.key,
    required this.authorId,
    required this.openArticle,
  });

  @override
  State<AuthorProfilePage> createState() => _AuthorProfilePageState();
}

class _AuthorProfilePageState extends State<AuthorProfilePage> {
  late Future<Json> future;

  Color borderColor(BuildContext context) {
    return isDarkMode(context)
        ? const Color(0xFF334155)
        : const Color(0xFFE2E8F0);
  }

  @override
  void initState() {
    super.initState();
    reload();
  }

  void reload() {
    future = api.authorProfile(widget.authorId);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Profil Penulis',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
      ),
      body: FutureBuilder<Json>(
        future: future,
        builder: (context, snapshot) {
          if (snapshot.connectionState != ConnectionState.done) {
            return const Center(child: CircularProgressIndicator());
          }

          if (snapshot.hasError) {
            return LoadError(snapshot.error!, () => setState(reload));
          }

          final profile = snapshot.data!;
          final author = Map<String, dynamic>.from(profile['author'] as Map);
          final articles = (profile['articles'] as List)
              .map((article) => Map<String, dynamic>.from(article as Map))
              .toList();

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
                        width: double.infinity,
                        padding: const EdgeInsets.all(22),
                        decoration: BoxDecoration(
                          color: adaptiveSurface(context),
                          borderRadius: BorderRadius.circular(24),
                          border: Border.all(color: borderColor(context)),
                        ),
                        child: Row(
                          children: [
                            CircleAvatar(
                              radius: 26,
                              backgroundColor: adaptiveSoftBlue(context),
                              child: Icon(
                                Icons.person_rounded,
                                color: adaptiveBlue(context),
                                size: 28,
                              ),
                            ),
                            const SizedBox(width: 14),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    str(author['name']),
                                    style: TextStyle(
                                      color: adaptiveText(context),
                                      fontSize: 20,
                                      fontWeight: FontWeight.w800,
                                    ),
                                  ),
                                  const SizedBox(height: 5),
                                  Text(
                                    '${str(author['role'])} · Bergabung ${str(author['created_at']).split(' ').first}',
                                    style: TextStyle(
                                      color: adaptiveMuted(context),
                                      fontSize: 13,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 24),
                      Row(
                        children: [
                          Expanded(
                            child: Text(
                              'Artikel Penulis',
                              style: TextStyle(
                                color: adaptiveText(context),
                                fontSize: 21,
                                fontWeight: FontWeight.w800,
                              ),
                            ),
                          ),
                          Text(
                            '${articles.length} artikel',
                            style: TextStyle(
                              color: adaptiveMuted(context),
                              fontSize: 13,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 14),
                      if (articles.isEmpty)
                        Container(
                          width: double.infinity,
                          padding: const EdgeInsets.symmetric(
                            vertical: 32,
                            horizontal: 20,
                          ),
                          decoration: BoxDecoration(
                            color: adaptiveSurface(context),
                            borderRadius: BorderRadius.circular(20),
                          ),
                          child: Column(
                            children: [
                              Icon(
                                Icons.newspaper_outlined,
                                color: adaptiveMuted(context),
                                size: 38,
                              ),
                              const SizedBox(height: 12),
                              Text(
                                'Penulis ini belum memiliki artikel.',
                                textAlign: TextAlign.center,
                                style: TextStyle(color: adaptiveMuted(context)),
                              ),
                            ],
                          ),
                        )
                      else
                        ...articles.map(
                          (article) => Padding(
                            padding: const EdgeInsets.only(bottom: 10),
                            child: NewsCard(
                              article,
                              () => widget.openArticle(number(article['id'])),
                            ),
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
