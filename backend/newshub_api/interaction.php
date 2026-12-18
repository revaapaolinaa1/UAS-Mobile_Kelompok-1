<?php

// ==========================================
// KOMENTAR DAN BALASAN KOMENTAR
// ==========================================

if ($action === 'comments') {

    // Mengambil daftar komentar dan jumlah like
    if ($method === 'GET') {
        article($db, $id);

        $data = query($db, '
            SELECT m.*, u.name,
                (SELECT COUNT(*)
                 FROM comment_likes cl
                 WHERE cl.comment_id = m.id) AS like_count,

                (SELECT COUNT(*)
                 FROM comments r
                 WHERE r.parent_id = m.id) AS reply_count

            FROM comments m
            JOIN users u ON m.user_id = u.id
            WHERE m.article_id = ?
            ORDER BY m.id DESC
        ', [$id])->fetchAll();

        reply(200, ['data' => $data]);
    }

    // Mengirim komentar atau balasan
    if ($method === 'POST') {
        $u = requireRole($db, 'member');
        article($db, $id);

        $body = input();
        $text = field($body, 'comment');
        $parentId = $body['parent_id'] ?? null;

        if (mb_strlen($text) < 1 || mb_strlen($text) > 1000) {
            reply(422, [
                'message' => 'Komentar 1–1000 karakter'
            ]);
        }

        // Memeriksa komentar yang dibalas
        if ($parentId !== null) {
            $parentId = filter_var(
                $parentId,
                FILTER_VALIDATE_INT,
                ['options' => ['min_range' => 1]]
            );

            if ($parentId === false) {
                reply(422, [
                    'message' => 'ID komentar tidak valid'
                ]);
            }

            $parent = query($db, '
                SELECT id FROM comments
                WHERE id = ? AND article_id = ?
            ', [$parentId, $id])->fetch();

            if (!$parent) {
                reply(404, [
                    'message' => 'Komentar yang dibalas tidak ditemukan'
                ]);
            }
        }

        query($db, '
            INSERT INTO comments
            (user_id, article_id, parent_id, comment)
            VALUES (?, ?, ?, ?)
        ', [$u['id'], $id, $parentId, $text]);

        reply(201, [
            'message' => $parentId === null
                ? 'Komentar dikirim'
                : 'Balasan dikirim'
        ]);
    }

    // Menghapus komentar
    if ($method === 'DELETE') {
        $u = currentUser($db);

        if (!$u) {
            reply(401, [
                'message' => 'Silakan login terlebih dahulu'
            ]);
        }

        $m = query($db, '
            SELECT user_id FROM comments WHERE id = ?
        ', [$id])->fetch();

        if (!$m) {
            reply(404, [
                'message' => 'Komentar tidak ditemukan'
            ]);
        }

        if (
            $u['role'] !== 'admin' &&
            (int)$u['id'] !== (int)$m['user_id']
        ) {
            reply(403, [
                'message' => 'Bukan komentar Anda'
            ]);
        }

        query($db, '
            DELETE FROM comments WHERE id = ?
        ', [$id]);

        reply(200, [
            'message' => 'Komentar dihapus'
        ]);
    }
}

// ==========================================
// MODIFIKASI 7: LIKE DAN UNLIKE KOMENTAR
// ==========================================

if ($action === 'comment_likes') {
    $u = requireRole($db, 'member');

    // Mengambil daftar komentar yang disukai pengguna
    if ($method === 'GET') {
        $data = query($db, '
            SELECT comment_id
            FROM comment_likes
            WHERE user_id = ?
        ', [$u['id']])->fetchAll();

        reply(200, ['data' => $data]);
    }

    // ID merupakan ID komentar
    $comment = query($db, '
        SELECT id FROM comments WHERE id = ?
    ', [$id])->fetch();

    if (!$comment) {
        reply(404, [
            'message' => 'Komentar tidak ditemukan'
        ]);
    }

    // Memberikan like komentar
    if ($method === 'PUT') {
        query($db, '
            INSERT INTO comment_likes
            (comment_id, user_id)
            VALUES (?, ?)
            ON DUPLICATE KEY UPDATE user_id = ?
        ', [$id, $u['id'], $u['id']]);

        reply(200, [
            'message' => 'Komentar disukai'
        ]);
    }

    // Membatalkan like komentar
    if ($method === 'DELETE') {
        query($db, '
            DELETE FROM comment_likes
            WHERE comment_id = ? AND user_id = ?
        ', [$id, $u['id']]);

        reply(200, [
            'message' => 'Like komentar dibatalkan'
        ]);
    }
}

// ==========================================
// LIKE DAN DISLIKE BERITA
// ==========================================

if ($action === 'reactions' && $method === 'PUT') {
    $u = requireRole($db, 'member');
    article($db, $id);

    $type = field(input(), 'reaction_type');

    if (!in_array($type, ['like', 'dislike', 'none'], true)) {
        reply(422, [
            'message' => 'Reaksi tidak valid'
        ]);
    }

    if ($type === 'none') {
        query($db, '
            DELETE FROM reactions
            WHERE user_id = ? AND article_id = ?
        ', [$u['id'], $id]);
    } else {
        query($db, '
            INSERT INTO reactions
            (user_id, article_id, reaction_type)
            VALUES (?, ?, ?)
            ON DUPLICATE KEY UPDATE reaction_type = ?
        ', [$u['id'], $id, $type, $type]);
    }

    reply(200, [
        'message' => 'Reaksi diperbarui'
    ]);
}

// ==========================================
// BOOKMARK BERITA
// ==========================================

if ($action === 'bookmarks') {
    $u = requireRole($db, 'member');

    if ($method === 'GET') {
        reply(200, [
            'data' => query(
                $db,
                articleSelect() . '
                JOIN bookmarks b ON b.article_id = a.id
                WHERE b.user_id = ?
                ORDER BY a.id DESC',
                [$u['id']]
            )->fetchAll()
        ]);
    }

    article($db, $id);

    if ($method === 'PUT') {
        query($db, '
            INSERT IGNORE INTO bookmarks
            (user_id, article_id)
            VALUES (?, ?)
        ', [$u['id'], $id]);

        reply(200, [
            'message' => 'Berita disimpan'
        ]);
    }

    if ($method === 'DELETE') {
        query($db, '
            DELETE FROM bookmarks
            WHERE user_id = ? AND article_id = ?
        ', [$u['id'], $id]);

        reply(200, [
            'message' => 'Bookmark dihapus'
        ]);
    }
}