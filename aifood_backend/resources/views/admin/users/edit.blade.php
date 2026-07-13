@extends('layouts.admin')

@section('title', 'Manajemen Akun - AIFood Admin')

@section('content')
<div class="container-fluid p-0" style="max-width: 1100px; margin: 0 auto;">
    
    <div class="d-flex flex-column flex-sm-row align-items-start align-items-sm-center justify-content-between mb-4 pb-2 border-bottom gap-3">
        <div>
            <div class="d-flex align-items-center gap-2 mb-1">
                <span class="badge bg-primary-subtle text-primary fw-semibold px-2 py-1" style="font-size: 0.75rem; border: 1px solid rgba(37,99,235,0.2);">ID: #{{ $user->id }}</span>
                <span class="text-muted small">/</span>
                <span class="text-muted small">Manajemen Pengguna</span>
            </div>
            <h1 class="fw-bold m-0" style="color: var(--text-primary); letter-spacing: -0.03em; font-size: 1.6rem;">
                Konfigurasi Profil & Hak Akses
            </h1>
        </div>
        <a href="{{ route('admin.users.index') }}" class="btn btn-sm px-3 py-2 fw-medium btn-outline-secondary d-flex align-items-center gap-2" style="border-radius: 6px; font-size: 0.85rem; transition: all 0.2s;">
            <i class="bi bi-arrow-left"></i>
            <span>Kembali ke Konsol</span>
        </a>
    </div>

    @if ($errors->any())
        <div class="alert alert-danger border-0 p-3 mb-4 rounded-3 d-flex align-items-start gap-2 shadow-sm" style="font-size: 0.85rem; background-color: #fef2f2; color: #991b1b;">
            <i class="bi bi-shield-exclamation flex-shrink-0 fs-5 text-danger"></i>
            <div>
                <span class="fw-bold d-block mb-1">Kesalahan Aturan Pengisian (Data Terbatal):</span>
                <ul class="mb-0 ps-3" style="color: #b91c1c;">
                    @foreach ($errors->all() as $error)
                        <li>{{ $error }}</li>
                    @endforeach
                </ul>
            </div>
        </div>
    @endif

    <form method="POST" action="{{ route('admin.users.update', $user) }}">
        @csrf
        @method('PUT')

        <div class="row g-4">
            
            <div class="col-12 col-lg-8">
                
                <div class="card border border-slate-200 shadow-sm mb-4" style="border-radius: 10px; border: 1px solid #e2e8f0;">
                    <div class="card-header bg-white py-3 px-4 d-flex align-items-center gap-2 border-bottom" style="border-top-left-radius: 10px; border-top-right-radius: 10px;">
                        <div class="p-1.5 bg-primary-subtle text-primary rounded-2 d-flex align-items-center justify-content-center" style="width: 28px; height: 28px; background-color: #eff6ff; color: #2563eb;">
                            <i class="bi bi-person-vcard fs-6"></i>
                        </div>
                        <h5 class="fw-bold m-0 text-dark" style="font-size: 0.95rem;">Informasi Kredensial Otentikasi</h5>
                    </div>
                    <div class="card-body p-4 bg-white">
                        <div class="row g-3">
                            <div class="col-12">
                                <label class="form-label fw-semibold text-secondary small mb-1">Nama Lengkap Sesuai Identitas</label>
                                <input type="text" name="name" class="form-control form-control-modern" value="{{ old('name', $user->name) }}" placeholder="Contoh: Muhammad Rafli" required>
                            </div>
                            <div class="col-12">
                                <label class="form-label fw-semibold text-secondary small mb-1">Alamat Email Aktif (Unique Token)</label>
                                <input type="email" name="email" class="form-control form-control-modern" value="{{ old('email', $user->email) }}" placeholder="alamat@email.com" required>
                                <div class="form-text text-muted" style="font-size: 0.75rem;"><i class="bi bi-info-circle me-1"></i>Email digunakan konsumen untuk sinkronisasi perangkat seluler dan login API token.</div>
                            </div>
                        </div>
                    </div>
                </div>

                <div class="card border border-slate-200 shadow-sm mb-4" style="border-radius: 10px; border: 1px solid #e2e8f0;">
                    <div class="card-header bg-white py-3 px-4 d-flex align-items-center gap-2 border-bottom">
                        <div class="p-1.5 rounded-2 d-flex align-items-center justify-content-center" style="width: 28px; height: 28px; background-color: #f0fdf4; color: #16a34a;">
                            <i class="bi bi-heart-pulse fs-6"></i>
                        </div>
                        <h5 class="fw-bold m-0 text-dark" style="font-size: 0.95rem;">Metrik Komposisi Fisik Tubuh</h5>
                    </div>
                    <div class="card-body p-4 bg-white">
                        <div class="row g-3">
                            <div class="col-6 col-sm-3">
                                <label class="form-label fw-semibold text-secondary small mb-1">Tinggi Badan</label>
                                <div class="input-group input-group-modern">
                                    <input type="number" name="tinggi_badan" class="form-control text-center fw-medium" value="{{ old('tinggi_badan', $user->tinggi_badan) }}" placeholder="0">
                                    <span class="input-group-text bg-light text-muted small px-2">cm</span>
                                </div>
                            </div>
                            <div class="col-6 col-sm-3">
                                <label class="form-label fw-semibold text-secondary small mb-1">Berat Badan</label>
                                <div class="input-group input-group-modern">
                                    <input type="number" name="berat_badan" class="form-control text-center fw-medium" value="{{ old('berat_badan', $user->berat_badan) }}" placeholder="0">
                                    <span class="input-group-text bg-light text-muted small px-2">kg</span>
                                </div>
                            </div>
                            <div class="col-6 col-sm-3">
                                <label class="form-label fw-semibold text-secondary small mb-1">Usia Saat Ini</label>
                                <div class="input-group input-group-modern">
                                    <input type="number" name="usia" class="form-control text-center fw-medium" value="{{ old('usia', $user->usia) }}" placeholder="0">
                                    <span class="input-group-text bg-light text-muted small px-2">thn</span>
                                </div>
                            </div>
                            <div class="col-6 col-sm-3">
                                <label class="form-label fw-semibold text-secondary small mb-1">Jenis Kelamin</label>
                                <select name="jenis_kelamin" class="form-select form-control-modern">
                                    <option value="">Pilih...</option>
                                    <option value="male" {{ old('jenis_kelamin', $user->jenis_kelamin) === 'male' ? 'selected' : '' }}>Laki-laki</option>
                                    <option value="female" {{ old('jenis_kelamin', $user->jenis_kelamin) === 'female' ? 'selected' : '' }}>Perempuan</option>
                                </select>
                            </div>
                        </div>
                    </div>
                </div>

                <div class="card border border-slate-200 shadow-sm" style="border-radius: 10px; border: 1px solid #e2e8f0;">
                    <div class="card-header bg-white py-3 px-4 d-flex align-items-center gap-2 border-bottom">
                        <div class="p-1.5 rounded-2 d-flex align-items-center justify-content-center" style="width: 28px; height: 28px; background-color: #fffbeb; color: #d97706;">
                            <i class="bi bi-cpu fs-6"></i>
                        </div>
                        <h5 class="fw-bold m-0 text-dark" style="font-size: 0.95rem;">Kalkulasi Batas Energi (AI Tracker)</h5>
                    </div>
                    <div class="card-body p-4 bg-white">
                        <div class="row g-3">
                            <div class="col-12">
                                <label class="form-label fw-semibold text-secondary small mb-1">Koefisien Aktivitas Fisik</label>
                                <select name="tingkat_aktivitas" class="form-select form-control-modern">
                                    <option value="sedentary" {{ old('tingkat_aktivitas', $user->tingkat_aktivitas) === 'sedentary' ? 'selected' : '' }}>Sedentary (Minimal/Sangat Jarang Bergerak)</option>
                                    <option value="light" {{ old('tingkat_aktivitas', $user->tingkat_aktivitas) === 'light' ? 'selected' : '' }}>Light Active (Olahraga Ringan 1-3 Hari/Minggu)</option>
                                    <option value="moderate" {{ old('tingkat_aktivitas', $user->tingkat_aktivitas) === 'moderate' ? 'selected' : '' }}>Moderate Active (Intensitas Sedang 3-5 Hari/Minggu)</option>
                                    <option value="active" {{ old('tingkat_aktivitas', $user->tingkat_aktivitas) === 'active' ? 'selected' : '' }}>Highly Active (Latihan Berat Tiap Hari / Atlet)</option>
                                </select>
                            </div>
                            <div class="col-12 col-sm-6">
                                <label class="form-label fw-semibold text-secondary small mb-1">Basal Metabolic Rate (BMR)</label>
                                <div class="input-group input-group-modern">
                                    <input type="number" step="0.01" name="bmr" class="form-control fw-semibold" value="{{ old('bmr', $user->bmr) }}" placeholder="0.00">
                                    <span class="input-group-text bg-light text-muted small">Kkal/Hari</span>
                                </div>
                            </div>
                            <div class="col-12 col-sm-6">
                                <label class="form-label fw-semibold text-secondary small mb-1">Total Daily Energy Expenditure (TDEE)</label>
                                <div class="input-group input-group-modern">
                                    <input type="number" step="0.01" name="tdee" class="form-control fw-semibold" value="{{ old('tdee', $user->tdee) }}" placeholder="0.00">
                                    <span class="input-group-text bg-light text-muted small">Kkal/Hari</span>
                                </div>
                            </div>
                        </div>
                    </div>
                </div>

            </div>

            <div class="col-12 col-lg-4">
                
                <div class="card border shadow-sm mb-4" style="border-radius: 10px; border: 1px solid #e2e8f0; position: sticky; top: 20px;">
                    <div class="card-header bg-white py-3 px-4 border-bottom">
                        <h5 class="fw-bold m-0 text-dark" style="font-size: 0.95rem;">Hak Akses & Otoritas</h5>
                    </div>
                    <div class="card-body p-4 bg-white">
                        
                        <div class="d-flex align-items-center gap-3 pb-3 mb-3 border-bottom">
                            <div class="d-flex align-items-center justify-content-center rounded-circle text-white fw-bold shadow-sm" 
                                 style="width: 48px; height: 48px; background: linear-gradient(135deg, #3b82f6, #1d4ed8); font-size: 1.25rem;">
                                {{ strtoupper(substr($user->name, 0, 1)) }}
                            </div>
                            <div class="overflow-hidden">
                                <span class="d-block fw-bold text-dark text-truncate" style="font-size: 0.9rem;">{{ $user->name }}</span>
                                <span class="text-muted d-block text-truncate" style="font-size: 0.75rem;">Mulai Gabung: {{ $user->created_at->format('d M Y') }}</span>
                            </div>
                        </div>

                        <div class="mb-4">
                            <label class="form-label fw-semibold text-secondary small mb-1">Role Group Sistem</label>
                            @php $userRole = $user->roles()->latest()->first()?->role ?? 'user'; @endphp
                            <select name="role" class="form-select form-control-modern fw-medium">
                                <option value="user" {{ $userRole === 'user' ? 'selected' : '' }}>Standard Client (User App)</option>
                                <option value="admin" {{ $userRole === 'admin' ? 'selected' : '' }}>Administrator Utama</option>
                            </select>
                            <span class="form-text text-danger d-block mt-1" style="font-size: 0.725rem; line-height: 1.3;">
                                <i class="bi bi-shield-alert me-1"></i> Mengubah peran ke Administrator akan membuka hak akses penuh konsol CMS Backend.
                            </span>
                        </div>

                        <div class="p-3 bg-light rounded-3 mb-4" style="font-size: 0.78rem; border: 1px solid #e2e8f0;">
                            <div class="d-flex justify-content-between mb-1.5">
                                <span class="text-secondary">Indeks Massa Tubuh (BMI):</span>
                                <span class="fw-bold text-dark">
                                    @if($user->berat_badan && $user->tinggi_badan)
                                        {{ number_format($user->berat_badan / (($user->tinggi_badan/100) ** 2), 1) }}
                                    @else
                                        Belum Diisi
                                    @endif
                                </span>
                            </div>
                            <div class="d-flex justify-content-between">
                                <span class="text-secondary">Verifikasi Email:</span>
                                <span class="fw-semibold {{ $user->email_verified_at ? 'text-success' : 'text-amber-600' }}">
                                    {!! $user->email_verified_at ? '<i class="bi bi-patch-check-fill me-1"></i>Terverifikasi' : '<i class="bi bi-hourglass-split me-1"></i>Pending' !!}
                                </span>
                            </div>
                        </div>

                        <div class="d-flex flex-column gap-2">
                            <button type="submit" class="btn btn-primary w-100 py-2 fw-semibold d-flex align-items-center justify-content-center gap-2 shadow-sm" style="border-radius: 6px; font-size: 0.88rem;">
                                <i class="bi bi-cloud-check-fill fs-5"></i>
                                <span>Simpan Konfigurasi</span>
                            </button>
                            <a href="{{ route('admin.users.index') }}" class="btn btn-light w-100 py-2 border text-secondary fw-medium" style="border-radius: 6px; font-size: 0.88rem; background-color: #fafafa;">
                                Batalkan Tindakan
                            </a>
                        </div>

                    </div>
                </div>

            </div>

        </div>
    </form>
</div>

<style>
    .form-control-modern {
        border-radius: 6px !important;
        border: 1px solid #cbd5e1 !important;
        font-size: 0.88rem !important;
        padding: 0.55rem 0.75rem !important;
        color: #334155 !important;
        transition: all 0.15s ease-in-out !important;
    }
    .form-control-modern:focus {
        border-color: #3b82f6 !important;
        box-shadow: 0 0 0 3px rgba(59, 130, 246, 0.12) !important;
        color: #0f172a !important;
    }
    .input-group-modern .form-control {
        border-right: none !important;
    }
    .input-group-modern .input-group-text {
        background-color: #f8fafc !important;
        border: 1px solid #cbd5e1 !important;
        border-left: none !important;
        color: #64748b !important;
        font-size: 0.8rem !important;
        border-radius: 0 6px 6px 0 !important;
    }
    .text-amber-600 {
        color: #d97706 !important;
    }
</style>
@endsection