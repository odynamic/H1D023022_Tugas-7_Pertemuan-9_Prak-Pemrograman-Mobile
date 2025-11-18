# Tugas 7 Pertemuan 9 (Financial Tracker)

## Identitas
Dyah Ghaniya Putri
H1D023022
Praktikum Pemrograman Mobile (A/F)

### Deskripsi Proyek

Proyek ini adalah aplikasi personal finance tracker sederhana yang dibuat untuk memenuhi Tugas 7 Praktikum Pemrograman Mobile dengan fokus implementasi pada dashboard dinamis, real data, dan persistensi data pada Shared Preferences.

### 3. Fitur Utama & Kesesuaian Modul

- Login dengan validasi kredensial statis
- Local storage (Shared Preferences) untuk menyimpan status login dan data pemasukan/anggaran/pengeluaran.
- Named Routes (`/splash`, `/`, `/home`, `/profile`, `/about`) untuk navigasi.
- Splash screen untuk pengecekan status login awal.

### 4. Penjelasan Struktur dan Kode (Per Bagian)

Proyek ini terdiri dari 7 file utama di dalam folder `lib/`, yang masing-masing bertanggung jawab atas konsep yang berbeda:

#### A. `lib/main.dart`
* **Peran:** Titik masuk utama aplikasi, mendefinisikan *Theme* (`primaryColor` ruby) dan mengatur semua *Named Routes* yang digunakan untuk navigasi antar halaman.

#### B. `lib/splash_page.dart`
* **Peran:** Halaman inisialisasi awal.
* **Konsep Utama:** Menggunakan `initState` untuk memanggil `SharedPreferences`. Bertujuan memeriksa nilai `isLoggedIn`. Jika `true`, diarahkan ke Dashboard (`/home`); jika `false`, diarahkan ke Login (`/`).

#### C. `lib/login_page.dart`
* **Peran:** Menangani proses autentikasi.
* **Konsep Utama:** Setelah kredensial berhasil divalidasi, fungsi `_saveUsername` dipanggil untuk menyimpan `username` dan `isLoggedIn: true` ke *Local Storage*, memastikan pengguna tidak perlu login ulang.

#### D. `lib/profile_page.dart`
* **Peran:** Halaman pengaturan semua data keuangan.
* **Konsep Utama:** Menggunakan `AlertDialog` untuk mengambil input Pemasukan, Anggaran, dan Pengeluaran. Data yang diinput di-*format* ke string Rupiah (misal: `Rp 5.000.000`) sebelum disimpan ke `SharedPreferences` menggunakan *keys* yang berbeda.

#### E. `lib/home_page.dart`
* **Peran:** Dashboard utama dan pusat perhitungan.
* **Konsep Utama:** Di bagian `_loadFinanceData`, semua data keuangan dimuat dari `SharedPreferences`. Setelah itu, dilakukan perhitungan **Sisa Anggaran** secara *real-time* (`limit - expense`). Jika Anggaran belum diatur, menampilkan *Prompt* Anggaran.

#### F. `lib/sidemenu.dart`
* **Peran:** Widget navigasi di sisi kiri.
* **Konsep Utama:** Menggunakan `Drawer` dan `ListTile`. Fungsi `onTap` pada menu navigasi menggunakan `Navigator.pushNamed`. Khusus fungsi `Logout`, ia mereset nilai `isLoggedIn` di `SharedPreferences` dan memaksa navigasi kembali ke Splash Screen.

#### G. `lib/about_page.dart`
* **Peran:** Halaman informasi statis (sebagai contoh rute tambahan).
* **Konsep Utama:** Implementasi StatelessWidget sederhana yang dipanggil dari Side Menu.

***

### 5. Screenshot Aplikasi

#### 5.1. Halaman Splash Screen & Login
*(**CATATAN:** Ganti teks ini dengan gambar (screenshot) halaman Splash Screen dan Login Anda)*

#### 5.2. Halaman Dashboard (Ringkasan Keuangan)
*(**CATATAN:** Ganti teks ini dengan gambar (screenshot) halaman Dashboard yang menunjukkan Pemasukan, Pengeluaran, dan Sisa Anggaran Anda)*

#### 5.3. Halaman Profil & Pengaturan Anggaran
*(**CATATAN:** Ganti teks ini dengan gambar (screenshot) halaman Profile yang menunjukkan opsi Input Pemasukan/Anggaran/Pengeluaran)*

#### 5.4. Side Menu
*(**CATATAN:** Ganti teks ini dengan gambar (screenshot) Side Menu yang terbuka)*
