-- Script untuk reset auto increment ID di database
-- Gunakan script ini jika ingin mengatur ulang nomor ID

-- Hapus semua data dari tabel projects
DELETE FROM projects;

-- Reset auto increment ke 1
ALTER TABLE projects AUTO_INCREMENT = 1;

-- Verifikasi bahwa auto increment sudah direset
SELECT AUTO_INCREMENT FROM information_schema.TABLES WHERE TABLE_SCHEMA = 'cms_project_monitoring' AND TABLE_NAME = 'projects'; 