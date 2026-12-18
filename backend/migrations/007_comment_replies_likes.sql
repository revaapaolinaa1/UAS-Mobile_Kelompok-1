-- MODIFIKASI 7: Reply dan Like Comment
-- Migrasi database NewsHub
-- Jalankan satu kali pada database lama

USE newshub_rbac;

-- Menambahkan fitur balasan komentar
ALTER TABLE comments
ADD COLUMN parent_id INT UNSIGNED DEFAULT NULL
AFTER article_id,
ADD CONSTRAINT fk_comment_parent
FOREIGN KEY (parent_id) REFERENCES comments(id)
ON DELETE CASCADE;

-- Menambahkan fitur like komentar
CREATE TABLE IF NOT EXISTS comment_likes (
    id INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
    comment_id INT UNSIGNED NOT NULL,
    user_id INT UNSIGNED NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,

    UNIQUE KEY unique_comment_like (
        comment_id, user_id
    ),

    FOREIGN KEY (comment_id)
        REFERENCES comments(id)
        ON DELETE CASCADE,

    FOREIGN KEY (user_id)
        REFERENCES users(id)
        ON DELETE CASCADE

) ENGINE=InnoDB;