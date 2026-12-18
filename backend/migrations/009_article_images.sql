-- ==========================================
-- NEWSHUB DATABASE MIGRATION
-- Modifikasi 9: Multiple Image Slider
-- ==========================================

USE newshub_rbac;

-- Menambahkan tabel untuk beberapa foto berita
CREATE TABLE IF NOT EXISTS article_images (
    id INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
    article_id INT UNSIGNED NOT NULL,
    image_url VARCHAR(500) NOT NULL,
    sort_order INT UNSIGNED DEFAULT 0,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT fk_article_images
    FOREIGN KEY (article_id)
    REFERENCES articles(id)
    ON DELETE CASCADE
) ENGINE=InnoDB;