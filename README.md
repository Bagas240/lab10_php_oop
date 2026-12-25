# Praktikum 10: PHP OOP dan Framework Modular

| Identitas | Keterangan |
| :--- | :--- |
| **Nama** | `Bagas arya Ramadhan` |
| **NIM** | `312510328` |
| **Kelas** | `i251D` |
| **Dosen Pengampu** | `Agung Nugroho, S.Kom., M.Kom., S.Kom., M. Kom` |
| **Mata Kuliah** | Pemrograman Web |

---


## 4. Penjelasan Fitur dan Kode

### 4.1 Konsep Dasar OOP (`mobil.php`, `latihan1_mahasiswa.php`, `latihan_produk.php`)
- **`mobil.php`:** Class `Mobil` dengan property `private` (`$warna`, `$merk`, `$harga`), `__construct()`, `gantiWarna()`, dan `tampilkanInfo()`. Dua object (`$mobilA` dan `$mobilB`) bersifat independen.
- **`latihan1_mahasiswa.php`:** Class `Mahasiswa` dengan property `private` (`$nim`, `$nama`, `$programStudi`), `__construct()`, `ubahProgramStudi()`, dan `tampilkanData()` pada 3 object berbeda.
- **`latihan_produk.php`:** Class `Produk` (Bagian 11.A) dengan property `private` (`$kode`, `$nama`, `$harga`, `$stok`), `__construct()`, `ubahHarga()`, `tambahStok()`, dan `tampilkanInfo()`.

### 4.2 Class Library Form Dinamis (`class/Form.php`, `form_input.php`, `latihan2_form.php`)
- **`Form::addField($name, $label, $type = "text", $options = [], $required = false, $value = "")`:** Mendukung tipe `text`, `textarea`, `select`, `radio`, `checkbox`, `password`, dan `date`, atribut `required`, serta nilai default/terisi ulang (*value retention*).
- **`Form::e($value)`:** Melakukan escaping HTML via `htmlspecialchars((string)$value, ENT_QUOTES, "UTF-8")`.
- **`form_input.php`:** Contoh form input mahasiswa dengan 7 jenis field.
- **`latihan2_form.php`:** Menambahkan input `date` (tanggal lahir), atribut `required`, nilai default `select` (`Kristen`) dan `textarea`, serta menampilkan ulang hasil `POST` (termasuk checkbox multi-nilai) dengan escaping HTML.

### 4.3 Class Library Database (`config.php`, `class/Database.php`, `database.sql`, `koneksi.php`, `latihan3_database.php`, `tambah_pengguna.php`)
- **`config.php`:** Menyimpan kredensial lokal database `latihan_oop`.
- **`class/Database.php`:** Membuka koneksi MySQLi (`utf8mb4`), menangani error koneksi, dan menyediakan operasi *prepared statement* (`bind_param`) untuk:
  - **Users:** `getAllUsers()`, `insertUser()`, `deleteUser()`
  - **Artikel:** `getAllArtikel()`, `getArtikelById()`, `insertArtikel()`, `updateArtikel()`, `deleteArtikel()`
  - **Kategori:** `getAllKategori()`, `getKategoriById()`, `insertKategori()`, `updateKategori()`, `deleteKategori()`
- **`koneksi.php`:** Menguji koneksi awal `new Database()`.
- **`tambah_pengguna.php` & `latihan3_database.php`:** Menguji form input + validasi + tambah/lihat/hapus user berbasis *prepared statement*.

### 4.4 Kerangka Modular, CRUD Artikel & Kategori, dan Routing (`.htaccess`, `index.php`, `template/`, `module/`)
- **`.htaccess`:** Menulis ulang URL dari `/lab10_php_oop/<modul>/<halaman>` ke `index.php/<modul>/<halaman>` dengan `[QSA,L]`.
- **`index.php`:** Memakai `ob_start()` agar redirect `header("Location: ...")` aman setelah header dicetak, memecah `PATH_INFO`, memvalidasi ke `$routes` (*whitelist*), memuat `template/header.php`, mengeksekusi modul, atau menampilkan HTTP 404 jika route tidak terdaftar.
- **`module/artikel/`:**
  - `index.php`: Menampilkan tabel daftar artikel dari MySQL beserta link `Ubah` dan `Hapus`.
  - `tambah.php`: Form dinamis (`judul`, `kategori`, `status`, `tag`, `isi`) dengan validasi server-side tanpa menghilangkan input saat gagal.
  - `ubah.php`: Mengisi form dengan data lama berdasarkan `?id=...` dan menyimpan perubahan via `updateArtikel()`.
  - `hapus.php`: Menghapus artikel berdasarkan `?id=...` via `deleteArtikel()`.
- **`module/kategori/`:** Modul CRUD lengkap (`index.php`, `tambah.php`, `ubah.php`, `hapus.php`) untuk manajemen kategori artikel dengan navigasi pada `template/sidebar.php`.

---

## 5. Instalasi dan Konfigurasi Database

1. Salin folder `lab10_php_oop/` ke *document root* web server lokal:
   - **XAMPP:** `C:\xampp\htdocs\lab10_php_oop\`
   - **Laragon:** `C:\laragon\www\lab10_php_oop\`
2. Pastikan service **Apache** dan **MySQL** berjalan, serta `mod_rewrite` dan `AllowOverride All` aktif pada Apache.
3. Impor atau jalankan file `database.sql` pada phpMyAdmin / MySQL CLI untuk membuat database `latihan_oop` beserta tabel `users`, `kategori`, dan `artikel`.
4. Sesuaikan kredensial pada `config.php` bila berbeda dari default (`root` tanpa password).

---

## 6. Daftar Route

| URL / Route | File Tujuan | Keterangan |
| :--- | :--- | :--- |
| `/lab10_php_oop/` | `module/artikel/index.php` | Route default aplikasi |
| `/lab10_php_oop/artikel/index` | `module/artikel/index.php` | Daftar artikel |
| `/lab10_php_oop/artikel/tambah` | `module/artikel/tambah.php` | Tambah artikel |
| `/lab10_php_oop/artikel/ubah?id=1` | `module/artikel/ubah.php` | Ubah artikel |
| `/lab10_php_oop/artikel/hapus?id=1` | `module/artikel/hapus.php` | Hapus artikel |
| `/lab10_php_oop/kategori/index` | `module/kategori/index.php` | Daftar kategori |
| `/lab10_php_oop/kategori/tambah` | `module/kategori/tambah.php` | Tambah kategori |
| `/lab10_php_oop/kategori/ubah?id=1` | `module/kategori/ubah.php` | Ubah kategori |
| `/lab10_php_oop/kategori/hapus?id=1` | `module/kategori/hapus.php` | Hapus kategori |
| `/lab10_php_oop/admin/rahasia` | *404 Handler di `index.php`* | Uji route tidak terdaftar (HTTP 404) |

File latihan & praktik langsung:
- `http://localhost/lab10_php_oop/mobil.php`
- `http://localhost/lab10_php_oop/latihan1_mahasiswa.php`
- `http://localhost/lab10_php_oop/form_input.php`
- `http://localhost/lab10_php_oop/latihan2_form.php`
- `http://localhost/lab10_php_oop/koneksi.php`
- `http://localhost/lab10_php_oop/latihan3_database.php`
- `http://localhost/lab10_php_oop/tambah_pengguna.php`
- `http://localhost/lab10_php_oop/latihan_produk.php`

---

# Praktikum 11: Autentikasi dan Manajemen Sesi PHP

Praktikum 11 melanjutkan base project Praktikum 10 (folder `lab10_php_oop`). Seluruh CRUD, class `Form`, class `Database`, template, dan routing lama tetap dipertahankan. Fitur autentikasi hanya ditambahkan.

## 6.1 Konfigurasi Database

Koneksi database diatur di `config.php` dan dibaca oleh class `Database`:

| Pengaturan | Nilai |
| :--- | :--- |
| Host | `localhost` |
| Username | `root` |
| Password | *(kosong)* |
| Nama database | `latihan_oop` |

Tabel yang dipakai: `users` (autentikasi), `artikel`, dan `kategori`. Sesuaikan nilai di `config.php` jika lingkungan lokal berbeda.

## 7. Struktur Direktori

```
lab10_php_oop/
├── .htaccess
├── config.php
├── index.php                  [DIUBAH: session_start, Auth, route auth, protectedRoutes]
├── database.sql               [DIUBAH: ALTER TABLE users]
├── class/
│   ├── Database.php           [DIUBAH: + findUserByEmail(), registerUser()]
│   ├── Form.php
│   └── Auth.php               [BARU]
├── module/
│   ├── artikel/               [DARI PRAKTIKUM 10]
│   ├── kategori/              [DARI PRAKTIKUM 10]
│   ├── auth/                  [BARU]
│   │   ├── register.php
│   │   ├── login.php
│   │   └── logout.php
│   ├── dashboard/             [BARU]
│   │   ├── index.php
│   │   └── profil.php
│   └── admin/                 [BARU]
│       └── kelola.php
└── template/
    ├── header.php
    ├── sidebar.php            [DIUBAH: menu sesuai status login]
    └── footer.php
```

## 8. Skema Tabel `users`

Perubahan dilakukan dengan `ALTER TABLE` (lihat bagian akhir `database.sql`):

```sql
ALTER TABLE users
    ADD COLUMN password_hash VARCHAR(255) NOT NULL,
    ADD COLUMN role VARCHAR(20) NOT NULL DEFAULT 'user';
```

| Kolom | Tipe | Keterangan |
| :--- | :--- | :--- |
| `id` | INT AUTO_INCREMENT | Primary key |
| `nama` | VARCHAR(100) | Nama pengguna |
| `email` | VARCHAR(120) UNIQUE | Email (unik) |
| `password_hash` | VARCHAR(255) | Hasil `password_hash()`, bukan password asli |
| `role` | VARCHAR(20) | Default `user`; role `admin` diatur manual lewat phpMyAdmin |

## 9. Daftar Route Tambahan

| URL / Route | File Tujuan | Akses |
| :--- | :--- | :--- |
| `/lab10_php_oop/auth/register` | `module/auth/register.php` | Publik |
| `/lab10_php_oop/auth/login` | `module/auth/login.php` | Publik |
| `/lab10_php_oop/auth/logout` | `module/auth/logout.php` | Publik (menghapus session) |
| `/lab10_php_oop/dashboard/index` | `module/dashboard/index.php` | Harus login |
| `/lab10_php_oop/dashboard/profil` | `module/dashboard/profil.php` | Harus login |
| `/lab10_php_oop/admin/kelola` | `module/admin/kelola.php` | Harus login dan role `admin` (403 jika bukan) |
| `/lab10_php_oop/artikel/tambah` , `ubah` , `hapus` | `module/artikel/...` | Harus login |
| `/lab10_php_oop/kategori/tambah` , `ubah` , `hapus` | `module/kategori/...` | Harus login |

Route lain pada Praktikum 10 (`artikel/index`, `kategori/index`) tidak berubah.

## 10. Akun Uji (tanpa password asli)

| Email | Role | Cara membuat |
| :--- | :--- | :--- |
| `user@example.com` | `user` | Registrasi lewat `/auth/register` |
| `admin@example.com` | `admin` | Registrasi lewat `/auth/register`, lalu jalankan SQL di bawah |

```sql
UPDATE users SET role = 'admin' WHERE email = 'admin@example.com';
```

Password dibuat sendiri saat registrasi (minimal 8 karakter) dan tidak ditulis di repository.

## 11. Langkah Menjalankan Aplikasi

1. Letakkan folder `lab10_php_oop/` di `htdocs` (XAMPP) atau `www` (Laragon).
2. Jalankan Apache dan MySQL, pastikan `mod_rewrite` aktif.
3. Impor `database.sql`. Jika tabel `users` sudah ada dari Praktikum 10, jalankan hanya perintah `ALTER TABLE` di bagian akhir file.
4. Sesuaikan `config.php` dan `RewriteBase` di `.htaccess` jika nama folder berbeda.
5. Buka `http://localhost/lab10_php_oop/auth/register`, daftar, lalu login.

## 12. Skenario Pengujian

| No. | Skenario | Hasil yang diharapkan |
| :--- | :--- | :--- |
| 1 | Akses `/auth/register` | Form registrasi tampil |
| 2 | Registrasi data kosong / email tidak valid | Validasi server menolak |
| 3 | Password kurang dari 8 karakter | Registrasi ditolak |
| 4 | Email sudah digunakan | Pesan "Email sudah terdaftar." |
| 5 | Registrasi valid | Data tersimpan, `password_hash` berisi hash |
| 6 | Login password salah | Ditolak dengan pesan umum |
| 7 | Login benar | Session dibuat, dashboard terbuka |
| 8 | Akses dashboard tanpa login | Dialihkan ke halaman login |
| 9 | Refresh dashboard | Status login tetap aktif |
| 10 | Logout lalu akses dashboard | Session berakhir, dialihkan ke login |
| 11 | Akses route tak terdaftar | 404 |
| 12 | Role `user` membuka `/admin/kelola` | 403 |

## 13. Kendala dan Solusi

1. **Redirect setelah login/logout gagal (*headers already sent*).** Pada `index.php`, `template/header.php` dicetak sebelum modul dijalankan, sehingga `header("Location: ...")` dan `setcookie()` pada modul login/logout terlambat. **Solusi:** `session_start()` dipindah ke baris paling awal dan `ob_start()` dari Praktikum 10 dipertahankan agar output tertahan di buffer.
2. **Form tambah pengguna lama (`tambah_pengguna.php`, `latihan3_database.php`) gagal menyimpan setelah kolom `password_hash` ditambahkan.** Kolom tersebut `NOT NULL` tanpa default, sedangkan `insertUser()` hanya mengisi `nama` dan `email`. **Solusi:** pengguna baru dibuat lewat halaman registrasi (`registerUser()`); file latihan lama hanya dipakai untuk latihan Praktikum 10.
3. **URL redirect 404 karena nama folder berbeda.** Contoh pada modul memakai `/Lab10Web/`, sedangkan folder project adalah `lab10_php_oop`. **Solusi:** semua URL pada `Auth.php`, modul `auth`, dan `sidebar.php` disesuaikan menjadi `/lab10_php_oop/`.
