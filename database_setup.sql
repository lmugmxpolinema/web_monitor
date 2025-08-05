-- Buat database
CREATE DATABASE IF NOT EXISTS cms_project_monitoring;
USE cms_project_monitoring;

-- Buat tabel projects
CREATE TABLE IF NOT EXISTS projects (
    id INT AUTO_INCREMENT PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    initial_team_name VARCHAR(255) NOT NULL,
    initial_team_contact VARCHAR(255) NOT NULL,
    followup_team_name VARCHAR(255) NOT NULL,
    followup_team_contact VARCHAR(255) NOT NULL,
    status_project VARCHAR(100) NOT NULL,
    google_drive_link TEXT NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
);

-- Masukkan beberapa data contoh
INSERT INTO projects (project_name, initial_team_name, initial_team_contact, followup_team_name, followup_team_contact, status_project, google_drive_link) VALUES
('Website E-Commerce', 'Tim A', '08123456789', 'Tim B', '08987654321', 'Dalam Progress', 'https://drive.google.com/example1'),
('Aplikasi Mobile', 'Tim C', '08111222333', 'Tim D', '08999888777', 'Selesai', 'https://drive.google.com/example2'),
('Sistem CRM', 'Tim E', '08123456788', 'Tim F', '08987654322', 'Planning', 'https://drive.google.com/example3'); 
