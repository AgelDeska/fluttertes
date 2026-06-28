# Master Prompt — Capstone Project AIFood
## Struktur: aifood_app (Flutter) + aifood_backend (Laravel) + kalori (referensi model)

> Lokasi project: `D:\Agel Deska Wisamulya\Kuliah\Capstone Project\`
> ```
> Capstone Project/
> ├── aifood_app/        ← Flutter (mobile, role: user)
> ├── aifood_backend/    ← Laravel (API + Admin Panel, role: admin & backend untuk user)
> └── kalori/            ← Repo referensi (HANYA diambil model .tflite + labels.txt)
> ```

---

## 📌 PROMPT 0 — Konteks Sistem (selalu sertakan di awal sesi baru)

```
Saya sedang membangun Capstone Project bernama AIFood dengan judul:
"Sistem Klasifikasi Makanan Indonesia Dan Estimasi Kalori Menggunakan
MobileNetV2 Dengan Rekomendasi Keseimbangan Gizi Pada Aplikasi Mobile"

STRUKTUR FOLDER PROJECT (lokasi: D:\Agel Deska Wisamulya\Kuliah\Capstone Project\):
- aifood_app/      → Project Flutter (mobile app, khusus role user)
- aifood_backend/  → Project Laravel (API untuk Flutter + Admin Panel web,
                      dijalankan dengan php artisan serve --host=0.0.0.0,
                      BUKAN di htdocs XAMPP)
- kalori/          → Repo referensi dari github.com/ali-susanto/kalori,
                      HANYA diambil file model_unquant.tflite dan labels.txt
                      sebagai model sementara/prototype

DATABASE: MySQL via XAMPP (database name: aifood_db), diakses Laravel lewat
Eloquent ORM. Flutter TIDAK PERNAH konek langsung ke MySQL — selalu lewat
REST API Laravel.

MODEL ML: model_unquant.tflite dari repo kalori (sudah diverifikasi: input
[1,224,224,3] float32, output [1,10] float32, basis MobileNet/Teachable
Machine) dipakai SEMENTARA sebagai prototype, sambil model MobileNetV2 hasil
training sendiri di Jupyter Notebook masih disiapkan. Preprocessing WAJIB
pakai normalisasi [0,1] (pixel/255.0), BUKAN formula [-1,1] dari kode asli
repo (yang itu untuk arsitektur SSD lama).

ARSITEKTUR FLUTTER: Clean Architecture 4 layer (core, data, domain,
presentation) dengan BLoC/Cubit untuk state management.

ARSITEKTUR LARAVEL: satu project dua peran — routes/api.php untuk Flutter
(autentikasi Sanctum/JWT), routes/web.php + Filament untuk Admin Panel
(role admin, diakses lewat browser).

Tolong selalu ingatkan saya jika:
1. Saya mencoba memakai data nutrisi dari repo kalori sebagai data final
   tanpa validasi TKPI 2019
2. Saya mencoba mengklaim model dari repo kalori sebagai hasil training
   sendiri di laporan
3. Ada kode yang mencoba membuat Flutter konek langsung ke MySQL
```

---

## 🅻 BAGIAN A — LARAVEL (aifood_backend) — Backend + Admin Panel

### A1 — Setup Awal Project

```
Saya berada di folder D:\Agel Deska Wisamulya\Kuliah\Capstone Project\
Tolong berikan langkah lengkap setup project Laravel bernama aifood_backend
di folder ini, dengan:

1. Command composer create-project yang tepat untuk folder ini
2. Konfigurasi .env untuk MySQL via XAMPP:
   - DB_DATABASE=aifood_db
   - DB_USERNAME=root
   - DB_PASSWORD= (kosong, default XAMPP)
3. Command untuk menjalankan server dengan php artisan serve
   --host=0.0.0.0 --port=8000 (supaya bisa diakses dari HP fisik di WiFi
   yang sama)
4. Install Laravel Sanctum untuk autentikasi API (dipakai Flutter)
5. Install Laravel Filament untuk Admin Panel (diakses browser)
6. Cek requirement PHP minimal 8.1 untuk Filament — beri instruksi jika
   versi PHP XAMPP saya kurang
```

### A2 — Migration Database (5 Tabel)

```
Buatkan migration Laravel lengkap untuk 5 tabel berikut di aifood_backend,
sesuai skema yang sudah saya rancang:

1. Modifikasi tabel users (bawaan Laravel) — tambahkan kolom:
   usia (tinyint), jenis_kelamin (enum L/P), berat_badan (decimal 5,2),
   tinggi_badan (decimal 5,2), tingkat_aktivitas (enum sedentary/light/
   moderate/active), bmr (decimal 7,2), tdee (decimal 7,2),
   status (enum aktif/nonaktif default aktif)

2. Tabel user_roles: id, user_id (FK ke users, cascade delete),
   role (enum user/admin default user)

3. Tabel food_data: id, kode_tkpi (varchar 20 nullable), nama_makanan
   (varchar 150), kalori_per_100g (decimal 6,2), protein_per_100g
   (decimal 6,2 default 0), lemak_per_100g (decimal 6,2 default 0),
   karbohidrat_per_100g (decimal 6,2 default 0), serat_per_100g
   (decimal 6,2 default 0), label_ml (varchar 100 nullable, untuk
   mapping ke output model ML)

4. Tabel consumption_history: id, user_id (FK), food_id (FK ke food_data),
   porsi_gram (decimal 6,2), kalori (decimal 7,2), protein (decimal 6,2),
   lemak (decimal 6,2), karbohidrat (decimal 6,2), confidence_score
   (decimal 5,2 nullable), waktu_konsumsi (datetime default now)

5. Tabel akg_standards: id, usia_min (tinyint), usia_max (tinyint),
   jenis_kelamin (enum L/P), akg_kalori (decimal 6,2), akg_protein
   (decimal 6,2), akg_lemak (decimal 6,2), akg_karbohidrat (decimal 6,2)

6. Tabel activity_logs: id, user_id (FK nullable, set null on delete),
   aksi (varchar 100), target (varchar 150 nullable),
   status (enum success/error default success), created_at

Tambahkan index pada consumption_history(user_id, waktu_konsumsi) dan
food_data(label_ml).

Setelah migration, buatkan juga Model Eloquent untuk masing-masing tabel
beserta relasinya (User hasMany ConsumptionHistory, FoodData hasMany
ConsumptionHistory, dst).
```

### A3 — Seeder Data Awal

```
Buatkan 2 Seeder Laravel di aifood_backend:

1. AkgStandardSeeder — isi data AKG sesuai Permenkes No. 28 Tahun 2019
   untuk kelompok usia dan jenis kelamin umum (minimal kelompok usia
   19-29, 30-49, 50-64 tahun untuk laki-laki dan perempuan)

2. FoodDataSeeder — isi 10 data makanan berikut SEBAGAI DATA SEMENTARA
   dari referensi repo eksternal (BUKAN dari TKPI 2019, beri komentar
   peringatan di kode bahwa data ini wajib divalidasi ulang sebelum
   jadi data final skripsi):

   nama_makanan | kalori_per_100g | protein | lemak | karbohidrat | label_ml
   Bakso          | 114 | 5.3   | 3     | 16.4 | Bakso
   Gado-gado      | 137 | 6.1   | 3.2   | 21   | Gado-gado
   Mie Ayam       | 102 | 6.2   | 3.9   | 10.5 | Mie Ayam
   Martabak Telor | 278 | 5.1   | 8.6   | 45   | Martabak Telor
   Ketoprak       | 153 | 7.9   | 7.7   | 13   | Ketoprak
   Rendang        | 193 | 22.6  | 7.9   | 7.8  | Rendang
   Soto Betawi    | 135 | 2.5   | 8.8   | 11.5 | Soto Betawi
   Gulai Kambing  | 126 | 4.2   | 9.4   | 6.2  | Gulai Kambing
   Semur Jengkol  | 212 | 6     | 10    | 29.1 | Semur Jengkol
   Sate           | 225 | 19.54 | 14.82 | 14.82| Sate

   Tambahkan kode_tkpi = null untuk semua (karena belum divalidasi TKPI)

3. AdminUserSeeder — buat 1 akun admin default (email: admin@aifood.test,
   password: yang aman) dan assign role admin di tabel user_roles
```

### A4 — API untuk Flutter (routes/api.php)

```
Buatkan Controller API Laravel di aifood_backend menggunakan Sanctum untuk
autentikasi token, dengan endpoint berikut:

AuthController (app/Http/Controllers/Api/AuthController.php):
- POST /api/auth/register — terima nama, email, password, usia,
  jenis_kelamin, berat_badan, tinggi_badan, tingkat_aktivitas.
  Validasi email unik, hash password dengan bcrypt, hitung BMR otomatis
  pakai formula Harris-Benedict, hitung TDEE (BMR x faktor aktivitas),
  simpan ke tabel users, assign role 'user' default ke user_roles,
  return token Sanctum
- POST /api/auth/login — validasi email+password, return token Sanctum
  beserta data role user
- POST /api/auth/logout — revoke token aktif

UserController (app/Http/Controllers/Api/UserController.php):
- GET /api/user/profile — return data profil user yang sedang login
  (pakai middleware auth:sanctum)
- PUT /api/user/profile — update data profil, hitung ulang BMR & TDEE
  otomatis setelah update

FoodController (app/Http/Controllers/Api/FoodController.php):
- GET /api/food — return semua data food_data
- GET /api/food/search?q={keyword} — cari berdasarkan nama_makanan ATAU
  label_ml (untuk pencarian dari hasil klasifikasi ML), gunakan LIKE query
  dan fallback ke pencarian case-insensitive tanpa spasi jika exact match
  tidak ditemukan

HistoryController (app/Http/Controllers/Api/HistoryController.php):
- POST /api/history — simpan entri konsumsi baru (user_id dari token,
  food_id, porsi_gram, hitung kalori/protein/lemak/karbohidrat otomatis
  di backend berdasarkan porsi x nilai per 100g dari food_data,
  confidence_score opsional)
- GET /api/history?period=today|week|month — return riwayat user yang
  login sesuai filter periode
- DELETE /api/history/{id} — hapus entri riwayat (pastikan hanya bisa
  hapus milik sendiri, cek user_id cocok dengan token)

StatisticsController (app/Http/Controllers/Api/StatisticsController.php):
- GET /api/statistics?period= — return agregat: total kalori per hari,
  rata-rata, breakdown nutrisi, top 5 makanan favorit user tersebut

AkgController (app/Http/Controllers/Api/AkgController.php):
- GET /api/akg — return standar AKG yang sesuai dengan usia dan jenis
  kelamin user yang sedang login

Daftarkan semua route ini di routes/api.php dengan prefix /api dan
middleware auth:sanctum untuk semua kecuali register & login.
Pastikan response format JSON konsisten: {"success": bool, "message":
string, "data": object|array|null}
```

### A5 — Admin Panel dengan Filament

```
Setup Laravel Filament di aifood_backend untuk Admin Panel dengan:

1. Generate Filament Resource untuk:
   - UserResource — tabel list semua user dengan kolom nama, email, role,
     status, tanggal daftar. Form create/edit termasuk field untuk ubah
     role (dropdown user/admin) dan toggle status aktif/nonaktif.
     Tambahkan action custom "Lihat Riwayat Konsumsi" yang membuka
     halaman detail riwayat user tersebut
   - FoodDataResource — tabel list semua data makanan dengan search by
     nama_makanan/kode_tkpi, kolom kalori/protein/lemak/karbohidrat per
     100g, form create/edit dengan validasi semua nilai numerik >= 0.
     Tambahkan filter "Belum Tervalidasi TKPI" untuk data yang
     kode_tkpi-nya masih null (data sementara dari repo eksternal)
   - ConsumptionHistoryResource — read-only table untuk admin lihat
     semua riwayat konsumsi semua user, dengan filter by user dan
     rentang tanggal

2. Buatkan Widget Dashboard (app/Filament/Widgets/):
   - StatsOverviewWidget — card jumlah total user, food_data, total
     klasifikasi (count consumption_history), rata-rata confidence_score
   - UserRegistrationChart — line chart pengguna baru per hari (7 hari
     terakhir), pakai Filament ChartWidget

3. Pastikan halaman admin hanya bisa diakses oleh user dengan role admin
   (cek lewat user_roles table), redirect/tolak akses untuk role user
```

---

## 📱 BAGIAN B — FLUTTER (aifood_app)

### B1 — Setup Awal & Koneksi ke Laravel

```
Saya membuat project Flutter bernama aifood_app di folder
D:\Agel Deska Wisamulya\Kuliah\Capstone Project\aifood_app

Backend Laravel saya (aifood_backend) dijalankan dengan
php artisan serve --host=0.0.0.0 --port=8000

Buatkan:
1. Struktur folder lib/ lengkap (core, data, domain, presentation) sesuai
   Clean Architecture
2. lib/core/constants/app_constants.dart dengan base URL API yang BISA
   diganti mudah antara mode development (IP lokal komputer, contoh
   192.168.1.5:8000) dan kalau nanti perlu mode lain
3. lib/data/remote/api_client.dart menggunakan package dio, dengan
   interceptor yang otomatis menambahkan header Authorization Bearer
   token dari SharedPreferences (token didapat setelah login Sanctum)
4. Tambahkan interceptor yang menangani response 401 (token expired/
   invalid) dengan redirect otomatis ke halaman login
```

### B2 — Integrasi Model ML dari Repo `kalori`

```
Saya sudah menyalin 2 file dari repo referensi kalori
(github.com/ali-susanto/kalori) ke project saya:
- aifood_app/assets/ml/model_unquant.tflite
- aifood_app/assets/ml/labels.txt

SPESIFIKASI MODEL (sudah saya verifikasi langsung pakai TensorFlow):
- Input tensor: [1, 224, 224, 3], dtype float32
- Output tensor: [1, 10], dtype float32 (raw score per kelas)
- Format labels.txt: per baris "0 Bakso", "1 Gado-gado", dst (index +
  spasi + nama, perlu di-strip index-nya)
- 10 kelas: Bakso, Gado-gado, Mie Ayam, Martabak Telor, Ketoprak,
  Rendang, Soto Betawi, Gulai Kambing, Semur Jengkol, Sate

PREPROCESSING WAJIB (PENTING — jangan pakai formula lain):
- Resize ke 224x224
- Normalisasi: nilai_piksel / 255.0 (rentang [0.0, 1.0])
- JANGAN pakai (piksel - 127.5) / 127.5 — itu formula untuk model lain,
  model ini confirmed Keras Sequential standar yang pakai normalisasi
  [0,1]

Buatkan:
1. lib/domain/repositories/ml_repository.dart — abstract class dengan
   method classifyImage(File image) return Either<Failure,
   ClassificationResult>
2. lib/data/repositories/ml_repository_impl.dart — implementasi lengkap:
   load Interpreter dari asset dengan tflite_flutter, parse labels.txt
   (strip prefix angka+spasi), method classifyImage yang melakukan
   preprocessing sesuai spesifikasi di atas, jalankan inferensi, ambil
   top-3 hasil dengan confidence masing-masing
3. lib/data/models/classification_result.dart pakai freezed dengan field
   label (String), confidence (double), top3 (List<PredictionItem>),
   isLowConfidence (bool, true jika confidence < 0.7)
4. lib/domain/usecases/ml/load_model_usecase.dart dan
   classify_food_usecase.dart sebagai jembatan tipis ke repository

Tambahkan komentar di kode bahwa model ini adalah model sementara dari
referensi eksternal untuk keperluan prototype, bukan hasil training
sendiri.
```

### B3 — BLoC & Halaman Kamera

```
Buatkan lib/presentation/bloc/classify/ (classify_bloc.dart,
classify_event.dart, classify_state.dart) dengan:

EVENTS: LoadMLModel, ImageCaptured(File image), ManualLabelSelected(String)
STATES: ClassifyInitial, ModelLoading, ModelLoaded, ModelLoadError,
ClassifyInProgress, ClassifySuccess(result), 
ClassifyLowConfidence(result, top3Labels), ClassifyError(message)

Lalu update lib/presentation/pages/classify/camera_page.dart:
1. Dispatch LoadMLModel saat halaman dibuka, disable tombol shutter
   sampai status ModelLoaded
2. Setelah foto diambil (kamera/galeri), dispatch ImageCaptured
3. BlocListener menangani transisi: ClassifyInProgress tampilkan loading
   overlay "Menganalisis makanan...", ClassifySuccess navigasi ke
   result_page.dart, ClassifyLowConfidence tampilkan bottom sheet pilihan
   top3Labels atau opsi input manual, ClassifyError tampilkan SnackBar

Gunakan ClassifyFoodUseCase dan LoadModelUseCase yang sudah dibuat
sebelumnya.
```

### B4 — Hubungkan ke Estimasi Kalori (API Laravel)

```
Setelah dapat label hasil klasifikasi dari model TFLite, buatkan flow
lengkap berikut yang menghubungkan ke backend Laravel aifood_backend:

1. lib/data/repositories/food_repository_impl.dart — method
   searchFoodByLabel(String label) yang memanggil
   GET {baseUrl}/api/food/search?q={label} ke Laravel, parsing response
   JSON ke FoodModel

2. lib/presentation/pages/classify/result_page.dart yang menerima
   ClassificationResult, lalu otomatis cari data nutrisi lewat
   FoodRepository, tampilkan form input porsi (gram)

3. lib/domain/usecases/nutrition/estimate_calories_usecase.dart yang
   menghitung kalori/protein/lemak/karbohidrat berdasarkan porsi yang
   diinput (formula: nilai_per_100g x porsi/100), LALU memanggil
   POST {baseUrl}/api/history untuk menyimpan ke Laravel/MySQL

4. Tampilkan hasil akhir di halaman nutrition_result_page.dart sesuai
   desain yang sudah direncanakan sebelumnya (ring chart, breakdown
   nutrisi, tombol lihat rekomendasi gizi)

Pastikan field confidence_score dari hasil klasifikasi ML ikut dikirim
ke endpoint POST /api/history untuk keperluan tracking performa model
di Admin Panel nanti.
```

---

## 🔁 BAGIAN C — VALIDASI END-TO-END

### C1 — Testing Alur Lengkap

```
Tolong buatkan checklist testing manual untuk memverifikasi integrasi
aifood_app + aifood_backend + model dari kalori sudah berjalan benar:

1. Backend Laravel jalan di port 8000, bisa diakses dari Postman
2. Registrasi user baru lewat Flutter berhasil tersimpan di MySQL
   (cek lewat phpMyAdmin atau Filament admin panel)
3. Login berhasil, token Sanctum tersimpan di SharedPreferences Flutter
4. Model TFLite berhasil di-load saat halaman kamera dibuka (cek di
   debug console tidak ada error)
5. Foto makanan (misal Bakso) berhasil diklasifikasi, label yang
   dihasilkan match dengan salah satu dari 10 kelas
6. Hasil klasifikasi berhasil dicari ke endpoint /api/food/search dan
   ditemukan data nutrisinya
7. Setelah input porsi, hasil estimasi kalori tersimpan ke
   consumption_history (cek di Filament admin panel)
8. Riwayat konsumsi muncul di halaman history Flutter
9. Login sebagai admin di Filament panel (localhost:8000/admin) bisa
   melihat data user dan riwayat yang baru dibuat

Sebutkan juga kemungkinan error yang sering terjadi di tahap ini
(misal: CORS, koneksi HP ke IP lokal, format response JSON tidak
sesuai) dan cara mengatasinya.
```

---

## ⚠️ PENGINGAT — Sertakan di Setiap Sesi Baru

```
Catatan untuk seluruh pengembangan project AIFood ini:

1. Model model_unquant.tflite dari repo kalori adalah model SEMENTARA
   untuk prototype — bukan hasil training MobileNetV2 saya sendiri.
   Saat menulis BAB III/BAB IV, model ini TIDAK BOLEH diklaim sebagai
   kontribusi penelitian.

2. Data nutrisi 10 makanan dari repo kalori adalah data SEMENTARA tanpa
   sumber TKPI 2019 — kolom kode_tkpi sengaja null untuk menandai ini.
   Wajib diganti/divalidasi dengan TKPI 2019 resmi sebelum jadi data
   final.

3. Flutter (aifood_app) TIDAK PERNAH konek langsung ke MySQL — semua
   lewat REST API Laravel (aifood_backend).

4. Admin Panel HANYA ada di Laravel Filament (web), TIDAK ADA halaman
   admin sama sekali di Flutter.

5. Backend dijalankan manual dengan php artisan serve --host=0.0.0.0
   --port=8000 — bukan di htdocs XAMPP. XAMPP hanya untuk service MySQL.
```
