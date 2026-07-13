# USER MANUAL AIFood App

## 1. PENDAHULUAN

### Nama aplikasi
AIFood App adalah aplikasi mobile untuk membantu pengguna memantau asupan makanan, memperkirakan kalori, dan memahami kebutuhan gizi harian secara lebih sederhana.

### Tujuan aplikasi
Aplikasi ini dibuat untuk membantu pengguna Indonesia memantau konsumsi makanan sehari-hari dengan pendekatan yang lebih praktis: cukup mengambil foto makanan, memasukkan data manual jika perlu, lalu melihat estimasi kalori dan rekomendasi nutrisi berdasarkan profil pengguna.

### Untuk siapa aplikasi ini dibuat
Aplikasi ini cocok untuk:
- pengguna yang ingin memantau asupan kalori harian;
- pengguna yang ingin memahami pola makan dan kebutuhan nutrisi;
- pengguna yang ingin melihat riwayat konsumsi makanan secara lebih teratur;
- pengguna yang sedang menjalani program diet, pemantauan gizi, atau lifestyle sehat.

### Ringkasan fitur utama
Fitur utama yang benar-benar tersedia dalam aplikasi saat ini adalah:
- onboarding dan alur masuk aplikasi;
- registrasi akun dengan data fisik pengguna;
- login dan logout;
- pemindaian makanan melalui kamera atau galeri foto;
- hasil klasifikasi makanan dengan skor keyakinan AI;
- input makanan secara manual jika hasil pemindaian kurang sesuai;
- estimasi kalori dan makronutrisi berdasarkan porsi makanan;
- rekomendasi kebutuhan gizi harian berdasarkan profil pengguna;
- riwayat konsumsi makanan yang dapat dilihat dan dihapus;
- profil pengguna yang dapat diperbarui.

---

## 2. INSTALASI & PERSYARATAN SISTEM

### Persyaratan perangkat
Berdasarkan konfigurasi proyek, aplikasi ini ditujukan untuk perangkat Android dan iOS dengan batas minimum yang cukup modern:
- Android: proyek menggunakan konfigurasi minSdk dari Flutter, dan pada build yang diuji aplikasi menghasilkan target Android API 24. Secara praktis, disarankan menggunakan perangkat Android 7.0 ke atas.
- iOS: target deployment yang terlihat pada proyek adalah iOS 13.0.

### Kebutuhan koneksi internet
Aplikasi ini memiliki dua jenis proses:
- Proses klasifikasi gambar makanan menggunakan model TFLite yang berjalan di perangkat (on-device). Artinya, pemindaian foto tidak memerlukan koneksi internet untuk proses AI dasar.
- Namun, fitur seperti login, registrasi, profil, riwayat konsumsi, pencarian makanan dari database, rekomendasi gizi, dan AKG memerlukan koneksi internet karena data diambil dari backend.

### Cara instalasi
Saat ini proyek ini masih lebih cocok untuk instalasi melalui build aplikasi dari sumber pengembang, misalnya:
- build APK untuk Android;
- build IPA untuk iOS;
- distribusi internal dalam tahap pengujian capstone.

Karena aplikasi ini belum terlihat dipublikasikan di Play Store atau App Store secara resmi, pengguna biasanya akan menginstal aplikasi melalui file APK/IPA yang dibagikan secara internal.

---

## 3. MEMULAI APLIKASI (GETTING STARTED)

### Alur awal aplikasi
Secara umum, pengguna akan melewati alur berikut:
1. Splash screen muncul saat aplikasi dibuka.
2. Layar onboarding muncul untuk menjelaskan manfaat aplikasi.
3. Pengguna masuk ke halaman login atau mendaftar akun baru.
4. Setelah login berhasil, pengguna akan masuk ke dashboard.

### Tampilan langkah awal
- [Screenshot: Splash screen AIFood]
- [Screenshot: Halaman onboarding 1]
- [Screenshot: Halaman onboarding 2]
- [Screenshot: Halaman onboarding 3]
- [Screenshot: Halaman login]
- [Screenshot: Halaman registrasi]

### Registrasi akun
Saat membuat akun baru, pengguna diminta mengisi data berikut:
- Nama lengkap
- Alamat email
- Password
- Usia
- Jenis kelamin
- Berat badan
- Tinggi badan
- Tingkat aktivitas harian

### Mengapa data fisik ini diminta
Data fisik ini dipakai untuk menghitung kebutuhan kalori dan kebutuhan gizi harian yang lebih realistis. Secara teknis, aplikasi menggunakan informasi ini untuk menghitung BMR (Basal Metabolic Rate) dan TDEE (Total Daily Energy Expenditure), lalu menggunakannya sebagai dasar perhitungan kebutuhan nutrisi/AKG.

### Langkah registrasi yang disarankan
1. Isi semua field dengan data yang benar.
2. Pastikan password minimal 8 karakter.
3. Pilih tingkat aktivitas yang paling mendekati kebiasaan sehari-hari.
4. Setelah formulir lengkap, tekan tombol daftar.

---

## 4. PANDUAN FITUR UTAMA

### 4.1 Dashboard
Halaman dashboard adalah halaman utama setelah login.

Yang biasanya terlihat di dashboard:
- sapaan pengguna;
- total energi kalori yang sudah dikonsumsi;
- ringkasan makronutrisi (protein, lemak, karbohidrat);
- tombol cepat untuk pindai makanan, melihat riwayat, dan membuka profil;
- daftar konsumsi makanan terbaru hari ini.

Cara menggunakannya:
- Buka dashboard setelah login.
- Lihat total kalori hari ini.
- Klik tombol “Pindai AI” jika ingin menambahkan makanan melalui foto.
- Klik “Riwayat” untuk melihat catatan sebelumnya.
- Klik item makanan di daftar terbaru untuk melihat detail lebih lanjut.

### 4.2 Scan Makanan (Camera)
Halaman ini adalah fitur utama untuk mengidentifikasi makanan dari foto.

Langkah-langkah penggunaannya:
1. Buka tab “Classify”.
2. Pilih metode pemindaian:
   - Kamera Live untuk mengambil foto langsung;
   - Galeri Foto untuk memilih gambar dari album.
3. Pastikan makanan terlihat jelas dan tidak tertutup objek lain.
4. Tunggu proses analisis AI selesai.
5. Setelah selesai, aplikasi akan menampilkan hasil identifikasi.

Tips agar hasil lebih baik:
- gunakan pencahayaan yang cukup;
- letakkan makanan di tengah frame;
- hindari latar belakang yang terlalu ramai;
- usahakan satu makanan utama terlihat jelas.

#### Penjelasan confidence score
Setelah proses identifikasi, aplikasi menampilkan skor keyakinan AI dalam persen. Nilai ini disebut confidence score. 
- Nilai di atas 70% dianggap cukup baik.
- Jika skor lebih rendah, hasil kemungkinan kurang akurat.
- Skor ini digunakan sebagai indikator seberapa yakin sistem terhadap hasil klasifikasi.

### 4.3 Input Manual
Halaman input manual digunakan jika hasil scan kurang sesuai atau kamera tidak dapat dipakai.

Kapan sebaiknya dipakai:
- saat kamera gagal mengambil gambar;
- saat makanan tidak terdeteksi dengan baik;
- saat hasil klasifikasi terlihat salah;
- saat pengguna lebih yakin memasukkan makanan secara manual.

Cara menggunakannya:
1. Buka halaman input manual dari alur klasifikasi.
2. Ketik nama makanan atau label makanan.
3. Cari makanan dari database backend.
4. Pilih item yang sesuai.
5. Lanjutkan ke langkah estimasi porsi dan simpan ke riwayat.

### 4.4 Estimasi Porsi & Hasil Gizi
Setelah makanan terpilih, pengguna bisa menentukan porsi dalam gram.

Cara menggunakannya:
1. Masukkan berat porsi dalam gram.
2. Klik tombol untuk menghitung estimasi nutrisi.
3. Aplikasi akan menampilkan perkiraan energi dan nutrisi berdasarkan data makanan yang dipilih.

Yang biasanya ditampilkan:
- total kalori;
- protein;
- lemak;
- karbohidrat.

Porsi yang dimasukkan sangat memengaruhi hasil akhir, sehingga semakin besar porsi, semakin besar pula estimasi kalori dan makronutrisi.

### 4.5 Rekomendasi Gizi
Halaman rekomendasi gizi membantu pengguna melihat kebutuhan nutrisi harian berdasarkan profil yang sudah diisi.

Cara menggunakannya:
1. Buka halaman rekomendasi gizi.
2. Tekan tombol untuk memuat rekomendasi.
3. Lihat target kebutuhan harian yang ditampilkan.

Yang biasanya ditampilkan:
- status kebutuhan gizi berdasarkan profil pengguna;
- kebutuhan kalori harian;
- kebutuhan protein, lemak, dan karbohidrat;
- saran tambahan yang disesuaikan dengan profil.

Catatan penting:
- Rekomendasi akan lebih akurat jika data profil (usia, jenis kelamin, berat badan, tinggi badan, aktivitas) sudah diisi dengan benar.

### 4.6 Riwayat Konsumsi
Halaman riwayat berfungsi untuk melihat catatan makanan yang sudah ditambahkan.

Fitur yang tersedia:
- melihat daftar konsumsi makanan;
- memfilter berdasarkan rentang waktu: hari ini, minggu, bulan, tahun, atau semua data;
- mencari makanan tertentu;
- menghapus catatan konsumsi.

Cara menggunakannya:
1. Buka halaman riwayat.
2. Pilih filter waktu sesuai kebutuhan.
3. Gunakan pencarian jika ingin melihat makanan tertentu.
4. Tekan ikon hapus untuk menghapus item dari riwayat.

### 4.7 Statistik
Halaman statistik tersedia, tetapi tampilannya saat ini masih sangat sederhana dan belum sepenuhnya menyerupai dashboard analitik yang lengkap.

[FITUR INI BELUM SIAP - cek kembali sebelum publish manual]

Yang saat ini terlihat di halaman ini:
- total kalori;
- rata-rata kalori;
- total protein, lemak, dan karbohidrat;
- daftar makanan yang sering muncul.

Untuk pengguna umum, halaman ini masih lebih cocok dipahami sebagai ringkasan sederhana daripada grafik analisis yang kompleks.

### 4.8 Profil
Halaman profil menampilkan data akun dan parameter fisik pengguna.

Yang bisa dilakukan di halaman ini:
- melihat nama, email, usia, berat badan, tinggi badan, dan jenis kelamin;
- membuka halaman untuk mengubah data profil;
- logout dari akun.

Cara mengubah data fisik:
1. Buka profil.
2. Pilih menu “Ubah Data Profil”.
3. Perbarui data seperti usia, jenis kelamin, berat badan, tinggi badan.
4. Simpan perubahan.

Perubahan data profil akan memengaruhi perhitungan kebutuhan nutrisi dan rekomendasi gizi berikutnya.

---

## 5. TROUBLESHOOTING UNTUK PENGGUNA AWAM

### Aplikasi tidak bisa login atau loading lama
Biasanya ini terkait dengan koneksi internet. Jika jaringan lambat atau hilang, halaman bisa terasa lama atau gagal memuat data.

Solusi yang disarankan:
- cek koneksi WiFi atau data seluler;
- pastikan sinyal stabil;
- coba buka aplikasi lagi setelah koneksi kembali baik.

### Hasil scan makanan tidak akurat
Jika hasil klasifikasi terlihat kurang tepat, jangan langsung merasa aplikasi rusak.

Yang bisa dilakukan:
- foto ulang dengan pencahayaan lebih baik;
- pastikan makanan berada di tengah gambar;
- hindari latar belakang yang mengganggu;
- gunakan input manual sebagai alternatif jika hasil scan tetap kurang sesuai.

### Skor confidence rendah
Jika skor keyakinan AI rendah, artinya sistem tidak terlalu yakin dengan hasil klasifikasi. Biasanya ini terjadi saat foto kurang jelas atau makanan sulit dikenali.

Solusi yang disarankan:
- ulangi pemindaian dengan foto yang lebih jelas;
- gunakan input manual jika perlu.

### Lupa password
Halaman lupa password tersedia, tetapi pada implementasi yang ada tombol pengiriman instruksi pemulihan belum sepenuhnya terhubung ke alur backend reset password.

Jadi jika pengguna mengalami masalah:
- cek email yang terdaftar;
- pastikan alamat email benar;
- jika belum menerima instruksi, sebaiknya hubungi pengembang atau admin aplikasi untuk bantuan lebih lanjut.

### Data tidak muncul di riwayat
Bisa jadi data belum tersimpan karena koneksi belum selesai atau proses simpan belum berhasil.

Solusi yang disarankan:
- cek kembali koneksi internet;
- pastikan Anda sudah menyimpan konsumsi makanan setelah memilih porsi;
- coba buka riwayat beberapa saat kemudian.

---

## 6. FAQ

### 1. Apakah aplikasi ini bisa dipakai tanpa internet?
Sebagian fitur bisa dipakai tanpa internet, terutama proses klasifikasi foto dengan model AI yang berjalan di perangkat. Namun, fitur login, registrasi, profil, riwayat, pencarian makanan, dan rekomendasi gizi memerlukan koneksi internet.

### 2. Apakah foto makanan dikirim ke server untuk diproses ulang?
Tidak. Proses klasifikasi utama berjalan di perangkat menggunakan model TFLite. Data yang diproses di perangkat adalah hasil pemindaian gambar, lalu hasil klasifikasi yang dipilih dapat digunakan untuk melanjutkan ke proses berikutnya.

### 3. Berapa lama hasil scan biasanya muncul?
Tergantung pada perangkat dan kualitas foto. Secara umum, proses ini memerlukan beberapa detik hingga lebih lama jika perangkat lambat.

### 4. Apakah aplikasi bisa digunakan oleh anak-anak?
Aplikasi ini lebih cocok untuk pengguna dewasa yang ingin memantau asupan nutrisi karena data profil dan rekomendasi gizi didasarkan pada usia, berat badan, tinggi badan, dan aktivitas.

### 5. Apakah data pribadi aman?
Data profil dan riwayat disimpan melalui backend yang memerlukan autentikasi. Pengguna tetap disarankan menjaga email dan password dengan aman.

### 6. Apakah saya bisa mengubah data fisik setelah registrasi?
Ya. Data profil dapat diperbarui melalui halaman profil.

### 7. Apa yang terjadi jika hasil scan salah?
Pengguna bisa menggunakan input manual sebagai alternatif atau mengulangi pemindaian dengan gambar yang lebih jelas.

### 8. Apakah saya bisa menghapus riwayat konsumsi?
Ya. Riwayat dapat dihapus langsung dari halaman riwayat.

### 9. Apakah rekomendasi gizi otomatis berubah saat data profil berubah?
Ya. Jika data profil diperbarui, rekomendasi gizi berikutnya yang diambil akan mengacu pada data yang baru.

### 10. Apakah saya bisa memilih porsi makanan yang berbeda?
Ya. Setelah memilih makanan, pengguna bisa memasukkan berat porsi dalam gram untuk melihat estimasi nutrisi yang lebih sesuai.

---

## 7. ISTILAH SEDERHANA

- Confidence Score: tingkat keyakinan AI terhadap hasil klasifikasi makanan, biasanya ditampilkan dalam persen.
- BMR: jumlah energi yang dibutuhkan tubuh saat istirahat untuk menjalankan fungsi dasar.
- TDEE: perkiraan total kebutuhan energi harian berdasarkan aktivitas.
- AKG: Angka Kecukupan Gizi, yaitu target kebutuhan nutrisi harian yang disarankan.
- Makronutrisi: unsur nutrisi utama yang sering dilihat dalam aplikasi, yaitu protein, lemak, dan karbohidrat.
- Porsi: jumlah makanan yang dikonsumsi, diukur dalam gram dalam aplikasi ini.

---

## CATATAN PENGEMBANGAN
Beberapa bagian masih perlu ditinjau kembali sebelum manual ini dianggap lengkap sepenuhnya:
- halaman statistik masih sangat sederhana;
- halaman lupa password secara UI sudah ada, tetapi alur reset password belum sepenuhnya terhubung ke backend dalam implementasi saat ini.
