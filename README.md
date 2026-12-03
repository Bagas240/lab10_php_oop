# Praktikum 10: PHP OOP dan Framework Modular

| Identitas | Keterangan |
| :--- | :--- |
| **Nama** | `[Isi Nama Lengkap Anda]` |
| **NIM** | `[Isi NIM Anda]` |
| **Kelas** | `[Isi Kelas Anda]` |
| **Dosen Pengampu** | `[Isi Nama Dosen Pengampu]` |
| **Mata Kuliah** | Pemrograman Web |

---

## 1. Deskripsi Project

Project **`lab10_php_oop`** merupakan implementasi lengkap **Praktikum 10: PHP OOP dan Framework Modular**, mulai dari pengenalan konsep OOP (*class*, *object*, *property*, *method*, *constructor*, *visibility*, dan `$this`), pembangunan *class library* (`Form` dan `Database`), integrasi form dengan MySQLi *prepared statement*, kerangka aplikasi modular dengan *front controller* dan *routing whitelist*, hingga pengerjaan seluruh latihan (Latihan 1–3), tugas integrasi CRUD (`artikel` & `kategori`), latihan pengayaan (`Produk`), serta jawaban pertanyaan pemahaman.

---

## 2. Kebutuhan Perangkat

- **Web Server & PHP:** Apache (XAMPP / Laragon) dengan modul `mod_rewrite` aktif dan PHP
- **Database:** MySQL / MariaDB
- **Browser:** Google Chrome / Mozilla Firefox / Microsoft Edge
- **Code Editor:** Visual Studio Code

---

## 3. Struktur Folder

```text
lab10_php_oop/
├── .htaccess                  # Aturan URL rewrite pada Apache
├── config.php                 # Konfigurasi koneksi database MySQL
├── index.php                  # Front controller & pengelola routing whitelist
├── database.sql               # Skema database latihan_oop (tabel users, kategori, artikel)
├── koneksi.php                # Script uji koneksi database
├── mobil.php                  # Praktik class Mobil dan object independen
├── form_input.php             # Implementasi form dinamis menggunakan class Form
├── tambah_pengguna.php        # Integrasi class Form dan Database (input user)
├── latihan1_mahasiswa.php     # Latihan 1: Class Mahasiswa
├── latihan2_form.php          # Latihan 2: Pengembangan Form (date, required, default, POST)
├── latihan3_database.php      # Latihan 3: Pengujian CRUD Users dengan prepared statement
├── latihan_produk.php         # Latihan Pengayaan A: Class Produk
├── PERTANYAAN_PEMAHAMAN.md    # Jawaban 14 Pertanyaan Pemahaman (Bagian 13) & Latihan 3 #6
├── README.md                  # Dokumentasi lengkap praktikum
├── class/
│   ├── Database.php           # Class library koneksi & CRUD (users, artikel, kategori)
│   └── Form.php               # Class library pembuat form HTML dinamis
├── module/
│   ├── artikel/
│   │   ├── index.php          # Daftar artikel dari database
│   │   ├── tambah.php         # Form tambah artikel + validasi & insert DB
│   │   ├── ubah.php           # Form ubah artikel + update DB
│   │   └── hapus.php          # Hapus artikel berdasarkan ID
│   └── kategori/
│       ├── index.php          # Daftar kategori dari database
│       ├── tambah.php         # Form tambah kategori + insert DB
│       ├── ubah.php           # Form ubah kategori + update DB
│       └── hapus.php          # Hapus kategori berdasarkan ID
└── template/
    ├── header.php             # Layout pembuka HTML dan pemanggilan sidebar
    ├── sidebar.php            # Navigasi menu Artikel & Kategori
    └── footer.php             # Layout penutup HTML dan footer
```

### Tanggung Jawab Tiap Komponen Utama

| Bagian | Tanggung Jawab |
| :--- | :--- |
| `index.php` | Gerbang utama aplikasi (*front controller*) dan pengelola *routing whitelist*. |
| `config.php` | Menyimpan konfigurasi host, username, password, dan nama database. |
| `class/` | Menyimpan *class library* (`Form.php` dan `Database.php`) yang dapat digunakan kembali. |
| `module/` | Menyimpan halaman CRUD yang dikelompokkan per modul (`artikel/` dan `kategori/`). |
| `template/` | Menyimpan komponen tata letak bersama (`header.php`, `sidebar.php`, `footer.php`). |
| `.htaccess` | Mengarahkan permintaan URL non-file/non-folder ke `index.php/$1`. |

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

## 7. Langkah Pengujian

1. Uji seluruh file OOP dasar (`mobil.php`, `latihan1_mahasiswa.php`, `latihan_produk.php`).
2. Uji form dinamis pada `form_input.php` dan `latihan2_form.php` (pastikan checkbox multi-nilai, date, dan default select/textarea tampil dan tercetak ulang dengan aman).
3. Uji koneksi dan CRUD users pada `koneksi.php`, `tambah_pengguna.php`, dan `latihan3_database.php`.
4. Uji aplikasi modular:
   - Tambah kategori di `/lab10_php_oop/kategori/tambah`, ubah, dan hapus di `/lab10_php_oop/kategori/index`.
   - Tambah artikel di `/lab10_php_oop/artikel/tambah` (termasuk uji karakter tanda kutip `'` pada judul/isi), verifikasi tampil di `/lab10_php_oop/artikel/index`, ubah melalui `/lab10_php_oop/artikel/ubah?id=...`, lalu uji hapus.
   - Uji `/lab10_php_oop/admin/rahasia` dan pastikan tampil `404 - Modul atau halaman tidak ditemukan`.

---

## 8. Kendala dan Solusi

| Gejala / Kendala | Kemungkinan Penyebab | Solusi |
| :--- | :--- | :--- |
| **Class not found** | File class belum dimuat atau path salah | Gunakan `require_once __DIR__ . '/class/NamaClass.php';`. |
| **Cannot redeclare class** | File class dimuat berulang | Gunakan `require_once`. |
| **Koneksi database gagal** | Konfigurasi `config.php` salah atau MySQL mati | Periksa `config.php` dan aktifkan service MySQL. |
| **Unknown table/column** | Skema SQL belum diimpor | Jalankan ulang `database.sql` pada database `latihan_oop`. |
| **Headers already sent saat redirect** | Output HTML sudah dikirim sebelum `header("Location: ...")` | Gunakan `ob_start()` di awal `index.php`. |
| **404 dari router** | Route belum terdaftar pada `$routes` | Daftarkan pasangan `modul/halaman` di array `$routes` pada `index.php`. |
| **`.htaccess` tidak bekerja** | `mod_rewrite` / `AllowOverride All` mati atau nama folder berbeda | Aktifkan `mod_rewrite`, set `AllowOverride All`, dan pastikan folder bernama `lab10_php_oop`. |
