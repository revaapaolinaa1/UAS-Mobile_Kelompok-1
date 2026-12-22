-- ==========================================
-- NEWSHUB DATABASE MIGRATION
-- Modifikasi 11: Preferensi Kategori Pengguna
-- ==========================================

USE newshub_rbac;

-- Menambahkan tabel pivot user_categories untuk menyimpan
-- kategori berita yang diminati oleh pengguna
CREATE TABLE IF NOT EXISTS user_categories (
    id INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
    user_id INT UNSIGNED NOT NULL,
    category_id INT UNSIGNED NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,

    UNIQUE KEY unique_user_category (user_id, category_id),

    FOREIGN KEY (user_id) REFERENCES users(id)
    ON DELETE CASCADE,

    FOREIGN KEY (category_id) REFERENCES categories(id)
    ON DELETE CASCADE
) ENGINE=InnoDB;

