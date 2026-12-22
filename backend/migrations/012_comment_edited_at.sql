-- ==========================================
-- NEWSHUB DATABASE MIGRATION
-- Modifikasi 12: Edit Komentar (edited_at)
-- ==========================================

USE newshub_rbac;

-- Menambahkan kolom waktu terakhir komentar diedit
ALTER TABLE comments
ADD COLUMN edited_at TIMESTAMP NULL DEFAULT NULL
AFTER created_at;

