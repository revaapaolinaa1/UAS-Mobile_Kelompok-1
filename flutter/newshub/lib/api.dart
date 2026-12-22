import 'dart:convert';
import 'package:http/http.dart' as http;

typedef Json = Map<String, dynamic>;

int number(Object? x) => int.tryParse('$x') ?? 0;
String str(Object? x) => x?.toString() ?? '';

class Api {
  static const base = String.fromEnvironment(
    'API_URL',
    defaultValue:
        'http://localhost/UAS-Mobile_Kelompok-1/backend/newshub_api/index.php',
  );

  String? token;
  Json? user;

  String get role => str(user?['role']);
  bool get member => role == 'member';
  bool get admin => role == 'admin';

  Future<Json> request(
    String method,
    String action, {
    int? id,
    int? authorId,
    Json? body,
  }) async {
    final uri = Uri.parse(base).replace(
      queryParameters: {
        'action': action,
        if (id != null) 'id': '$id',
        if (authorId != null) 'author_id': '$authorId',
      },
    );

    final req = http.Request(method, uri);

    req.headers['Content-Type'] = 'application/json';

    if (token != null) {
      req.headers['X-Auth-Token'] = token!;
    }

    if (body != null) {
      req.body = jsonEncode(body);
    }

    final res = await (() async =>
            http.Response.fromStream(await req.send()))()
        .timeout(const Duration(seconds: 15));

    final dynamic decoded;

    try {
      decoded = jsonDecode(utf8.decode(res.bodyBytes));
    } catch (_) {
      throw Exception(
        'Respons bukan JSON. Periksa URL dan PHP.',
      );
    }

    if (decoded is! Map<String, dynamic>) {
      throw Exception('Respons tidak valid');
    }

    if (res.statusCode < 200 || res.statusCode >= 300) {
      throw Exception(
        'HTTP ${res.statusCode}: ${decoded['message']}',
      );
    }

    return decoded;
  }

  Future<List<Json>> list(
    String action, {
    int? id,
  }) async {
    final r = await request('GET', action, id: id);

    return (r['data'] as List)
        .map((e) => Map<String, dynamic>.from(e as Map))
        .toList();
  }

  Future<Json> detail(int id) async =>
      Map<String, dynamic>.from(
        (await request('GET', 'articles', id: id))['data']
            as Map,
      );

  Future<Json> authorProfile(int authorId) async =>
      Map<String, dynamic>.from(
        (await request(
          'GET',
          'author_profile',
          authorId: authorId,
        ))['data'] as Map,
      );

  // ==========================================
  // MODIFIKASI 9: MULTIPLE IMAGE SLIDER
  // ==========================================

  // Mengambil semua foto dari data berita
  List<String> articleImages(Json article) {
    final images = <String>[];

    // Foto utama berita
    final cover = str(article['image_url']).trim();

    if (cover.isNotEmpty) {
      images.add(cover);
    }

    // Foto tambahan berita
    final rawImages = article['images'];

    if (rawImages is List) {
      for (final item in rawImages) {
        final String url;

        if (item is Map) {
          url = str(item['image_url']).trim();
        } else {
          url = str(item).trim();
        }

        if (url.isNotEmpty && !images.contains(url)) {
          images.add(url);
        }
      }
    }

    return images;
  }

  // Mengambil foto berdasarkan ID berita
  Future<List<String>> getArticleImages(
    int articleId,
  ) async {
    final article = await detail(articleId);

    return articleImages(article);
  }

  // Membersihkan daftar foto tambahan
  List<String> cleanImages(
    List<String> images,
    String cover,
  ) {
    return images
        .map((url) => url.trim())
        .where(
          (url) =>
              url.isNotEmpty &&
              url != cover.trim(),
        )
        .toSet()
        .toList();
  }

  // Menambahkan berita dengan beberapa foto
  Future<Json> createArticle({
    required int categoryId,
    required String title,
    required String content,
    required String imageUrl,
    List<String> images = const [],
  }) async {
    final r = await request(
      'POST',
      'articles',
      body: {
        'category_id': categoryId,
        'title': title.trim(),
        'content': content.trim(),
        'image_url': imageUrl.trim(),
        'images': cleanImages(images, imageUrl),
      },
    );

    return Map<String, dynamic>.from(
      r['data'] as Map,
    );
  }

  // Memperbarui berita dan foto tambahan
  Future<Json> updateArticle({
    required int articleId,
    required int categoryId,
    required String title,
    required String content,
    required String imageUrl,
    List<String>? images,
  }) async {
    final r = await request(
      'PUT',
      'articles',
      id: articleId,
      body: {
        'category_id': categoryId,
        'title': title.trim(),
        'content': content.trim(),
        'image_url': imageUrl.trim(),
        if (images != null)
          'images': cleanImages(images, imageUrl),
      },
    );

    return Map<String, dynamic>.from(
      r['data'] as Map,
    );
  }

  // Menghapus berita beserta foto tambahan
  Future<void> deleteArticle(int articleId) async {
    await request(
      'DELETE',
      'articles',
      id: articleId,
    );
  }

  // ==========================================
  // MODIFIKASI 7: REPLY DAN LIKE COMMENT
  // ==========================================

  // Mengambil daftar komentar dan balasan
  Future<List<Json>> getComments(int articleId) async {
    return list('comments', id: articleId);
  }

  // Mengirim komentar atau balasan
  Future<void> sendComment(
    int articleId,
    String comment, {
    int? parentId,
  }) async {
    await request(
      'POST',
      'comments',
      id: articleId,
      body: {
        'comment': comment,
        if (parentId != null) 'parent_id': parentId,
      },
    );
  }

  // Mengedit komentar milik sendiri
  Future<Json> editComment(
    int commentId,
    String comment,
  ) async {
    final r = await request(
      'PUT',
      'comments',
      id: commentId,
      body: {
        'comment': comment.trim(),
      },
    );

    if (r['data'] is Map) {
      return Map<String, dynamic>.from(r['data'] as Map);
    }

    return r;
  }

  // Menghapus komentar
  Future<void> deleteComment(int commentId) async {
    await request(
      'DELETE',
      'comments',
      id: commentId,
    );
  }

  // Mengambil daftar komentar yang disukai
  Future<Set<int>> getLikedComments() async {
    final data = await list('comment_likes');

    return data
        .map((item) => number(item['comment_id']))
        .toSet();
  }

  // Memberikan like pada komentar
  Future<void> likeComment(int commentId) async {
    await request(
      'PUT',
      'comment_likes',
      id: commentId,
    );
  }

  // Membatalkan like komentar
  Future<void> unlikeComment(int commentId) async {
    await request(
      'DELETE',
      'comment_likes',
      id: commentId,
    );
  }

  // ==========================================
  // PREFERENSI KATEGORI PENGGUNA
  // ==========================================

  // Mengambil daftar kategori berita
  Future<List<Json>> getCategories() async {
    return list('categories');
  }

  // Mengambil ID kategori yang diminati user
  Future<List<int>> getUserCategoryIds() async {
    final r = await request('GET', 'user_categories');
    final raw = r['category_ids'];

    if (raw is List) {
      return raw.map(number).where((id) => id > 0).toList();
    }

    final data = r['data'];

    if (data is List) {
      return data
          .whereType<Map>()
          .map((e) => number(e['id']))
          .where((id) => id > 0)
          .toList();
    }

    return <int>[];
  }

  // Menyimpan preferensi kategori yang dipilih user
  Future<void> saveUserCategories(
    List<int> categoryIds,
  ) async {
    await request(
      'PUT',
      'user_categories',
      body: {
        'category_ids': categoryIds,
      },
    );
  }

  // ==========================================
  // LOGIN, REGISTER, DAN LOGOUT
  // ==========================================

  Future<void> login(
    String email,
    String password,
  ) async {
    final r = await request(
      'POST',
      'login',
      body: {
        'email': email,
        'password': password,
      },
    );

    user = Map<String, dynamic>.from(r['user'] as Map);
    token = r['token'] as String;
  }

  Future<Json> register(
    String name,
    String email,
    String password,
  ) async {
    final r = await request(
      'POST',
      'register',
      body: {
        'name': name,
        'email': email,
        'password': password,
      },
    );

    if (r['user'] is Map && r['token'] is String) {
      user = Map<String, dynamic>.from(r['user'] as Map);
      token = r['token'] as String;
    }

    return r;
  }

  Future<void> logout() async {
    try {
      await request('POST', 'logout');
    } finally {
      token = null;
      user = null;
    }
  }
}

final api = Api();