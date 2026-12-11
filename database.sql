CREATE DATABASE IF NOT EXISTS latihan_oop;
USE latihan_oop;

CREATE TABLE IF NOT EXISTS users (
    id INT AUTO_INCREMENT PRIMARY KEY,
    nama VARCHAR(100) NOT NULL,
    email VARCHAR(120) NOT NULL UNIQUE
);

CREATE TABLE IF NOT EXISTS kategori (
    id INT AUTO_INCREMENT PRIMARY KEY,
    nama_kategori VARCHAR(100) NOT NULL UNIQUE
);

CREATE TABLE IF NOT EXISTS artikel (
    id INT AUTO_INCREMENT PRIMARY KEY,
    judul VARCHAR(200) NOT NULL,
    kategori VARCHAR(100) NOT NULL DEFAULT 'Umum',
    status VARCHAR(50) NOT NULL DEFAULT 'Draft',
    tag VARCHAR(150) DEFAULT '',
    isi TEXT NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

INSERT INTO kategori (nama_kategori) VALUES
('Teknologi'),
('Pemrograman'),
('Umum');

-- Praktikum 11: Autentikasi dan Manajemen Sesi
-- Jalankan sekali pada tabel users (email sudah UNIQUE dari definisi tabel di atas)
ALTER TABLE users
    ADD COLUMN password_hash VARCHAR(255) NOT NULL,
    ADD COLUMN role VARCHAR(20) NOT NULL DEFAULT 'user';

-- Pengayaan role: jadikan akun uji sebagai admin (setelah registrasi akun tersebut)
-- UPDATE users SET role = 'admin' WHERE email = 'admin@example.com';
