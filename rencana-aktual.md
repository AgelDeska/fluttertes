# Rencana Aktual

## Ringkasan kondisi project saat ini
Aifood adalah project gabungan Flutter + Laravel. Flutter app sudah punya banyak fitur yang dibangun: autentikasi, dashboard, klasifikasi gambar, riwayat, dan profil. Backend Laravel juga sudah punya API, model, migrasi, dan kontroler utama. Namun belum siap pakai end-to-end: beberapa halaman Flutter masih placeholder, backend menunjukkan masalah Sanctum / tabel token, dan beberapa flow belum terverifikasi secara manual.

## Apa yang SUDAH berjalan dengan baik
- `aifood_app` adalah aplikasi Flutter dengan struktur nyata: `lib/core`, `lib/data`, `lib/domain`, `lib/presentation`.
- `pubspec.yaml` berisi dependensi lengkap untuk state management, HTTP, ML, DI, routing, kamera, dan serialisasi.
- `aifood_backend` adalah aplikasi Laravel 12 dengan `composer.json` dan route API/web.
- API routes terdaftar dan `php artisan route:list` berjalan:
  - `POST api/auth/register`, `POST api/auth/login`, `POST api/auth/logout`
  - `GET api/user/profile`, `PUT api/user/profile`
  - `GET api/food`, `GET api/food/search`, `GET api/food/{id}`
  - `POST api/history`, `GET api/history`, `DELETE api/history/{id}`
  - `GET api/statistics`, `GET api/akg`
- TFLite integration di Flutter sudah ada: `assets/ml/mobilenetv2_food.tflite`, `assets/ml/labels.txt`, `TFLiteService`, `MLRepositoryImpl`, dan `ImageUtils`.
- API client di Flutter terhubung ke backend dengan `Dio` dan `ApiClient`; base URL terkonfigurasi untuk `127.0.0.1:8000/api` dan `10.0.2.2:8000/api`.
- Backend models dan relasi utama terlihat lengkap: `User`, `FoodData`, `ConsumptionHistory`, `UserRole`, `AkgStandard`, `ActivityLog`.
- Controllers API utama berisi logic nyata, bukan stub: auth, food, history, user, statistics, AKG.

## Apa yang ADA tapi belum lengkap / belum tersambung
### Flutter
- Halaman yang sudah ada tapi belum full feature:
  - `SplashPage`: placeholder teks sederhana.
  - `NutritionResultPage`: hanya teks placeholder, belum ada data hasil.
  - `RecommendationPage`: teks placeholder.
  - `StatisticsPage`: placeholder tanpa pemanggilan use case atau data nyata.
  - `ForgotPasswordPage`: ada route tapi tombol `Forgot Password?` di login page tidak mempunyai aksi.
- `ManualInputPage` hanya menyalin teks ke halaman hasil klasifikasi, tidak ada integrasi khusus ke backend.
- `HistoryPage` menampilkan riwayat dan filter, namun belum ada aksi hapus riwayat di UI.
- `ProfilePage` dan `EditProfilePage` dibangun, tetapi field `gender`/`age`/`weight`/`height` dikelola secara manual di UI.
- `StatisticsCubit` belum diimplementasi dengan panggilan use case sesungguhnya (`TODO` ada di kode).
- `TFLiteService.unloadModel()` masih TODO cleanup.

### Laravel
- Tidak ada jejak `Filament` di repo; tidak ada resource / pakai filament.
- `config/sanctum.php` custom tidak ditemukan, jadi konfigurasi kemungkinan default vendor.
- `config/auth.php` hanya mendefinisikan guard `web`; API masih memakai `auth:sanctum` middleware.
- Admin panel web ada struktur login/dashboard, tetapi belum ada admin management lengkap.

## Apa yang BELUM ada sama sekali dibanding rencana awal
- Filament admin resources tidak ada.
- Halaman statistik dan rekomendasi belum diimplementasikan secara fungsional.
- Tidak ada validasi request konsisten via FormRequest; backend masih pake `Validator::make()` langsung.
- Belum ada bukti bahwa backend admin web dan API auth telah diuji end-to-end.

## Daftar error yang ditemukan (diurutkan dari paling blocking)
1. Laravel: `storage/logs/laravel.log` menunjukkan `Trait "Laravel\Sanctum\HasApiTokens" not found` di `aifood_backend/app/Models/User.php:12`.
   - Kemungkinan sebab: autoload/vendor package Sanctum tidak ditemukan oleh runtime atau environment composer belum ter-load dengan benar.
   - Urgensi: blocking untuk auth API karena user token tidak bisa dibuat.
2. Laravel: `storage/logs/laravel.log` menunjukkan `SQLSTATE[42S02]: Base table or view not found: personal_access_tokens` saat `createToken()`.
   - Kemungkinan sebab: migrasi `personal_access_tokens` belum dijalankan pada database yang sedang dipakai, atau koneksi DB mengarah ke DB berbeda.
   - Urgensi: blocking untuk endpoint auth/logout/login/register yang menggunakan Sanctum token.
3. Flutter: `flutter analyze` menghasilkan 7 issue.
   - `Unused import` di `lib/presentation/pages/home/home_page.dart`.
   - `deprecated_member_use` di `lib/presentation/pages/profile/profile_page.dart` (`withOpacity` deprecated).
   - Urgensi: minor jika hanya warning/info, tapi perlu dibersihkan.
4. Flutter / backend mismatch potensi: tidak ditemukan mismatch nama field request di kode yang dianalisis.
   - Register/login/update/profile/history fields terlihat konsisten.
   - Urgensi: tidak ada masalah nyata terdeteksi.

## Rekomendasi urutan perbaikan
1. Perbaiki backend Sanctum / database terlebih dulu.
   - Pastikan `composer install` dijalankan dalam folder backend jika belum.
   - Verifikasi autoload vendor dan package `Laravel\Sanctum\HasApiTokens` bisa ditemukan.
   - Jalankan migrasi untuk database yang benar dan pastikan tabel `personal_access_tokens` ada.
   - Periksa file `.env` / `DB_CONNECTION` agar sesuai dengan environment yang digunakan (log saat ini menunjukkan MySQL `aifood_db`, sementara `.env.example` default ke sqlite).
2. Pastikan API auth berhasil.
   - Uji `POST api/auth/register`, `POST api/auth/login`, `POST api/auth/logout`.
   - Pastikan `Authorization: Bearer ...` bekerja untuk middleware `auth:sanctum`.
3. Perbaiki halaman Flutter kosong dan incomplete flow.
   - Implementasikan `StatisticsPage` dan `StatisticsCubit` dengan backend `api/statistics`.
   - Lengkapi `NutritionResultPage` dan `RecommendationPage` jika memang dimaksud sebagai fitur utama.
   - Tambahkan aksi pada `Forgot Password?` atau hapus jika tidak disiapkan.
4. Selesaikan klasifikasi dan history end-to-end.
   - Pastikan `CameraPage` / `ResultPage` dapat menyimpan konsumsi makanan dan backend menerima `food_id`, `porsi_gram`, `confidence_score`.
   - Validasi bahwa `HistoryPage`/`HistoryDetailPage` menampilkan data yang sama dengan response backend.
5. Bersihkan warning Flutter.
   - Hapus import yang tidak terpakai.
   - Ganti `withOpacity` dengan `withValues()` di `profile_page.dart`.
6. Verifikasi manual end-to-end.
   - Jalankan app Flutter dengan backend hidup di `http://127.0.0.1:8000/api` atau emulator di `10.0.2.2:8000/api`.
   - Uji register/login, ambil profile, daftar makanan, simpan riwayat, tampilkan statistik.

## Catatan penting
- Laporan ini hanya berdasarkan kode dan hasil analisis statis/log yang tersedia, bukan pengujian runtime penuh.
- Ada beberapa status yang perlu verifikasi manual, terutama apakah API backend benar-benar berhasil melakukan login/register dan token auth setelah migrasi dilakukan.
- Jika `storage/logs` error masih muncul setelah migrasi, perlu cek environment `composer`/`vendor` dan autoload Laravel.
