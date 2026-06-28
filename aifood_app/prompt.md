# Sistem Klasifikasi Makanan Indonesia & Estimasi Kalori
## Dokumen Lengkap: Prompt Sistem + Struktur Folder Flutter

---

## 📌 DAFTAR ISI

1. [Prompt Sistem Lengkap](#1-prompt-sistem-lengkap)
2. [Arsitektur Keseluruhan](#2-arsitektur-keseluruhan)
3. [Struktur Folder Flutter (lib/)](#3-struktur-folder-flutter-lib)
4. [Struktur Folder Assets](#4-struktur-folder-assets)
5. [Skema Database MySQL](#5-skema-database-mysql)
6. [Struktur Project Training (Jupyter Notebook)](#6-struktur-project-training-jupyter-notebook)
7. [Struktur Project Web Admin (React)](#7-struktur-project-web-admin-react)
8. [Dependencies (pubspec.yaml)](#8-dependencies-pubspecyaml)
9. [API Endpoint Reference](#9-api-endpoint-reference)

---

## 1. PROMPT SISTEM LENGKAP

```
Bangun sistem klasifikasi makanan Indonesia dan estimasi kalori dengan
rekomendasi keseimbangan gizi pada aplikasi mobile, dengan spesifikasi:

KONTEKS PENELITIAN:
- Judul: "Sistem Klasifikasi Makanan Indonesia Dan Estimasi Kalori
  Menggunakan MobileNetV2 Dengan Rekomendasi Keseimbangan Gizi Pada
  Aplikasi Mobile"
- Metodologi pengembangan: Waterfall (Analisis Kebutuhan → Desain &
  Perancangan → Pembuatan Kode Program → Pengujian)
- Target: Mobile (Flutter, Android) untuk user + Web Admin (React)
  untuk admin — dua project terpisah, satu backend bersama

MACHINE LEARNING:
- Model: MobileNetV2 (transfer learning, pretrained ImageNet)
- Pendekatan: Fase 1 feature extraction (freeze base) → Fase 2
  fine-tuning (unfreeze 30 layer terakhir, learning rate kecil)
- Preprocessing: resize 224×224 piksel, normalisasi piksel [0,1],
  konversi ke tensor NHWC [1,224,224,3]
- Deployment: konversi ke TensorFlow Lite (TFLite) dengan
  post-training quantization INT8, dijalankan ON-DEVICE tanpa
  koneksi internet (tflite_flutter)
- Threshold confidence: 70% — jika di bawah, fallback ke input
  manual nama makanan
- Output: Top-3 prediksi kelas + confidence score per kelas
- Evaluasi: accuracy, precision, recall, F1-score, confusion matrix

ESTIMASI KALORI & NUTRISI:
- Sumber data: Tabel Komposisi Pangan Indonesia (TKPI) 2019, dari
  Kementerian Kesehatan RI — kalori, protein, lemak, karbohidrat,
  serat per 100 gram bahan makanan
- Pendekatan: input porsi manual oleh user
- Formula: nilai_hasil = (nilai_per_100g × porsi_gram) / 100
- Rekomendasi gizi mengacu pada Angka Kecukupan Gizi (AKG) sesuai
  Permenkes No. 28 Tahun 2019, berdasarkan usia & jenis kelamin
- Kebutuhan kalori harian (TDEE) dihitung dari BMR (Harris-Benedict)
  dikali faktor aktivitas fisik

ARSITEKTUR PERANGKAT LUNAK:
- Pattern: Clean Architecture 4 layer (presentation, domain, data,
  core) dengan dependency rule satu arah
- State management: BLoC/Cubit (flutter_bloc)
- Bahasa mobile: Kotlin-equivalent menggunakan Dart/Flutter
- Database: MySQL (relasional), diakses Flutter HANYA melalui
  REST API — tidak ada koneksi langsung dari mobile ke database
- Backend API: Laravel atau FastAPI (memvalidasi role user/admin
  di setiap endpoint sensitif via middleware)
- Autentikasi: JWT token, role-based access control (RBAC) dengan
  2 role: user (akses mobile) dan admin (akses web admin SAJA —
  tidak ada UI admin di Flutter)

FITUR UTAMA (USER — MOBILE):
1. Registrasi & Login (+ lupa password via email OTP)
2. Identifikasi makanan via kamera/galeri → preprocessing →
   inferensi MobileNetV2 → hasil top-3 + confidence
3. Input porsi (gram) → estimasi kalori & nutrisi dari TKPI 2019
4. Rekomendasi keseimbangan gizi berdasarkan AKG (status per
   nutrisi: Kurang <80% / Cukup 80-110% / Lebih >110%)
5. Riwayat konsumsi (filter harian/mingguan/bulanan, hapus entri)
6. Statistik pribadi (tren kalori, distribusi nutrisi, makanan
   favorit, distribusi waktu makan)
7. Kelola profil (data diri, hitung ulang BMR/TDEE otomatis)
8. Dashboard ringkasan kalori harian real-time

FITUR UTAMA (ADMIN — WEB, TERPISAH DARI FLUTTER):
1. Dashboard sistem (metrik pengguna, klasifikasi, akurasi model)
2. Manajemen pengguna (CRUD, ubah role RBAC, aktifkan/nonaktifkan)
3. Kelola data makanan TKPI (CRUD, import/export CSV)
4. Statistik sistem (tren penggunaan, DAU, distribusi gizi user)
5. Monitor performa model ML (accuracy/precision/recall/F1,
   confusion matrix, kelas confidence rendah yang perlu ditinjau)
6. Log aktivitas & audit trail
7. Pengaturan sistem (threshold confidence, backup database)

DESAIN VISUAL:
- Warna brand: Teal (#14B8A6/#0D9488), aksen ungu untuk ML,
  amber untuk warning, rose untuk danger, hijau untuk success
- Font: Plus Jakarta Sans / Inter (UI), JetBrains Mono (angka/kode)
- Mobile: light/system theme, border radius 10-16px, card-based
- Web admin: dark theme, sidebar navigation, data-dense tables
  dengan chart (Chart.js / fl_chart)

CONSTRAINT PENTING:
- Tidak ada akses internet wajib untuk fitur klasifikasi (on-device)
- Tidak ada akses internet wajib untuk preprocessing/inferensi
- WAJIB ada koneksi internet untuk: auth, sinkronisasi riwayat,
  data TKPI terbaru, dan statistik (karena backend MySQL terpisah)
- Admin TIDAK memiliki akses ke aplikasi Flutter — admin panel
  100% berbasis web terpisah
- Dataset citra makanan terbatas pada makanan Indonesia
- Sistem berjalan minimum Android 8.0 (API Level 26)
```

---

## 2. ARSITEKTUR KESELURUHAN

```
┌─────────────────────┐         ┌──────────────────────┐
│   FLUTTER MOBILE     │  REST   │    WEB ADMIN (React)  │
│   (role: user)       │◄──API──►│   (role: admin)       │
│   Android/iOS        │  JSON   │   Browser desktop     │
└──────────┬───────────┘         └───────────┬───────────┘
           │                                  │
           │         ┌────────────────┐       │
           └────────►│  Backend API   │◄──────┘
                      │ Laravel/FastAPI│
                      └────────┬───────┘
                               │ SQL
                               ▼
                      ┌────────────────┐
                      │  MySQL Database │
                      └────────────────┘

           ┌─────────────────────────────┐
           │  Jupyter Notebook (terpisah) │
           │  Training MobileNetV2        │
           │  → export .tflite + labels   │
           └──────────────┬───────────────┘
                           │ copy manual
                           ▼
              assets/ml/ (Flutter Mobile)
```

**Catatan kunci:** TFLite model berjalan **on-device** di Flutter — tidak pernah dikirim ke backend. Backend MySQL hanya menangani data terstruktur (user, riwayat, TKPI, AKG) yang dipakai bersama oleh mobile dan web admin.

---

## 3. STRUKTUR FOLDER FLUTTER (lib/)

```
lib/
├── main.dart                                  # Entry point — init DI, load TFLite model
├── injection.dart                             # Konfigurasi get_it + injectable
│
├── core/                                      # Utilitas & konfigurasi global
│   ├── constants/
│   │   ├── app_constants.dart                 # Base URL API, threshold confidence (70%)
│   │   ├── route_constants.dart               # Named routes (tanpa rute admin)
│   │   └── db_constants.dart                  # Nama tabel referensi (untuk parsing API)
│   ├── theme/
│   │   ├── app_theme.dart                     # Light & dark theme (Material 3)
│   │   ├── app_colors.dart                    # Palet warna (teal, purple, amber, rose)
│   │   └── app_text_styles.dart                # Typografi terpusat
│   ├── router/
│   │   └── app_router.dart                    # GoRouter — guard berdasarkan token JWT
│   ├── error/
│   │   ├── failures.dart                      # Failure: NetworkFailure, MLFailure, AuthFailure
│   │   └── exceptions.dart                    # Custom exception per kasus
│   └── utils/
│       ├── calorie_calculator.dart            # kalori = (nilai/100g) × porsi
│       ├── bmr_calculator.dart                # Harris-Benedict + TDEE
│       ├── image_utils.dart                   # Resize 224×224, normalisasi, ByteBuffer
│       └── date_utils.dart                    # Format tanggal, filter periode
│
├── data/                                      # Layer data
│   ├── remote/                                # Komunikasi ke backend MySQL via REST API
│   │   ├── api_client.dart                    # Setup Dio + interceptor JWT
│   │   ├── auth_remote_datasource.dart        # POST /auth/login, /auth/register
│   │   ├── food_remote_datasource.dart        # GET /food, /food/search
│   │   ├── history_remote_datasource.dart     # GET/POST/DELETE /history
│   │   ├── user_remote_datasource.dart        # GET/PUT /user/profile
│   │   └── statistics_remote_datasource.dart  # GET /statistics
│   ├── local/
│   │   └── preferences/
│   │       └── session_prefs.dart             # Simpan/baca JWT token (SharedPreferences)
│   ├── models/                                # Model data (freezed, fromJson/toJson)
│   │   ├── user_model.dart
│   │   ├── food_model.dart
│   │   ├── history_model.dart
│   │   ├── nutrition_result.dart              # Hasil estimasi kalori & nutrisi
│   │   ├── classification_result.dart         # Hasil inferensi MobileNetV2 (lokal)
│   │   ├── akg_model.dart
│   │   └── statistics_model.dart
│   └── repositories/                          # Implementasi kontrak domain
│       ├── auth_repository_impl.dart
│       ├── food_repository_impl.dart
│       ├── history_repository_impl.dart
│       ├── user_repository_impl.dart
│       └── ml_repository_impl.dart            # Preprocessing + inferensi TFLite (lokal)
│
├── domain/                                    # Layer domain — aturan bisnis murni
│   ├── entities/
│   │   ├── user.dart
│   │   ├── food_item.dart
│   │   └── consumption_entry.dart
│   ├── repositories/                          # Abstract class (kontrak)
│   │   ├── auth_repository.dart
│   │   ├── food_repository.dart
│   │   ├── history_repository.dart
│   │   ├── user_repository.dart
│   │   └── ml_repository.dart
│   └── usecases/
│       ├── auth/
│       │   ├── login_usecase.dart
│       │   ├── register_usecase.dart
│       │   └── logout_usecase.dart
│       ├── ml/
│       │   ├── load_model_usecase.dart        # Load .tflite + labels.txt ke memori
│       │   └── classify_food_usecase.dart     # Preprocessing → Inferensi
│       ├── nutrition/
│       │   ├── estimate_calories_usecase.dart # Hitung kalori × porsi dari TKPI
│       │   └── get_recommendation_usecase.dart # Rekomendasi gizi vs AKG
│       ├── history/
│       │   ├── save_consumption_usecase.dart
│       │   ├── get_history_usecase.dart
│       │   └── delete_history_usecase.dart
│       ├── user/
│       │   └── update_profile_usecase.dart    # Update + hitung ulang BMR/TDEE
│       └── statistics/
│           └── get_statistics_usecase.dart
│
└── presentation/                               # Layer UI — HANYA untuk role user
    ├── bloc/                                   # State management (BLoC/Cubit)
    │   ├── auth/
    │   │   ├── auth_cubit.dart
    │   │   └── auth_state.dart
    │   ├── classify/
    │   │   ├── classify_bloc.dart
    │   │   ├── classify_event.dart
    │   │   └── classify_state.dart
    │   ├── nutrition/
    │   │   ├── nutrition_cubit.dart
    │   │   └── nutrition_state.dart
    │   ├── history/
    │   │   └── history_cubit.dart
    │   ├── dashboard/
    │   │   └── dashboard_cubit.dart
    │   ├── statistics/
    │   │   └── statistics_cubit.dart
    │   └── profile/
    │       └── profile_cubit.dart
    │
    ├── pages/                                  # Tidak ada folder admin/ di sini
    │   ├── auth/
    │   │   ├── splash_page.dart
    │   │   ├── login_page.dart
    │   │   ├── register_page.dart
    │   │   └── forgot_password_page.dart
    │   ├── home/
    │   │   └── home_page.dart                  # Bottom nav shell (4 tab)
    │   ├── dashboard/
    │   │   └── dashboard_page.dart
    │   ├── classify/
    │   │   ├── camera_page.dart
    │   │   ├── result_page.dart
    │   │   └── manual_input_page.dart
    │   ├── nutrition/
    │   │   ├── nutrition_result_page.dart
    │   │   └── recommendation_page.dart
    │   ├── history/
    │   │   ├── history_page.dart
    │   │   └── history_detail_page.dart
    │   ├── statistics/
    │   │   └── statistics_page.dart
    │   └── profile/
    │       ├── profile_page.dart
    │       └── edit_profile_page.dart
    │
    └── widgets/                                # Widget reusable
        ├── food_card.dart
        ├── nutrition_bar.dart
        ├── calorie_ring.dart
        ├── confidence_chip.dart
        ├── camera_preview_widget.dart
        ├── portion_input.dart
        ├── history_tile.dart
        ├── stat_chart.dart                      # Wrapper fl_chart
        └── loading_overlay.dart
```

---

## 4. STRUKTUR FOLDER ASSETS

```
assets/
├── ml/
│   ├── mobilenetv2_food.tflite                 # Model TFLite INT8 (~8 MB), hasil dari Jupyter
│   └── labels.txt                              # Daftar nama kelas makanan Indonesia
└── images/
    └── food_placeholder.png                    # Placeholder jika foto tidak tersedia
```

> Catatan: `tkpi_2019.json` dan `akg_standards.json` **tidak** disimpan sebagai asset lokal — data ini diambil dari backend MySQL via API (`/food`, `/akg`) agar admin bisa mengupdate data tanpa perlu update aplikasi.

---

## 5. SKEMA DATABASE MYSQL

```sql
CREATE DATABASE foodscan_db;
USE foodscan_db;

CREATE TABLE users (
  id BIGINT AUTO_INCREMENT PRIMARY KEY,
  nama VARCHAR(100) NOT NULL,
  email VARCHAR(150) UNIQUE NOT NULL,
  password VARCHAR(255) NOT NULL,
  usia TINYINT NOT NULL,
  jenis_kelamin ENUM('L','P') NOT NULL,
  berat_badan DECIMAL(5,2) NOT NULL,
  tinggi_badan DECIMAL(5,2) NOT NULL,
  tingkat_aktivitas ENUM('sedentary','light','moderate','active') DEFAULT 'sedentary',
  bmr DECIMAL(7,2),
  tdee DECIMAL(7,2),
  status ENUM('aktif','nonaktif') DEFAULT 'aktif',
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
);

CREATE TABLE user_roles (
  id BIGINT AUTO_INCREMENT PRIMARY KEY,
  user_id BIGINT NOT NULL,
  role ENUM('user','admin') DEFAULT 'user',
  FOREIGN KEY (user_id) REFERENCES users(id) ON DELETE CASCADE
);

CREATE TABLE food_data (
  id INT AUTO_INCREMENT PRIMARY KEY,
  kode_tkpi VARCHAR(20),
  nama_makanan VARCHAR(150) NOT NULL,
  kalori_per_100g DECIMAL(6,2) NOT NULL,
  protein_per_100g DECIMAL(6,2) DEFAULT 0,
  lemak_per_100g DECIMAL(6,2) DEFAULT 0,
  karbohidrat_per_100g DECIMAL(6,2) DEFAULT 0,
  serat_per_100g DECIMAL(6,2) DEFAULT 0,
  label_ml VARCHAR(100),                       -- mapping ke output model MobileNetV2
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE consumption_history (
  id BIGINT AUTO_INCREMENT PRIMARY KEY,
  user_id BIGINT NOT NULL,
  food_id INT NOT NULL,
  porsi_gram DECIMAL(6,2) NOT NULL,
  kalori DECIMAL(7,2) NOT NULL,
  protein DECIMAL(6,2),
  lemak DECIMAL(6,2),
  karbohidrat DECIMAL(6,2),
  confidence_score DECIMAL(5,2),               -- confidence dari MobileNetV2 saat klasifikasi
  waktu_konsumsi DATETIME DEFAULT CURRENT_TIMESTAMP,
  FOREIGN KEY (user_id) REFERENCES users(id) ON DELETE CASCADE,
  FOREIGN KEY (food_id) REFERENCES food_data(id)
);

CREATE TABLE akg_standards (
  id INT AUTO_INCREMENT PRIMARY KEY,
  usia_min TINYINT NOT NULL,
  usia_max TINYINT NOT NULL,
  jenis_kelamin ENUM('L','P') NOT NULL,
  akg_kalori DECIMAL(6,2) NOT NULL,
  akg_protein DECIMAL(6,2) NOT NULL,
  akg_lemak DECIMAL(6,2) NOT NULL,
  akg_karbohidrat DECIMAL(6,2) NOT NULL
);

CREATE TABLE activity_logs (
  id BIGINT AUTO_INCREMENT PRIMARY KEY,
  user_id BIGINT,
  aksi VARCHAR(100) NOT NULL,                  -- contoh: "UPDATE food_data"
  target VARCHAR(150),
  status ENUM('success','error') DEFAULT 'success',
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  FOREIGN KEY (user_id) REFERENCES users(id) ON DELETE SET NULL
);

CREATE INDEX idx_history_user_date ON consumption_history(user_id, waktu_konsumsi);
CREATE INDEX idx_food_label ON food_data(label_ml);
CREATE INDEX idx_logs_created ON activity_logs(created_at);
```

---

## 6. STRUKTUR PROJECT TRAINING (JUPYTER NOTEBOOK)

> Project terpisah dari Flutter — hanya untuk melatih model, hasilnya (`.tflite` + `labels.txt`) dipindah manual ke `assets/ml/`.

```
food_classification_training/
├── requirements.txt                            # tensorflow, numpy, matplotlib, scikit-learn
├── README.md
│
├── dataset/
│   ├── train/                                  # 70% data — 1 folder = 1 kelas makanan
│   │   ├── nasi_goreng/
│   │   ├── rendang/
│   │   └── .../
│   ├── val/                                    # 15% data validasi
│   └── test/                                   # 15% data testing
│
├── notebooks/
│   ├── 01_data_exploration.ipynb               # Cek jumlah & distribusi gambar per kelas
│   ├── 02_preprocessing_augmentation.ipynb      # Resize, normalisasi, augmentasi data
│   ├── 03_transfer_learning_mobilenetv2.ipynb   # Load pretrained, freeze, training fase 1
│   ├── 04_fine_tuning.ipynb                     # Unfreeze 30 layer terakhir, fase 2
│   ├── 05_evaluation.ipynb                      # Accuracy, confusion matrix, F1-score
│   └── 06_convert_to_tflite.ipynb               # Konversi + quantization INT8
│
├── src/                                          # Modul Python reusable antar notebook
│   ├── data_loader.py
│   ├── preprocessing.py
│   ├── augmentation.py
│   ├── model_builder.py                          # Arsitektur MobileNetV2 + classifier head
│   ├── train.py
│   ├── evaluate.py
│   └── tflite_converter.py
│
├── models/
│   ├── mobilenetv2_food_v1.h5                    # Model Keras (sebelum konversi)
│   ├── mobilenetv2_food_v1.tflite                # ➜ Pindahkan ke Flutter assets/ml/
│   ├── labels.txt                                # ➜ Pindahkan ke Flutter assets/ml/
│   └── checkpoints/                              # Checkpoint per epoch
│
└── results/
    ├── training_history.png
    ├── confusion_matrix.png
    ├── classification_report.csv
    └── sample_predictions.png
```

---

## 7. STRUKTUR PROJECT WEB ADMIN (REACT)

> Project terpisah sepenuhnya dari Flutter. Hanya bisa diakses role `admin`.

```
foodscan-admin-web/
├── package.json                                  # react, vite, tailwindcss, chart.js, axios
├── vite.config.ts
│
└── src/
    ├── main.tsx
    ├── App.tsx                                   # Routing (react-router-dom)
    │
    ├── api/
    │   ├── axiosClient.ts                        # Interceptor JWT khusus admin
    │   ├── userApi.ts
    │   ├── foodApi.ts
    │   └── statsApi.ts
    │
    ├── pages/
    │   ├── LoginPage.tsx
    │   ├── DashboardPage.tsx
    │   ├── UsersPage.tsx
    │   ├── FoodDataPage.tsx
    │   ├── StatisticsPage.tsx
    │   ├── ModelPerformancePage.tsx
    │   └── ActivityLogPage.tsx
    │
    ├── components/
    │   ├── Sidebar.tsx
    │   ├── MetricCard.tsx
    │   ├── DataTable.tsx
    │   └── LineChart.tsx
    │
    └── types/
        └── index.ts                              # Interface User, FoodItem, dll
```

---

## 8. DEPENDENCIES (pubspec.yaml)

```yaml
name: food_scan_app
description: Klasifikasi Makanan Indonesia & Estimasi Kalori
version: 1.0.0+1

environment:
  sdk: '>=3.0.0 <4.0.0'

dependencies:
  flutter:
    sdk: flutter

  # State Management
  flutter_bloc: ^8.1.3
  equatable: ^2.0.5

  # Machine Learning — TFLite on-device
  tflite_flutter: ^0.10.4
  image: ^4.1.3

  # HTTP Client ke backend MySQL
  dio: ^5.4.0

  # Dependency Injection
  get_it: ^7.6.4
  injectable: ^2.3.2

  # Navigation
  go_router: ^12.1.1

  # Kamera & gambar
  camera: ^0.10.5
  image_picker: ^1.0.4

  # Grafik statistik
  fl_chart: ^0.65.0

  # Error handling (Either)
  dartz: ^0.10.1

  # Sesi lokal (token JWT saja)
  shared_preferences: ^2.2.2

  # Code generation
  freezed_annotation: ^2.4.1
  json_annotation: ^4.8.1

  # Utilitas
  intl: ^0.18.1
  permission_handler: ^11.1.0

dev_dependencies:
  flutter_test:
    sdk: flutter
  build_runner: ^2.4.7
  freezed: ^2.4.5
  json_serializable: ^6.7.1
  injectable_generator: ^2.4.1
  mockito: ^5.4.3
  flutter_lints: ^3.0.0

flutter:
  uses-material-design: true
  assets:
    - assets/ml/mobilenetv2_food.tflite
    - assets/ml/labels.txt
    - assets/images/food_placeholder.png
```

---

## 9. API ENDPOINT REFERENCE

### Endpoint untuk Flutter (role: user)

| Method | Endpoint | Fungsi |
|---|---|---|
| POST | `/api/auth/register` | Registrasi akun baru |
| POST | `/api/auth/login` | Login, kembalikan JWT |
| POST | `/api/auth/forgot-password` | Kirim OTP reset password |
| GET | `/api/user/profile` | Ambil profil sendiri |
| PUT | `/api/user/profile` | Update profil + hitung ulang BMR/TDEE |
| GET | `/api/food/search?q=` | Cari makanan (untuk estimasi kalori) |
| POST | `/api/history` | Simpan entri konsumsi |
| GET | `/api/history?period=` | Riwayat konsumsi sendiri |
| DELETE | `/api/history/{id}` | Hapus entri riwayat sendiri |
| GET | `/api/statistics` | Statistik pribadi |
| GET | `/api/akg` | Standar AKG sesuai profil |

### Endpoint untuk Web Admin (role: admin)

| Method | Endpoint | Fungsi |
|---|---|---|
| GET | `/api/admin/dashboard` | Metrik ringkasan sistem |
| GET | `/api/admin/users` | Daftar semua pengguna |
| POST | `/api/admin/users` | Tambah pengguna manual |
| PUT | `/api/admin/users/{id}/role` | Ubah role (RBAC) |
| PUT | `/api/admin/users/{id}/status` | Aktifkan/nonaktifkan akun |
| DELETE | `/api/admin/users/{id}` | Hapus akun pengguna |
| GET | `/api/admin/food` | Semua data makanan TKPI |
| POST | `/api/admin/food` | Tambah data makanan |
| PUT | `/api/admin/food/{id}` | Edit data makanan |
| DELETE | `/api/admin/food/{id}` | Hapus data makanan |
| GET | `/api/admin/statistics` | Statistik seluruh sistem |
| GET | `/api/admin/logs` | Log aktivitas & audit trail |
| GET | `/api/admin/model-performance` | Akurasi & confidence model ML |

> Backend wajib memvalidasi role di setiap endpoint `/api/admin/*` lewat middleware (contoh Laravel: `middleware(['auth:sanctum', 'role:admin'])`) agar user biasa tidak bisa mengakses meskipun tahu URL-nya.
