<?php

// ==========================================
// MODIFIKASI 9: MULTIPLE IMAGE SLIDER
// ==========================================

// Mengambil seluruh foto berita
function newsImages($db, $articleId, $cover = null) {

    $images = [];

    // Foto utama tetap menjadi foto pertama
    if (!empty($cover)) {
        $images[] = $cover;
    }

    // Mengambil foto tambahan
    $rows = query(
        $db,
        'SELECT image_url FROM article_images
         WHERE article_id=?
         ORDER BY sort_order ASC, id ASC',
        [$articleId]
    )->fetchAll();

    foreach ($rows as $row) {

        $url = $row['image_url'];

        if (!empty($url) && !in_array($url, $images, true)) {
            $images[] = $url;
        }
    }

    return $images;
}

// Validasi foto tambahan
function newsImageFields($data) {

    $images = $data['images'] ?? [];

    if (!is_array($images)) {
        reply(422, [
            'message' => 'Format foto berita tidak valid'
        ]);
    }

    $result = [];

    foreach ($images as $url) {

        if (!is_string($url)) {
            reply(422, [
                'message' => 'URL foto tidak valid'
            ]);
        }

        $url = trim($url);

        if ($url === '') {
            continue;
        }

        if (
            mb_strlen($url) > 500 ||
            !filter_var($url, FILTER_VALIDATE_URL) ||
            !in_array(
                strtolower(parse_url($url, PHP_URL_SCHEME) ?? ''),
                ['http', 'https'],
                true
            )
        ) {
            reply(422, [
                'message' => 'Masukkan URL foto HTTP atau HTTPS yang valid'
            ]);
        }

        if (!in_array($url, $result, true)) {
            $result[] = $url;
        }
    }

    return $result;
}

// Menyimpan foto tambahan
function saveNewsImages($db, $articleId, $images) {

    // Menghapus daftar foto tambahan sebelumnya
    query(
        $db,
        'DELETE FROM article_images WHERE article_id=?',
        [$articleId]
    );

    // Menyimpan foto sesuai urutan slide
    foreach ($images as $index => $url) {

        query(
            $db,
            'INSERT INTO article_images
             (article_id, image_url, sort_order)
             VALUES (?, ?, ?)',
            [
                $articleId,
                $url,
                $index + 1
            ]
        );
    }
}

// Menambahkan daftar foto ke data berita
function newsWithImages($db, $articleId) {

    $a = article($db, $articleId);

    $a['images'] = newsImages(
        $db,
        $articleId,
        $a['image_url'] ?? null
    );

    return $a;
}

// ==========================================
// TRENDING NEWS
// ==========================================

if ($action === 'trending' && $method === 'GET') {

    $data = query(
        $db,
        articleSelect() .
        ' ORDER BY trending_score DESC, a.id DESC LIMIT 5'
    )->fetchAll();

    reply(200, ['data' => $data]);
}

// ==========================================
// PENGELOLAAN BERITA
// ==========================================

if ($action === 'author_profile' && $method === 'GET') {

    $authorIdValue = $_GET['author_id'] ?? null;
    $authorId = is_string($authorIdValue)
        ? filter_var($authorIdValue, FILTER_VALIDATE_INT)
        : false;

    if ($authorId === false || $authorId < 1) {
        reply(422, [
            'message' => 'ID penulis harus berupa integer positif'
        ]);
    }

    $author = query(
        $db,
        'SELECT id,name,role,created_at
         FROM users
         WHERE id=?',
        [$authorId]
    )->fetch();

    if (!$author) {
        reply(404, [
            'message' => 'Penulis tidak ditemukan'
        ]);
    }

    $articles = query(
        $db,
        articleSelect() .
        ' WHERE a.author_id=? ORDER BY a.created_at DESC, a.id DESC',
        [$authorId]
    )->fetchAll();

    reply(200, [
        'data' => [
            'author' => $author,
            'articles' => $articles
        ]
    ]);
}

if ($action === 'articles') {

    if ($method === 'GET') {

        // Mengambil detail berita
        if ($id > 0) {

            $a = newsWithImages($db, $id);

            $u = currentUser($db, true);

            $a['my_reaction'] = null;
            $a['bookmarked'] = false;

            if ($u && $u['role'] === 'member') {

                $a['my_reaction'] = query(
                    $db,
                    'SELECT reaction_type FROM reactions
                     WHERE user_id=? AND article_id=?',
                    [$u['id'], $id]
                )->fetchColumn() ?: null;

                $a['bookmarked'] = (bool) query(
                    $db,
                    'SELECT 1 FROM bookmarks
                     WHERE user_id=? AND article_id=?',
                    [$u['id'], $id]
                )->fetchColumn();
            }

            reply(200, ['data' => $a]);
        }

        // Mengambil daftar berita terbaru (disesuaikan dengan preferensi kategori member)
        $u = currentUser($db, true);
        $preferredIds = [];

        if ($u && $u['role'] === 'member') {
            $prefRows = query(
                $db,
                'SELECT category_id FROM user_categories WHERE user_id = ?',
                [$u['id']]
            )->fetchAll();

            $preferredIds = array_map(
                fn($r) => (int) $r['category_id'],
                $prefRows
            );
        }

        $articles = query(
            $db,
            articleSelect() . ' ORDER BY a.id DESC'
        )->fetchAll();

        $hasPreferences = !empty($preferredIds);

        foreach ($articles as &$row) {
            $row['is_preferred'] = $hasPreferences
                && in_array((int) $row['category_id'], $preferredIds, true);
        }
        unset($row);

        if ($hasPreferences) {
            usort($articles, function ($a, $b) {
                $prefA = $a['is_preferred'] ? 1 : 0;
                $prefB = $b['is_preferred'] ? 1 : 0;

                if ($prefA !== $prefB) {
                    return $prefB <=> $prefA;
                }

                return (int) $b['id'] <=> (int) $a['id'];
            });
        }

        reply(200, [
            'data' => $articles,
            'has_preferences' => $hasPreferences
        ]);
    }

    // Hak akses khusus admin
    $u = requireRole($db, 'admin');

    // ======================================
    // TAMBAH BERITA
    // ======================================

    if ($method === 'POST') {

        $data = input();

        $f = articleFields($db, $data);

        $images = newsImageFields($data);

        try {

            $db->beginTransaction();

            // Menyimpan berita utama
            query(
                $db,
                'INSERT INTO articles
                 (category_id,title,content,image_url,author_id)
                 VALUES(?,?,?,?,?)',
                array_merge($f, [$u['id']])
            );

            $articleId = (int) $db->lastInsertId();

            // Menyimpan foto tambahan
            saveNewsImages(
                $db,
                $articleId,
                $images
            );

            $db->commit();

        } catch (Throwable $e) {

            if ($db->inTransaction()) {
                $db->rollBack();
            }

            throw $e;
        }

        reply(201, [
            'data' => newsWithImages(
                $db,
                $articleId
            )
        ]);
    }

    if ($id < 1) {

        reply(422, [
            'message' => 'ID berita wajib'
        ]);
    }

    article($db, $id);

    // ======================================
    // EDIT BERITA
    // ======================================

    if ($method === 'PUT') {

        $data = input();

        $f = articleFields($db, $data);

        $hasImages = array_key_exists('images', $data);

        $images = $hasImages
            ? newsImageFields($data)
            : [];

        try {

            $db->beginTransaction();

            // Memperbarui data berita
            query(
                $db,
                'UPDATE articles
                 SET category_id=?,title=?,content=?,image_url=?
                 WHERE id=?',
                array_merge(
                    $f,
                    [$id]
                )
            );

            // Memperbarui foto tambahan jika dikirim
            if ($hasImages) {

                saveNewsImages(
                    $db,
                    $id,
                    $images
                );
            }

            $db->commit();

        } catch (Throwable $e) {

            if ($db->inTransaction()) {
                $db->rollBack();
            }

            throw $e;
        }

        reply(200, [
            'data' => newsWithImages($db, $id)
        ]);
    }

    // ======================================
    // HAPUS BERITA
    // ======================================

    if ($method === 'DELETE') {

        // Foto tambahan otomatis terhapus
        // melalui ON DELETE CASCADE

        query(
            $db,
            'DELETE FROM articles WHERE id=?',
            [$id]
        );

        reply(200, [
            'message' => 'Berita dihapus'
        ]);
    }
}

// ==========================================
// PENGELOLAAN KATEGORI
// ==========================================

if ($action === 'categories') {

    // Mengambil daftar kategori
    if ($method === 'GET') {

        reply(200, [
            'data' => query(
                $db,
                'SELECT * FROM categories ORDER BY name'
            )->fetchAll()
        ]);
    }

    requireRole($db, 'admin');

    // Tambah dan edit kategori
    if ($method === 'POST' || $method === 'PUT') {

        $name = field(input(), 'name');

        if (
            mb_strlen($name) < 2 ||
            mb_strlen($name) > 60
        ) {

            reply(422, [
                'message' => 'Nama kategori 2–60 karakter'
            ]);
        }

        if (
            $method === 'PUT' &&
            !query(
                $db,
                'SELECT id FROM categories WHERE id=?',
                [$id]
            )->fetch()
        ) {

            reply(404, [
                'message' => 'Kategori tidak ditemukan'
            ]);
        }

        try {

            if ($method === 'POST') {

                query(
                    $db,
                    'INSERT INTO categories(name) VALUES(?)',
                    [$name]
                );

            } else {

                query(
                    $db,
                    'UPDATE categories SET name=? WHERE id=?',
                    [$name, $id]
                );
            }

        } catch (PDOException $e) {

            if (($e->errorInfo[1] ?? 0) == 1062) {

                reply(409, [
                    'message' => 'Kategori sudah ada'
                ]);
            }

            throw $e;
        }

        reply(
            $method === 'POST' ? 201 : 200,
            ['message' => 'Kategori disimpan']
        );
    }

    // Hapus kategori
    if ($method === 'DELETE') {

        try {

            $s = query(
                $db,
                'DELETE FROM categories WHERE id=?',
                [$id]
            );

        } catch (PDOException $e) {

            if (($e->errorInfo[1] ?? 0) == 1451) {

                reply(409, [
                    'message' => 'Kategori masih dipakai berita'
                ]);
            }

            throw $e;
        }

        if (!$s->rowCount()) {

            reply(404, [
                'message' => 'Kategori tidak ditemukan'
            ]);
        }

        reply(200, [
            'message' => 'Kategori dihapus'
        ]);
    }
}