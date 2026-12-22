-- ==========================================
-- NEWSHUB DATABASE
-- Database dan Relasi
-- Modifikasi 7: Reply dan Like Comment
-- Modifikasi 9: Multiple Image Slider
-- Modifikasi 10: Penambahan Berita
-- ==========================================

CREATE DATABASE IF NOT EXISTS newshub_rbac
CHARACTER SET utf8mb4
COLLATE utf8mb4_unicode_ci;

USE newshub_rbac;

-- 1. TABEL USERS
CREATE TABLE IF NOT EXISTS users (
    id INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    email VARCHAR(190) NOT NULL UNIQUE,
    password_hash VARCHAR(255) NOT NULL,
    role ENUM('admin','member') NOT NULL DEFAULT 'member',
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB;

-- 2. TABEL SESSIONS
CREATE TABLE IF NOT EXISTS sessions (
    token_hash CHAR(64) PRIMARY KEY,
    user_id INT UNSIGNED NOT NULL,
    expires_at DATETIME NOT NULL,
    FOREIGN KEY(user_id) REFERENCES users(id)
    ON DELETE CASCADE
) ENGINE=InnoDB;

-- 3. TABEL CATEGORIES
CREATE TABLE IF NOT EXISTS categories (
    id INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(60) NOT NULL UNIQUE
) ENGINE=InnoDB;

-- 4. TABEL ARTICLES
CREATE TABLE IF NOT EXISTS articles (
    id INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
    category_id INT UNSIGNED NOT NULL,
    author_id INT UNSIGNED NOT NULL,
    title VARCHAR(180) NOT NULL,
    content TEXT NOT NULL,
    image_url VARCHAR(500),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
    ON UPDATE CURRENT_TIMESTAMP,
    FOREIGN KEY(category_id) REFERENCES categories(id)
    ON DELETE RESTRICT,
    FOREIGN KEY(author_id) REFERENCES users(id)
    ON DELETE RESTRICT
) ENGINE=InnoDB;

-- 5. TABEL COMMENTS
-- Mendukung komentar, balasan komentar, dan edit komentar
CREATE TABLE IF NOT EXISTS comments (
    id INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
    user_id INT UNSIGNED NOT NULL,
    article_id INT UNSIGNED NOT NULL,
    parent_id INT UNSIGNED DEFAULT NULL,
    comment VARCHAR(1000) NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    edited_at TIMESTAMP NULL DEFAULT NULL,
    FOREIGN KEY(user_id) REFERENCES users(id)
    ON DELETE CASCADE,
    FOREIGN KEY(article_id) REFERENCES articles(id)
    ON DELETE CASCADE,
    CONSTRAINT fk_comment_parent
    FOREIGN KEY(parent_id) REFERENCES comments(id)
    ON DELETE CASCADE
) ENGINE=InnoDB;

-- 6. TABEL REACTIONS
CREATE TABLE IF NOT EXISTS reactions (
    user_id INT UNSIGNED NOT NULL,
    article_id INT UNSIGNED NOT NULL,
    reaction_type ENUM('like','dislike') NOT NULL,
    PRIMARY KEY(user_id, article_id),
    FOREIGN KEY(user_id) REFERENCES users(id)
    ON DELETE CASCADE,
    FOREIGN KEY(article_id) REFERENCES articles(id)
    ON DELETE CASCADE
) ENGINE=InnoDB;

-- 7. TABEL BOOKMARKS
CREATE TABLE IF NOT EXISTS bookmarks (
    user_id INT UNSIGNED NOT NULL,
    article_id INT UNSIGNED NOT NULL,
    PRIMARY KEY(user_id, article_id),
    FOREIGN KEY(user_id) REFERENCES users(id)
    ON DELETE CASCADE,
    FOREIGN KEY(article_id) REFERENCES articles(id)
    ON DELETE CASCADE
) ENGINE=InnoDB;

-- 8. TABEL COMMENT LIKES
-- Mendukung fitur like komentar
CREATE TABLE IF NOT EXISTS comment_likes (
    id INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
    comment_id INT UNSIGNED NOT NULL,
    user_id INT UNSIGNED NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,

    UNIQUE KEY unique_comment_like (comment_id, user_id),

    FOREIGN KEY(comment_id) REFERENCES comments(id)
    ON DELETE CASCADE,

    FOREIGN KEY(user_id) REFERENCES users(id)
    ON DELETE CASCADE
) ENGINE=InnoDB;

-- 9. TABEL ARTICLE IMAGES
-- Menyimpan foto tambahan untuk image slider
CREATE TABLE IF NOT EXISTS article_images (
    id INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
    article_id INT UNSIGNED NOT NULL,
    image_url VARCHAR(500) NOT NULL,
    sort_order INT UNSIGNED DEFAULT 0,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT fk_article_images
    FOREIGN KEY(article_id) REFERENCES articles(id)
    ON DELETE CASCADE
) ENGINE=InnoDB;

-- 10. TABEL USER CATEGORIES
-- Menyimpan preferensi kategori berita yang diminati pengguna
CREATE TABLE IF NOT EXISTS user_categories (
    id INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
    user_id INT UNSIGNED NOT NULL,
    category_id INT UNSIGNED NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,

    UNIQUE KEY unique_user_category (user_id, category_id),

    FOREIGN KEY(user_id) REFERENCES users(id)
    ON DELETE CASCADE,

    FOREIGN KEY(category_id) REFERENCES categories(id)
    ON DELETE CASCADE
) ENGINE=InnoDB;

-- ==========================================
-- AKUN DATABASE UNTUK APLIKASI PHP
-- ==========================================

CREATE USER IF NOT EXISTS 'newshub_app'@'localhost'
IDENTIFIED BY 'NewsHubLab_2026!';

CREATE USER IF NOT EXISTS 'newshub_app'@'127.0.0.1'
IDENTIFIED BY 'NewsHubLab_2026!';

GRANT SELECT, INSERT, UPDATE, DELETE
ON newshub_rbac.* TO 'newshub_app'@'localhost';

GRANT SELECT, INSERT, UPDATE, DELETE
ON newshub_rbac.* TO 'newshub_app'@'127.0.0.1';

-- ==========================================
-- DATA KATEGORI
-- ==========================================

INSERT IGNORE INTO categories(name) VALUES
('Teknologi'),
('Pendidikan'),
('Kesehatan'),
('Olahraga'),
('Gaya Hidup');

-- ==========================================
-- DATA AKUN DEMO
-- ==========================================

INSERT IGNORE INTO users(name,email,password_hash,role) VALUES
('Redaksi NewsHub','admin@example.com',
'$2y$12$tWP31EAYKP3pftXPiSniU.ax4WnJxKmRJ7qhCThIbZoTZDIKzUY72','admin'),
('Pembaca Demo','member@example.com',
'$2y$12$tWP31EAYKP3pftXPiSniU.ax4WnJxKmRJ7qhCThIbZoTZDIKzUY72','member');

-- ==========================================
-- DATA BERITA 1: TEKNOLOGI
-- ==========================================

INSERT INTO articles(category_id,author_id,title,content,image_url)
SELECT c.id,u.id,
'AI dan masa depan pembelajaran',
'Teknologi kecerdasan buatan membuka peluang pembelajaran yang lebih adaptif. Mahasiswa dapat mengeksplorasi konsep, berlatih, dan mengevaluasi hasil secara mandiri. Literasi digital diperlukan agar informasi dapat diperiksa secara kritis.',
'https://images.unsplash.com/photo-1518770660439-4636190af475?w=900'
FROM categories c CROSS JOIN users u
WHERE c.name='Teknologi'
AND u.email='admin@example.com'
AND NOT EXISTS (
    SELECT 1 FROM articles
    WHERE title='AI dan masa depan pembelajaran'
);

-- ==========================================
-- DATA BERITA 2: PENDIDIKAN
-- ==========================================

INSERT INTO articles(category_id,author_id,title,content,image_url)
SELECT c.id,u.id,
'Ruang belajar dan budaya membaca',
'Kebiasaan membaca dapat dikembangkan melalui kegiatan sederhana. Komunitas literasi memberi ruang bagi mahasiswa untuk bertukar gagasan, mendiskusikan bacaan, dan memperluas pengetahuan.',
'https://images.unsplash.com/photo-1507842217343-583bb7270b66?w=900'
FROM categories c CROSS JOIN users u
WHERE c.name='Pendidikan'
AND u.email='admin@example.com'
AND NOT EXISTS (
    SELECT 1 FROM articles
    WHERE title='Ruang belajar dan budaya membaca'
);

-- ==========================================
-- DATA BERITA 3: KESEHATAN
-- ==========================================

INSERT INTO articles(category_id,author_id,title,content,image_url)
SELECT c.id,u.id,
'Aktif bergerak di tengah kesibukan kuliah',
'Berjalan kaki dan mengambil jeda dari aktivitas duduk merupakan contoh kebiasaan yang dapat disesuaikan dengan kondisi masing-masing. Aktivitas ringan dapat menjadi bagian dari rutinitas mahasiswa.',
'https://images.unsplash.com/photo-1534438327276-14e5300c3a48?w=900'
FROM categories c CROSS JOIN users u
WHERE c.name='Kesehatan'
AND u.email='admin@example.com'
AND NOT EXISTS (
    SELECT 1 FROM articles
    WHERE title='Aktif bergerak di tengah kesibukan kuliah'
);

-- ==========================================
-- DATA BERITA 4: OLAHRAGA
-- ==========================================

INSERT INTO articles(category_id,author_id,title,content,image_url)
SELECT c.id,u.id,
'Manfaat Olahraga Rutin bagi Kesehatan Mahasiswa',
'Olahraga rutin merupakan salah satu cara untuk menjaga kesehatan dan kebugaran tubuh mahasiswa di tengah kesibukan perkuliahan. Aktivitas fisik seperti jogging, bersepeda, futsal, dan latihan di pusat kebugaran dapat membantu meningkatkan daya tahan tubuh.

Selain memberikan manfaat bagi kesehatan fisik, olahraga juga dapat membantu mengurangi stres, meningkatkan konsentrasi, dan memperbaiki kualitas tidur.

Mahasiswa dapat memulai dengan olahraga ringan secara bertahap dan menyesuaikannya dengan jadwal perkuliahan. Dengan membiasakan diri berolahraga, mahasiswa dapat menjalani aktivitas sehari-hari dengan lebih sehat dan produktif.',
'https://images.unsplash.com/photo-1534438327276-14e5300c3a48?w=1000'
FROM categories c CROSS JOIN users u
WHERE c.name='Olahraga'
AND u.email='admin@example.com'
AND NOT EXISTS (
    SELECT 1 FROM articles
    WHERE title='Manfaat Olahraga Rutin bagi Kesehatan Mahasiswa'
);

-- ==========================================
-- DATA BERITA 5: GAYA HIDUP
-- ==========================================

INSERT INTO articles(category_id,author_id,title,content,image_url)
SELECT c.id,u.id,
'Tips Mengatur Keuangan Bulanan bagi Mahasiswa Kos',
'Mengatur keuangan bulanan merupakan hal penting bagi mahasiswa kos dalam memenuhi kebutuhan sehari-hari. Pengelolaan keuangan dapat dimulai dengan mencatat pemasukan, pengeluaran, dan menentukan prioritas kebutuhan.

Mahasiswa dapat menghemat pengeluaran dengan memasak sendiri, mengurangi pembelian yang tidak diperlukan, serta menyisihkan sebagian uang untuk tabungan.

Dengan menerapkan kebiasaan tersebut, mahasiswa dapat mengelola keuangan secara lebih teratur dan memenuhi kebutuhan hingga akhir bulan.',
'https://images.unsplash.com/photo-1579621970563-ebec7560ff3e?w=1000'
FROM categories c CROSS JOIN users u
WHERE c.name='Gaya Hidup'
AND u.email='admin@example.com'
AND NOT EXISTS (
    SELECT 1 FROM articles
    WHERE title='Tips Mengatur Keuangan Bulanan bagi Mahasiswa Kos'
);

-- ==========================================
-- MODIFIKASI 9: DATA FOTO TAMBAHAN
-- ==========================================

-- FOTO TAMBAHAN TEKNOLOGI

INSERT INTO article_images(article_id,image_url,sort_order)
SELECT a.id,
'https://images.unsplash.com/photo-1485827404703-89b55fcc595e?w=1000',
1
FROM articles a
WHERE a.title='AI dan masa depan pembelajaran'
AND NOT EXISTS (
    SELECT 1 FROM article_images ai
    WHERE ai.article_id=a.id
    AND ai.image_url=
    'https://images.unsplash.com/photo-1485827404703-89b55fcc595e?w=1000'
);

INSERT INTO article_images(article_id,image_url,sort_order)
SELECT a.id,
'https://images.unsplash.com/photo-1516321318423-f06f85e504b3?w=1000',
2
FROM articles a
WHERE a.title='AI dan masa depan pembelajaran'
AND NOT EXISTS (
    SELECT 1 FROM article_images ai
    WHERE ai.article_id=a.id
    AND ai.image_url=
    'https://images.unsplash.com/photo-1516321318423-f06f85e504b3?w=1000'
);

-- FOTO TAMBAHAN PENDIDIKAN

INSERT INTO article_images(article_id,image_url,sort_order)
SELECT a.id,
'https://images.unsplash.com/photo-1455390582262-044cdead277a?w=1000',
1
FROM articles a
WHERE a.title='Ruang belajar dan budaya membaca'
AND NOT EXISTS (
    SELECT 1 FROM article_images ai
    WHERE ai.article_id=a.id
    AND ai.image_url=
    'https://images.unsplash.com/photo-1455390582262-044cdead277a?w=1000'
);

INSERT INTO article_images(article_id,image_url,sort_order)
SELECT a.id,
'https://images.unsplash.com/photo-1524995997946-a1c2e315a42f?w=1000',
2
FROM articles a
WHERE a.title='Ruang belajar dan budaya membaca'
AND NOT EXISTS (
    SELECT 1 FROM article_images ai
    WHERE ai.article_id=a.id
    AND ai.image_url=
    'https://images.unsplash.com/photo-1524995997946-a1c2e315a42f?w=1000'
);

-- FOTO TAMBAHAN KESEHATAN

INSERT INTO article_images(article_id,image_url,sort_order)
SELECT a.id,
'https://images.unsplash.com/photo-1571019613454-1cb2f99b2d8b?w=1000',
1
FROM articles a
WHERE a.title='Aktif bergerak di tengah kesibukan kuliah'
AND NOT EXISTS (
    SELECT 1 FROM article_images ai
    WHERE ai.article_id=a.id
    AND ai.image_url=
    'https://images.unsplash.com/photo-1571019613454-1cb2f99b2d8b?w=1000'
);

INSERT INTO article_images(article_id,image_url,sort_order)
SELECT a.id,
'https://images.unsplash.com/photo-1544367567-0f2fcb009e0b?w=1000',
2
FROM articles a
WHERE a.title='Aktif bergerak di tengah kesibukan kuliah'
AND NOT EXISTS (
    SELECT 1 FROM article_images ai
    WHERE ai.article_id=a.id
    AND ai.image_url=
    'https://images.unsplash.com/photo-1544367567-0f2fcb009e0b?w=1000'
);

-- FOTO TAMBAHAN OLAHRAGA

INSERT INTO article_images(article_id,image_url,sort_order)
SELECT a.id,
'https://images.unsplash.com/photo-1571019613454-1cb2f99b2d8b?w=1000',
1
FROM articles a
WHERE a.title='Manfaat Olahraga Rutin bagi Kesehatan Mahasiswa'
AND NOT EXISTS (
    SELECT 1 FROM article_images ai
    WHERE ai.article_id=a.id
    AND ai.image_url=
    'https://images.unsplash.com/photo-1571019613454-1cb2f99b2d8b?w=1000'
);

INSERT INTO article_images(article_id,image_url,sort_order)
SELECT a.id,
'https://images.unsplash.com/photo-1517836357463-d25dfeac3438?w=1000',
2
FROM articles a
WHERE a.title='Manfaat Olahraga Rutin bagi Kesehatan Mahasiswa'
AND NOT EXISTS (
    SELECT 1 FROM article_images ai
    WHERE ai.article_id=a.id
    AND ai.image_url=
    'https://images.unsplash.com/photo-1517836357463-d25dfeac3438?w=1000'
);

-- FOTO TAMBAHAN GAYA HIDUP

INSERT INTO article_images(article_id,image_url,sort_order)
SELECT a.id,
'https://images.unsplash.com/photo-1554224155-6726b3ff858f?w=1000',
1
FROM articles a
WHERE a.title='Tips Mengatur Keuangan Bulanan bagi Mahasiswa Kos'
AND NOT EXISTS (
    SELECT 1 FROM article_images ai
    WHERE ai.article_id=a.id
    AND ai.image_url=
    'https://images.unsplash.com/photo-1554224155-6726b3ff858f?w=1000'
);

INSERT INTO article_images(article_id,image_url,sort_order)
SELECT a.id,
'https://images.unsplash.com/photo-1450101499163-c8848c66ca85?w=1000',
2
FROM articles a
WHERE a.title='Tips Mengatur Keuangan Bulanan bagi Mahasiswa Kos'
AND NOT EXISTS (
    SELECT 1 FROM article_images ai
    WHERE ai.article_id=a.id
    AND ai.image_url=
    'https://images.unsplash.com/photo-1450101499163-c8848c66ca85?w=1000'
);

-- ==========================================
-- SELESAI
-- ==========================================