@extends('layouts.admin')

@section('title', 'Manajemen Pengguna - AIFood Admin')

@section('content')
<div class="container-fluid p-0">
    
    <!-- Top Action Header -->
    <div class="d-flex flex-column flex-md-row align-items-start align-items-md-center justify-content-between gap-3 mb-4">
        <div>
            <h1 class="fw-bold mb-1" style="color: var(--text-primary); letter-spacing: -0.02em; font-size: 1.75rem;">
                Daftar Akun Pengguna 👥
            </h1>
            <p class="text-secondary mb-0">Pantau otentikasi akun konsumen, metrik klinis AI, otorisasi peran, dan status suspensi sistem.</p>
        </div>
    </div>

    <!-- Sistem Banner Flash Notification -->
    @if(session('success'))
        <div class="alert alert-success border-0 shadow-sm p-3 mb-4 rounded-3 d-flex align-items-center gap-2" style="font-size: 0.88rem;">
            <i class="bi bi-check-circle-fill text-success fs-5"></i>
            <div>{{ session('success') }}</div>
        </div>
    @endif
    @if(session('error'))
        <div class="alert alert-danger border-0 shadow-sm p-3 mb-4 rounded-3 d-flex align-items-start gap-2" style="font-size: 0.88rem;">
            <i class="bi bi-exclamation-triangle-fill text-danger fs-5"></i>
            <div>{{ session('error') }}</div>
        </div>
    @endif

    <!-- Panel Data Utama Kontrol -->
    <div class="card-soft overflow-hidden bg-white border shadow-sm rounded-3">
        
        <!-- Filter Bar Konsol Terpadu -->
        <div class="p-4 border-bottom bg-white">
            <div class="row g-3 align-items-center justify-content-between">
                <div class="col-12 col-xl-5">
                    <div>
                        <h5 class="section-heading mb-1" style="font-size: 1rem; font-weight: 700;">Database Pengguna Terdaftar</h5>
                        <p class="section-sub mb-0">Total akumulasi akun terdaftar: <span class="badge bg-light text-primary border px-2 ms-1">{{ $users->total() }} Pengguna</span></p>
                    </div>
                </div>
                <div class="col-12 col-xl-7">
                    <form method="GET" class="row g-2 justify-content-xl-end">
                        <div class="col-12 col-sm-6 col-md-5">
                            <div class="input-group">
                                <span class="input-group-text bg-light border-end-0 text-muted" style="border-radius: 6px 0 0 6px;"><i class="bi bi-search"></i></span>
                                <input type="text" name="search" value="{{ request('search') }}" class="form-control border-start-0 ps-0" placeholder="Cari nama, email..." style="border-radius: 0 6px 6px 0; font-size: 0.85rem;">
                            </div>
                        </div>
                        <div class="col-6 col-sm-3 col-md-4">
                            <select name="status" class="form-select text-secondary" style="border-radius: 6px; font-size: 0.85rem;">
                                <option value="">Semua Status</option>
                                <option value="aktif" {{ request('status') === 'aktif' ? 'selected' : '' }}>🟢 Aktif</option>
                                <option value="nonaktif" {{ request('status') === 'nonaktif' ? 'selected' : '' }}>🔴 Nonaktif</option>
                            </select>
                        </div>
                        <div class="col-6 col-sm-3 col-md-3">
                            <button type="submit" class="btn btn-primary w-100 fw-medium d-flex align-items-center justify-content-center gap-1" style="border-radius: 6px; font-size: 0.85rem;">
                                <i class="bi bi-funnel"></i>
                                <span>Filter</span>
                            </button>
                        </div>
                    </form>
                </div>
            </div>
        </div>

        <!-- Tabel Render Data Responsif -->
        <div class="table-responsive">
            <table class="admin-table table-hover mb-0 align-middle">
                <thead>
                    <tr class="bg-light">
                        <th class="ps-4" style="width: 30%;">Identitas Akun</th>
                        <th style="width: 25%;">Alamat Email</th>
                        <th style="width: 12%;">Status</th>
                        <th style="width: 13%;">Hak Akses</th>
                        <th style="width: 12%;">Profil Fisik AI</th>
                        <th class="text-end pe-4" style="width: 8%;">Aksi</th>
                    </tr>
                </thead>
                <tbody>
                    @forelse($users as $user)
                        @php $role = $user->roles->first()?->role ?? 'user'; @endphp
                        <tr>
                            <td class="ps-4">
                                <div class="d-flex align-items-center gap-3">
                                    <!-- Profil Avatar Inisial Bulat Menarik -->
                                    <div class="d-flex align-items-center justify-content-center rounded-circle font-monospace fw-bold flex-shrink-0 text-white shadow-sm" 
                                         style="width: 40px; height: 40px; background: linear-gradient(135deg, #3b82f6, #1d4ed8); font-size: 1rem;">
                                        {{ strtoupper(substr($user->name, 0, 1)) }}
                                    </div>
                                    <div class="overflow-hidden">
                                        <div class="fw-bold text-dark text-truncate mb-0.5" style="font-size: 0.9rem;">{{ $user->name }}</div>
                                        <div class="text-muted d-flex align-items-center gap-1.5" style="font-size: 0.78rem;">
                                            <span><i class="bi bi-calendar3 me-1"></i>{{ $user->usia ?? '-' }} Thn</span>
                                            <span class="text-slate-300">|</span>
                                            <span>{{ $user->jenis_kelamin === 'male' || $user->jenis_kelamin === 'L' ? 'Laki-laki' : ($user->jenis_kelamin === 'female' || $user->jenis_kelamin === 'P' ? 'Perempuan' : '-') }}</span>
                                        </div>
                                    </div>
                                </div>
                            </td>
                            <td>
                                <span class="font-monospace text-secondary" style="font-size: 0.85rem;">{{ $user->email }}</span>
                            </td>
                            <td>
                                <span class="status-pill {{ $user->status === 'aktif' ? 'active' : 'inactive' }}" style="font-size: 11px; font-weight: 600; text-transform: uppercase;">
                                    {{ $user->status === 'aktif' ? 'Aktif' : 'Nonaktif' }}
                                </span>
                            </td>
                            <td>
                                <span class="role-badge {{ $role === 'admin' ? 'admin' : 'user' }}" style="font-size: 11px; font-weight: 600;">
                                    {{ $role === 'admin' ? 'Administrator' : 'Pengguna' }}
                                </span>
                            </td>
                            <td>
                                <div style="font-size: 0.8rem; line-height: 1.4;">
                                    <div class="text-dark"><i class="bi bi-arrow-up-short text-success"></i>Tinggi: <span class="fw-semibold">{{ $user->tinggi_badan ?? '-' }} cm</span></div>
                                    <div class="text-dark"><i class="bi bi-arrow-right-short text-primary"></i>Berat: <span class="fw-semibold">{{ $user->berat_badan ?? '-' }} kg</span></div>
                                </div>
                            </td>
                            <td class="text-end pe-4">
                                <div class="d-inline-flex gap-1">
                                    <a href="{{ route('admin.users.edit', $user) }}" class="action-btn edit" title="Edit Profil Pengguna" style="padding: 5px 8px; border-radius: 4px; background-color: #f1f5f9; color: #334155;">
                                        <i class="bi bi-pencil-square"></i>
                                    </a>
                                    
                                    @if($role !== 'admin')
                                        <form method="POST" action="{{ route('admin.users.destroy', $user) }}" onsubmit="return confirm('Apakah Anda yakin ingin menghapus pengguna {{ $user->name }} secara permanen dari sistem?')">
                                            @csrf
                                            @method('DELETE')
                                            <button type="submit" class="action-btn del" title="Hapus Pengguna" style="padding: 5px 8px; border-radius: 4px; background-color: #fef2f2; color: #ef4444; border: none;">
                                                <i class="bi bi-trash"></i>
                                            </button>
                                        </form>
                                    @else
                                        <!-- Tombol Disable untuk Proteksi Administrator Utama -->
                                        <button class="action-btn border-0 text-muted opacity-50" title="Proteksi Akun Admin" style="padding: 5px 8px; background-color: #f8fafc;" disabled>
                                            <i class="bi bi-lock-fill"></i>
                                        </button>
                                    @endif
                                </div>
                            </td>
                        </tr>
                    @empty
                        <tr>
                            <td colspan="6" class="text-center py-5 text-muted">
                                <i class="bi bi-folder-x d-block fs-2 text-secondary mb-2"></i>
                                <span class="fw-medium">Data akun tidak ditemukan atau kata kunci filter tidak cocok.</span>
                            </td>
                        </tr>
                    @endforelse
                </tbody>
            </table>
        </div>

        <!-- Pagination Sistem Footer -->
        <div class="p-3 bg-light border-top d-flex align-items-center justify-content-between px-4">
            <div class="text-muted small">
                Menampilkan data halaman ke-{{ $users->currentPage() }} dari {{ $users->lastPage() }} total lembar data.
            </div>
            <div>
                {{ $users->appends(request()->query())->links() }}
            </div>
        </div>
        
    </div>
</div>

<!-- Penyesuaian CSS Utility Khusus List Border -->
<style>
    .admin-table th {
        font-weight: 700 !important;
        text-transform: uppercase !important;
        letter-spacing: 0.04em !important;
        font-size: 11px !important;
        color: #64748b !important;
        padding-top: 14px !important;
        padding-bottom: 14px !important;
    }
    .admin-table tbody tr {
        transition: background-color 0.15s ease;
    }
    .admin-table tbody tr:hover {
        background-color: #f8fafc !important;
    }
    .text-slate-300 {
        color: #cbd5e1 !important;
    }
</style>
@endsection