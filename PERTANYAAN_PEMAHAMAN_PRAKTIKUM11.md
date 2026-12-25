# Jawaban Pertanyaan Pemahaman — Praktikum 11 (Bagian 15)

1. **Apa perbedaan autentikasi dan otorisasi?**
   Autentikasi memastikan identitas pengguna (misalnya memeriksa email dan password). Otorisasi menentukan hak akses setelah identitas diketahui (misalnya hanya pengguna yang sudah login yang boleh membuka dashboard, atau hanya admin yang boleh membuka halaman kelola).

2. **Mengapa password tidak boleh disimpan sebagai teks biasa?**
   Jika database bocor, semua password langsung terbaca dan dapat dipakai untuk masuk ke akun, termasuk di layanan lain bila pengguna memakai password yang sama. Dengan hash, yang tersimpan hanya representasi satu arah sehingga password asli tidak dapat dibaca langsung.

3. **Apa perbedaan `password_hash()` dan `password_verify()`?**
   `password_hash()` mengubah password menjadi hash (lengkap dengan salt dan algoritma) yang disimpan ke database saat registrasi. `password_verify()` membandingkan password yang diketik pengguna dengan hash tersimpan saat login dan mengembalikan `true` jika cocok.

4. **Apa fungsi `session_start()` dan mengapa dipanggil sebelum output?**
   `session_start()` memulai atau melanjutkan session dan membuat `$_SESSION` tersedia, serta mengirim cookie session ID ke browser. Cookie dikirim lewat header HTTP, sedangkan header hanya dapat dikirim sebelum ada output HTML. Jika dipanggil setelah output, muncul error *headers already sent*.

5. **Mengapa `session_regenerate_id(true)` dipanggil setelah login?**
   Untuk membuat session ID baru dan menghapus session lama, sehingga mencegah *session fixation*, yaitu serangan yang memaksa korban memakai session ID yang sudah diketahui penyerang.

6. **Data apa yang layak disimpan ke session?**
   Data identitas yang diperlukan selama sesi dan tidak sensitif: `id`, `nama`, `email`, dan `role`. Password dan `password_hash` tidak boleh disimpan di session.

7. **Mengapa route dashboard harus diperiksa di sisi server?**
   Karena kode di sisi klien (HTML, JavaScript, menu) dapat dilewati; pengguna bisa mengetik URL langsung. Pemeriksaan di server (`Auth::requireLogin()` pada router) memastikan permintaan tanpa session login selalu ditolak.

8. **Apa perbedaan menyembunyikan menu dan membatasi akses route?**
   Menyembunyikan menu hanya mengubah tampilan, halamannya tetap bisa dibuka lewat URL. Membatasi akses route memeriksa status login atau role di server sehingga halaman benar-benar tidak dapat diakses oleh yang tidak berhak.

9. **Mengapa role tidak boleh dipilih bebas saat registrasi publik?**
   Jika ada pilihan role, siapa pun dapat mendaftar sebagai admin dan mengambil alih hak akses tertinggi. Karena itu `registerUser()` selalu menyimpan role `user`, dan role `admin` hanya diatur manual lewat database (phpMyAdmin).

10. **Jelaskan alur login hingga dashboard ditampilkan.**
    1. Pengguna mengisi email dan password lalu mengirim form (POST) ke `auth/login`.
    2. Server mencari akun dengan `findUserByEmail()` (prepared statement).
    3. `password_verify()` membandingkan password dengan `password_hash` di database.
    4. Jika cocok, `session_regenerate_id(true)` dipanggil dan data `id`, `nama`, `email`, `role` disimpan ke `$_SESSION["user"]`.
    5. Server mengalihkan ke `dashboard/index`.
    6. Router memeriksa route tersebut ada di `$protectedRoutes`, `Auth::requireLogin()` lolos karena session ada, lalu dashboard ditampilkan dengan data dari `Auth::user()`.
