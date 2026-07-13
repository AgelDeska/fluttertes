## ✅ Runtime API Verification Completed

Backend Laravel di `http://127.0.0.1:8000` sudah diuji secara runtime untuk semua endpoint yang diminta.

| Langkah | Endpoint | Status | Catatan |
|---|---|---|---|
| 1 | `php artisan serve` | ✅ | Server online di `127.0.0.1:8000` |
| 2 | `POST /api/auth/register` | ✅ 200 | Registrasi sukses, token diterima |
| 3 | `POST /api/auth/login` | ✅ 200 | Login sukses, token baru diterima |
| 4 | `GET /api/user/profile` | ✅ 200 | Profil user sesuai data baru |
| 5 | `GET /api/food` | ✅ 200 | Data food tidak kosong |
| 6 | `GET /api/akg` | ✅ 200 | AKG terisi dan sesuai usia/jenis kelamin |
| 7 | `POST /api/history` | ✅ 200 | History tersimpan |
| 8 | `GET /api/history` | ✅ 200 | Entry history muncul |
| 9 | `GET /api/statistics` | ✅ 200 | Statistik terisi berdasarkan history baru |
| 10 | `DELETE /api/history/{id}` | ✅ 200 | Hapus sukses; history hilang setelah GET ulang |

### Ringkasan hasil

- `POST /api/auth/register`: berhasil, user baru dibuat dan token didapat.
- `POST /api/auth/login`: berhasil, token baru diterbitkan.
- `GET /api/user/profile`: berhasil, profil sesuai user yang terdaftar.
- `GET /api/food`: berhasil, data makanan tersedia.
- `GET /api/akg`: berhasil dengan status `200` dan semua field `akg_kalori`, `akg_protein`, `akg_lemak`, `akg_karbohidrat` terisi.
- `POST /api/history`: berhasil menyimpan riwayat konsumsi.
- `GET /api/history`: berhasil menampilkan entry yang dibuat.
- `GET /api/statistics`: berhasil menghasilkan statistik berdasarkan history baru.
- `DELETE /api/history/{id}`: berhasil menghapus entry dan daftar history kosong setelahnya.

### Catatan khusus AKG

- User diuji dengan `jenis_kelamin=L` dan `usia=25`.
- Endpoint AKG mengembalikan data standar sesuai rentang usia `19-29` dan `jenis_kelamin=L`.
- Semua parameter AKG terisi angka nyata, bukan `null`.
