# Struktur Inti Proyek

## Flutter (`aifood_app/lib`)

```
lib/
├── main.dart                                  # Entry point aplikasi Flutter: init DI, load TFLite model, jalankan app
├── injection.dart                             # Konfigurasi dependency injection get_it + injectable
│
├── core/                                      # Utilitas dan konfigurasi global
│   ├── constants/
│   │   ├── app_constants.dart                 # Base URL API, threshold confidence, nilai global
│   │   ├── route_constants.dart               # Named routes terpusat
│   │   └── db_constants.dart                  # Nama tabel / key field parsing API
│   ├── theme/
│   │   ├── app_theme.dart                     # ThemeData, light/dark theme, style reuse
│   │   ├── app_colors.dart                    # Palet warna aplikasi
│   │   └── app_text_styles.dart               # Typografi terpusat
│   ├── router/
│   │   └── app_router.dart                    # GoRouter + auth guard
│   ├── error/
│   │   ├── failures.dart                      # Failure model untuk network, auth, ML, dll
│   │   └── exceptions.dart                    # Custom exception handling
│   └── utils/
│       ├── calorie_calculator.dart            # Hitung kalori & nutrisi per porsi
│       ├── bmr_calculator.dart                # Hitung BMR/TDEE
│       ├── image_utils.dart                   # Preprocessing gambar untuk TFLite
│       └── date_utils.dart                    # Format tanggal dan filter periode
│
├── data/                                      # Layer data
│   ├── remote/
│   │   ├── api_client.dart                    # Setup Dio + interceptor token
│   │   ├── auth_remote_datasource.dart        # Auth API login/register
│   │   ├── food_remote_datasource.dart        # Food API search/list
│   │   ├── history_remote_datasource.dart     # History API get/post/delete
│   │   ├── user_remote_datasource.dart        # User profile API
│   │   └── statistics_remote_datasource.dart  # Statistics API
│   ├── local/
│   │   └── preferences/
│   │       └── session_prefs.dart             # Simpan/baca token lokal
│   ├── models/
│   │   ├── user_model.dart
│   │   ├── food_model.dart
│   │   ├── history_model.dart
│   │   ├── nutrition_result.dart              # Estimasi kalori & nutrisi
│   │   ├── classification_result.dart         # Hasil inferensi MobileNetV2
│   │   ├── akg_model.dart
│   │   └── statistics_model.dart
│   └── repositories/
│       ├── auth_repository_impl.dart
│       ├── food_repository_impl.dart
│       ├── history_repository_impl.dart
│       ├── user_repository_impl.dart
│       └── ml_repository_impl.dart            # Preprocessing + inferensi TFLite
│
├── domain/                                    # Layer aturan bisnis
│   ├── entities/
│   │   ├── user.dart
│   │   ├── food_item.dart
│   │   └── consumption_entry.dart
│   ├── repositories/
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
│       │   ├── load_model_usecase.dart        # Load .tflite + labels
│       │   └── classify_food_usecase.dart     # Preprocessing -> inferensi
│       ├── nutrition/
│       │   ├── estimate_calories_usecase.dart
│       │   └── get_recommendation_usecase.dart
│       ├── history/
│       │   ├── save_consumption_usecase.dart
│       │   ├── get_history_usecase.dart
│       │   └── delete_history_usecase.dart
│       ├── user/
│       │   └── update_profile_usecase.dart
│       └── statistics/
│           └── get_statistics_usecase.dart
│
└── presentation/                               # UI dan state management
    ├── bloc/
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
    ├── pages/
    │   ├── auth/
    │   │   ├── splash_page.dart
    │   │   ├── login_page.dart
    │   │   ├── register_page.dart
    │   │   └── forgot_password_page.dart
    │   ├── home/
    │   │   └── home_page.dart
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
    └── widgets/
        ├── food_card.dart
        ├── nutrition_bar.dart
        ├── calorie_ring.dart
        ├── confidence_chip.dart
        ├── camera_preview_widget.dart
        ├── portion_input.dart
        ├── history_tile.dart
        ├── stat_chart.dart
        └── loading_overlay.dart
```

## Laravel (`aifood_backend`)

```
aifood_backend/
├── artisan                         # CLI Laravel utama
├── composer.json                   # Definisi dependency PHP
├── .env                            # Konfigurasi environment lokal
├── config/                         # Konfigurasi aplikasi
│   ├── app.php
│   ├── auth.php                    # Guard auth, provider user, driver
│   ├── database.php                # Koneksi database
│   └── sanctum.php                 # Konfigurasi token Sanctum
│
├── app/                            # Kode aplikasi utama
│   ├── Models/                     # Eloquent model
│   │   ├── User.php
│   │   ├── FoodData.php
│   │   ├── ConsumptionHistory.php
│   │   ├── UserRole.php
│   │   └── AkgStandard.php
│   ├── Http/
│   │   ├── Controllers/
│   │   │   ├── Api/
│   │   │   │   ├── AuthController.php
│   │   │   │   ├── FoodController.php
│   │   │   │   ├── HistoryController.php
│   │   │   │   ├── UserController.php
│   │   │   │   ├── StatisticsController.php
│   │   │   │   └── AkgController.php
│   │   │   └── Controller.php
│   │   ├── Middleware/              # Middleware auth / role
│   │   └── Requests/                # Request validation jika ada
│   └── Providers/                   # Service provider / bootstrapping
│
├── database/                       # Schema dan seed
│   ├── migrations/                 # Tabel users, food_data, history, akg, activity_logs
│   └── seeders/                    # Data awal / demo jika ada
│
├── routes/                         # Definisi route
│   ├── api.php                     # Endpoint API mobile
│   └── web.php                     # Route web / admin
│
├── public/                         # Document root server
│   └── index.php                   # Front controller
│
├── resources/                      # View dan aset server-side
│   ├── views/
│   ├── css/
│   └── js/
│
├── storage/                        # Cache, logs, session, file upload
└── tests/                          # Unit dan feature test
```

## Fungsi Inti File/Folder

- `main.dart` = Titik masuk aplikasi Flutter.
- `injection.dart` = Registrasi dependency injection.
- `core/` = Ruang untuk konfigurasi, tema, utilitas, routing, dan error handling.
- `data/remote/` = Client API dan data source backend.
- `data/local/` = Penyimpanan lokal token/session.
- `data/models/` = Model serialisasi JSON.
- `domain/usecases/` = Logika bisnis murni.
- `presentation/bloc/` = State management BLoC/Cubit.
- `presentation/pages/` = UI halaman user.
- `presentation/widgets/` = Komponen UI reusable.
- `config/` = Konfigurasi Laravel.
- `app/Models/` = Model Eloquent untuk tabel database.
- `app/Http/Controllers/Api/` = Endpoint API mobile.
- `database/migrations/` = Definisi struktur tabel MySQL.
- `routes/api.php` = API route untuk aplikasi mobile.
- `routes/web.php` = Route web/admin.
- `public/index.php` = Entry point saat Laravel dijalankan.
