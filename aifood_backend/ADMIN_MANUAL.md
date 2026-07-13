# User Manual Admin AIFood (Laravel)

## 1. Pendahuluan

Dokumen ini adalah panduan penggunaan panel admin AIFood yang dibangun dengan Laravel. Panel ini digunakan oleh admin untuk mengelola pengguna, mengatur data makanan, melihat hasil prediksi konsumsi, serta melihat laporan aktivitas sistem.

### Tujuan dokumen
Dokumen ini bertujuan membantu admin memahami:
- cara login ke panel admin;
- cara mengelola pengguna;
- cara mengelola data makanan;
- cara melihat analisis dan laporan;
- cara menjaga keamanan dan performa sistem.

### Akses panel admin
Panel admin dapat diakses melalui URL berikut:

- http://localhost:8000/admin/login
- atau domain yang telah dikonfigurasi

> Pastikan server Laravel sedang berjalan sebelum membuka panel admin.

---

## 2. Persyaratan Sebelum Menggunakan

Sebelum menggunakan panel admin, pastikan hal-hal berikut sudah tersedia:

- Laravel server berjalan dengan baik.
- Database terhubung dan migrasi berhasil.
- Akun admin sudah dibuat dan memiliki role admin.
- Browser terbaru (Chrome, Edge, Firefox) digunakan.

### Menjalankan aplikasi Laravel
Jika server belum berjalan, jalankan perintah berikut di folder backend:

```bash
php artisan serve
```

Lalu buka alamat:

```text
http://localhost:8000
```

---

## 3. Login ke Panel Admin

### Langkah-langkah login
1. Buka URL panel admin.
2. Masukkan email admin.
3. Masukkan password.
4. Klik tombol login.

### Jika login gagal
Beberapa penyebab umum:
- email atau password salah;
- akun belum memiliki role admin;
- akun dinonaktifkan;
- session expired.

### Logout
Untuk keluar dari panel admin, klik tombol logout yang tersedia di bagian atas/pojok kanan panel.

---

## 4. Tampilan Dashboard Admin

Setelah berhasil login, admin akan diarahkan ke dashboard. Dashboard berisi ringkasan penting sistem, seperti:

- jumlah total pengguna;
- jumlah total data makanan;
- jumlah total riwayat konsumsi;
- daftar pengguna terakhir yang mendaftar.

### Fungsi dashboard
Dashboard digunakan untuk memperoleh gambaran cepat mengenai kondisi aplikasi, seperti:
- apakah pengguna baru terus bertambah;
- apakah data makanan sudah cukup banyak;
- apakah sistem sudah digunakan oleh banyak user.

---

## 5. Mengelola Pengguna

Menu pengguna berada pada bagian manajemen pengguna. Fitur ini digunakan untuk melihat dan mengatur akun pengguna aplikasi.

### 5.1 Melihat daftar pengguna
Admin dapat melihat daftar pengguna yang terdaftar beserta informasi berikut:
- nama pengguna;
- email;
- status akun (aktif/nonaktif);
- role (user/admin);
- tanggal pendaftaran.

### 5.2 Mencari pengguna
Gunakan fitur pencarian untuk mencari pengguna berdasarkan:
- nama;
- email;
- status akun.

### 5.3 Mengedit data pengguna
Admin dapat membuka detail pengguna lalu mengubah beberapa data, seperti:
- nama;
- email;
- status akun;
- usia;
- jenis kelamin;
- berat badan;
- tinggi badan;
- tingkat aktivitas;
- BMR;
- TDEE;
- role akun.

### 5.4 Mengubah status akun
Status akun memiliki dua pilihan:
- aktif
- nonaktif

Gunakan status nonaktif jika pengguna ditangguhkan sementara waktu.

### 5.5 Mengubah role pengguna
Role pengguna dapat diubah menjadi:
- user
- admin

> Hati-hati saat mengubah role akun, karena akun admin memiliki akses penuh ke panel.

### 5.6 Menghapus pengguna
Admin dapat menghapus akun pengguna.

Catatan penting:
- akun admin tidak dapat dihapus melalui panel ini.
- hapus akun hanya jika memang diperlukan.

---

## 6. Mengelola Data Makanan

Menu makanan digunakan untuk mengelola database makanan yang dipakai aplikasi untuk pencarian, estimasi nutrisi, dan riwayat konsumsi.

### 6.1 Melihat daftar makanan
Admin dapat melihat seluruh data makanan yang tersedia. Daftar ini biasanya mencakup:
- kode TKPI;
- nama makanan;
- kalori per 100 gram;
- protein per 100 gram;
- lemak per 100 gram;
- karbohidrat per 100 gram;
- serat per 100 gram;
- label ML.

### 6.2 Mencari data makanan
Gunakan fitur pencarian untuk menemukan makanan berdasarkan:
- nama makanan;
- label ML;
- kode TKPI.

### 6.3 Menambah data makanan baru
Untuk menambahkan makanan baru, klik tombol tambah. Isi field berikut:
- kode TKPI (opsional);
- nama makanan (wajib);
- kalori per 100 gram (wajib);
- protein per 100 gram;
- lemak per 100 gram;
- karbohidrat per 100 gram;
- serat per 100 gram;
- label ML (opsional).

### 6.4 Mengedit data makanan
Jika data makanan sudah ada tetapi perlu diubah, admin dapat mengedit field yang relevan, misalnya:
- nama makanan;
- nilai nutrisi;
- label ML.

### 6.5 Menghapus data makanan
Data makanan dapat dihapus jika tidak lagi dipakai atau tidak relevan.

> Sebelum menghapus, pastikan data tersebut tidak sedang dipakai secara luas dalam riwayat konsumsi user.

---

## 7. Melihat Prediksi dan Analisis

Menu prediksi digunakan untuk melihat aktivitas konsumsi pengguna dan ringkasan analitik sistem.

### 7.1 Halaman prediksi
Halaman ini menampilkan daftar riwayat konsumsi yang telah tercatat, termasuk:
- nama pengguna;
- nama makanan;
- waktu konsumsi;
- porsi gram;
- nilai nutrisi;
- confidence score jika ada.

### 7.2 Filter data prediksi
Admin dapat memfilter data menggunakan:
- pencarian berdasarkan nama makanan atau pengguna;
- filter bulan;
- filter tahun.

### 7.3 Ringkasan analitik
Di bagian summary, sistem menampilkan:
- total prediksi/riwayat konsumsi;
- total kalori seluruh data;
- rata-rata confidence score;
- makanan yang paling sering dipilih.

### 7.4 Cara membaca hasil analitik
- Total prediksi menunjukkan seberapa sering fitur konsumsi dipakai.
- Total kalori membantu melihat beban nutrisi yang dicatat sistem.
- Confidence score menunjukkan kualitas hasil klasifikasi atau prediksi.
- Top foods membantu mengetahui makanan yang paling sering dicatat pengguna.

---

## 8. Melihat Laporan

Menu laporan menyediakan ringkasan performa serta aktivitas sistem secara bulanan.

### 8.1 Informasi yang tersedia
Admin dapat melihat:
- total kalori per bulan;
- jumlah pengguna baru per bulan;
- jumlah log aktivitas sistem;
- total pengguna terdaftar;
- total data makanan;
- jumlah pengguna aktif;
- aktivitas terbaru sistem.

### 8.2 Menggunakan filter tahun
Admin dapat memilih tahun tertentu untuk melihat laporan periode tertentu.

### 8.3 Kegunaan laporan
Laporan ini berguna untuk:
- memantau pertumbuhan pengguna;
- mengevaluasi penggunaan fitur;
- melihat tren konsumsi makanan;
- mendeteksi aktivitas sistem yang tidak wajar.

---

## 9. Keamanan dan Best Practice Admin

Agar panel admin aman dan stabil, admin disarankan untuk mengikuti praktik berikut:

- gunakan password yang kuat dan unik;
- jangan bagikan akun admin ke orang lain;
- logout setelah selesai bekerja;
- perbarui data makanan secara berkala;
- cek status akun pengguna yang bermasalah;
- jangan menghapus data penting tanpa pertimbangan.

### Tips keamanan
- Hindari login dari perangkat publik.
- Pastikan browser yang dipakai aman.
- Selalu cek apakah ada akun yang tidak wajar.
- Simpan data penting secara berkala.

---

## 10. Troubleshooting

### 10.1 Tidak bisa login
Coba cek:
- apakah email dan password benar;
- apakah akun memiliki role admin;
- apakah server Laravel berjalan;
- apakah session/browser masih valid.

### 10.2 Data tidak muncul di halaman admin
Cek hal-hal berikut:
- apakah database sudah terhubung;
- apakah data sudah tersimpan ke tabel yang benar;
- apakah ada error di log Laravel.

### 10.3 Data makanan tidak bisa disimpan
Biasanya disebabkan oleh:
- field wajib belum diisi;
- format angka tidak valid;
- nilai kurang dari batas minimal.

### 10.4 Panel admin terasa lambat
Langkah yang bisa dilakukan:
- cek performa server;
- batasi jumlah data yang ditampilkan secara sekaligus;
- pastikan database tidak terlalu besar atau tidak ada query yang berat.

---

## 11. Ringkasan Fitur Utama Admin

Panel admin AIFood mencakup fitur-fitur berikut:

- login/logout admin;
- dashboard ringkasan sistem;
- manajemen pengguna;
- manajemen data makanan;
- analisis prediksi konsumsi;
- laporan bulanan dan tahunan;
- kontrol akses berbasis role admin/user.

---

## 12. Penutup

Dengan panel admin ini, admin dapat mengelola aplikasi AIFood secara lebih terstruktur dan terkontrol. Pastikan setiap perubahan data dilakukan dengan hati-hati agar data pengguna, makanan, dan laporan tetap akurat.

Jika diperlukan, dokumen ini dapat dikembangkan lagi menjadi versi yang lebih formal, misalnya dilengkapi dengan screenshot, flowchart, atau SOP operasional harian.
