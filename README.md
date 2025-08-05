# CMS Monitoring Project

## Deskripsi
Project ini adalah aplikasi monitoring project berbasis web menggunakan PHP dan MySQL. Anda dapat menambah, mengedit, dan menghapus data project melalui antarmuka web.

## Fitur
- Tambah project
- Edit project
- Hapus project
- List project

## Cara Menjalankan Tanpa XAMPP

### 1. Persyaratan
- PHP (disarankan versi 7.4 atau lebih baru)
- MySQL/MariaDB
- Web browser

### 2. Instalasi di Mac/Linux

#### a. Install PHP dan MySQL
**Mac (menggunakan Homebrew):**
```bash
brew install php
brew install mysql
brew services start mysql
```

**Linux (Debian/Ubuntu/Armbian):**
```bash
sudo apt update
sudo apt install apache2 php libapache2-mod-php php-mysql mariadb-server
sudo systemctl start apache2
sudo systemctl start mariadb
```

#### b. Setup Database
1. Login ke MySQL:
   ```bash
   mysql -u root -p
   ```
2. Buat database dan import file `database_setup.sql`:
   ```sql
   CREATE DATABASE nama_database;
   USE nama_database;
   SOURCE /path/ke/database_setup.sql;
   ```
3. Edit file `db.php` dan sesuaikan nama database, username, dan password.

#### c. Jalankan Web Server
**Opsi 1: PHP Built-in (untuk development)**
```bash
cd /path/ke/CMSMonitoringProject
php -S localhost:8000
```
Akses di browser: [http://localhost:8000](http://localhost:8000)

**Opsi 2: Apache/Nginx**
- Copy semua file ke folder web server, misal `/var/www/html/`
- Akses via browser sesuai alamat server

## Catatan
- Tidak perlu XAMPP, cukup PHP dan MySQL/MariaDB.
- Untuk production, disarankan menggunakan Apache/Nginx.
- Jika ada error koneksi database, cek konfigurasi di `db.php`.

## Melihat Database

### Mengakses MySQL Command Line
```bash
mysql -u root -p
```

### Melihat Database yang Tersedia
```sql
SHOW DATABASES;
```

### Menggunakan Database CMS
```sql
USE cms_project_monitoring;
```

### Melihat Tabel yang Tersedia
```sql
SHOW TABLES;
```

### Melihat Struktur Tabel Projects
```sql
DESCRIBE projects;
```

### Melihat Data Projects
```sql
SELECT * FROM projects;
```

### Melihat Data dengan Urutan ID
```sql
SELECT * FROM projects ORDER BY id ASC;
```

### Melihat Jumlah Total Projects
```sql
SELECT COUNT(*) as total_projects FROM projects;
```

### Melihat Projects Berdasarkan Status
```sql
SELECT * FROM projects WHERE status_project = 'On Progress';
```

### Reset Auto Increment ID (Jika Perlu)
```sql
-- Hapus semua data
DELETE FROM projects;

-- Reset auto increment ke 1
ALTER TABLE projects AUTO_INCREMENT = 1;
```

### Cara Menjalankan Script Reset Database

#### **1. Cara Manual (Masuk SQL dulu)**
```bash
# Masuk ke MySQL
mysql -u root -p

# Masuk ke database CMS
USE cms_project_monitoring;

# Jalankan script reset
SOURCE reset_database.sql;
```

#### **2. Cara Langsung dari Terminal (Tidak perlu masuk SQL)**
```bash
# Jalankan script langsung
mysql -u root -p cms_project_monitoring < reset_database.sql
```

#### **3. Cara dengan Password (Jika password kosong)**
```bash
# Jika tidak ada password
mysql -u root cms_project_monitoring < reset_database.sql

# Jika ada password
mysql -u root -p[password] cms_project_monitoring < reset_database.sql
```

### **PENTING: Script TIDAK Berjalan Otomatis!**

#### **Kapan Harus Menjalankan Script:**
- ❌ **TIDAK** otomatis saat hapus project
- ❌ **TIDAK** otomatis saat tambah project
- ✅ **Hanya** ketika Anda ingin reset database secara manual

#### **Kapan Perlu Menggunakan Script Reset:**

**Skenario 1: Testing/Debugging**
```bash
# Setelah testing, ingin fresh start
mysql -u root -p cms_project_monitoring < reset_database.sql
```

**Skenario 2: Database Rusak**
```bash
# Jika auto increment bermasalah
mysql -u root -p cms_project_monitoring < reset_database.sql
```

**Skenario 3: Fresh Start**
```bash
# Ingin mulai dari awal
mysql -u root -p cms_project_monitoring < reset_database.sql
```

#### **Contoh Penggunaan Lengkap:**

**Step 1: Cek Database Saat Ini**
```bash
mysql -u root -p
```
```sql
USE cms_project_monitoring;
SELECT * FROM projects;
```

**Step 2: Jalankan Reset (Jika Perlu)**
```bash
mysql -u root -p cms_project_monitoring < reset_database.sql
```

**Step 3: Verifikasi Reset**
```bash
mysql -u root -p
```
```sql
USE cms_project_monitoring;
SELECT * FROM projects;
-- Seharusnya kosong dan auto increment = 1
```

#### **Perbandingan:**

**Penggunaan Normal (TIDAK PERLU SCRIPT):**
1. Hapus project → Nomor tetap berurutan di web
2. Tambah project → Nomor tetap berurutan di web
3. **Tidak perlu reset database**

**Penggunaan dengan Reset (JIKA PERLU):**
1. Jalankan script reset → Database fresh
2. Tambah project baru → ID mulai dari 1
3. **Hanya untuk maintenance**

#### **Rekomendasi:**

**Untuk Penggunaan Sehari-hari:**
- ✅ **TIDAK PERLU** script reset
- ✅ Aplikasi sudah diperbaiki untuk menampilkan nomor urut yang benar
- ✅ Gunakan aplikasi seperti biasa

**Untuk Maintenance:**
- ✅ Simpan script `reset_database.sql` untuk backup
- ✅ Gunakan hanya jika ada masalah dengan database
- ✅ Jalankan manual saat diperlukan

**Kesimpulan: Script reset adalah tool maintenance, bukan untuk penggunaan sehari-hari!**

### Export Database
```bash
mysqldump -u root -p cms_project_monitoring > backup_cms.sql
```

### Import Database
```bash
mysql -u root -p cms_project_monitoring < backup_cms.sql
```

## Struktur File
- `index.php` : Halaman utama
- `add_project.php` : Tambah project
- `edit_project.php` : Edit project
- `delete_project.php` : Hapus project
- `db.php` : Koneksi database
- `database_setup.sql` : Struktur database
- `style.css` : Style tampilan
- `user.php` : (opsional, jika ada fitur user)