@extends('layouts.admin')

@section('title', 'Katalog Makanan - AIFood Admin')

@section('content')
<div class="container-fluid p-0">
    
    <!-- Top Action Header -->
    <div class="d-flex flex-column flex-md-row align-items-start align-items-md-center justify-content-between gap-3 mb-4">
        <div>
            <h1 class="fw-bold mb-1" style="color: var(--text-primary); letter-spacing: -0.02em; font-size: 1.75rem;">
                Katalog Nutrisi Makanan 🍎
            </h1>
            <p class="text-secondary mb-0">Kelola database kandungan kalori, rincian makronutrisi, serta pemetaan label dataset AI Mobile.</p>
        </div>
        
        <a href="{{ route('admin.foods.create') }}" class="btn btn-primary btn-sm px-3 py-2 fw-medium d-flex align-items-center gap-2 shadow-sm flex-shrink-0" style="border-radius: 6px; font-size: 0.85rem;">
            <i class="bi bi-plus-lg"></i>
            <span>Tambah Item Baru</span>
        </a>
    </div>

    <!-- Sistem Banner Flash Notification -->
    @if(session('success'))
        <div class="alert alert-success border-0 shadow-sm p-3 mb-4 rounded-3 d-flex align-items-center gap-2" style="font-size: 0.88rem;">
            <i class="bi bi-check-circle-fill text-success fs-5"></i>
            <div>{{ session('success') }}</div>
        </div>
    @endif

    <!-- Panel Data Utama Kontrol -->
    <div class="card-soft overflow-hidden bg-white border shadow-sm rounded-3">
        
        <!-- Filter Bar Konsol Terpadu -->
        <div class="p-4 border-bottom bg-white">
            <div class="row g-3 align-items-center justify-content-between">
                <div class="col-12 col-md-6">
                    <div>
                        <h5 class="section-heading mb-1" style="font-size: 1rem; font-weight: 700;">Database Komposisi Pangan</h5>
                        <p class="section-sub mb-0">Total pustaka pangan aktif: <span class="badge bg-light text-primary border px-2 ms-1">{{ $foods->total() }} Item Terverifikasi</span></p>
                    </div>
                </div>
                <div class="col-12 col-md-6 text-md-end">
                    <form method="GET" class="d-inline-flex gap-2 w-100 justify-content-md-end">
                        <div class="input-group" style="max-width: 320px;">
                            <span class="input-group-text bg-light border-end-0 text-muted" style="border-radius: 6px 0 0 6px;"><i class="bi bi-search"></i></span>
                            <input type="text" name="search" value="{{ request('search') }}" class="form-control border-start-0 ps-0" placeholder="Cari pangan, kode TKPI, label..." style="border-radius: 0 6px 6px 0; font-size: 0.85rem;">
                        </div>
                        <button type="submit" class="btn btn-outline-secondary px-3" style="border-radius: 6px; font-size: 0.85rem;">
                            <span>Cari</span>
                        </button>
                    </form>
                </div>
            </div>
        </div>

        <!-- Tabel Render Data Responsif -->
        <div class="table-responsive">
            <table class="admin-table table-hover mb-0 align-middle">
                <thead>
                    <tr class="bg-light">
                        <th class="ps-4" style="width: 30%;">Nama Makanan / Komoditas</th>
                        <th style="width: 15%;">Kode TKPI</th>
                        <th style="width: 15%;">Energi (Per 100g)</th>
                        <th style="width: 28%;">Komposisi Makronutrisi (g)</th>
                        <th class="text-end pe-4" style="width: 12%;">Aksi</th>
                    </tr>
                </thead>
                <tbody>
                    @forelse($foods as $food)
                        <tr>
                            <td class="ps-4">
                                <div class="d-flex align-items-center gap-3">
                                    <div class="d-flex align-items-center justify-content-center rounded-3 bg-light text-primary flex-shrink-0" 
                                         style="width: 38px; height: 38px; border: 1px solid #e2e8f0;">
                                        <i class="bi bi-egg-fried fs-5"></i>
                                    </div>
                                    <div class="overflow-hidden">
                                        <div class="fw-bold text-dark text-truncate mb-0.5" style="font-size: 0.9rem;">{{ $food->nama_makanan }}</div>
                                        <div class="text-muted text-truncate small" style="font-size: 0.78rem;">
                                            <span class="badge bg-secondary-subtle text-secondary px-1.5 py-0.5" style="font-weight: 500;">Label AI: {{ $food->label_ml ?? '-' }}</span>
                                        </div>
                                    </div>
                                </div>
                            </td>
                            <td>
                                <span class="badge bg-light text-dark border font-monospace px-2 py-1" style="font-size: 0.8rem;">
                                    {{ $food->kode_tkpi ?? '-' }}
                                </span>
                            </td>
                            <td>
                                <div class="fw-bold text-dark" style="font-size: 0.92rem;">
                                    {{ number_format($food->kalori_per_100g, 1) }} <span class="text-muted fw-normal" style="font-size: 0.75rem;">kcal</span>
                                </div>
                            </td>
                            <td>
                                <!-- Komponen Lencana Makronutrisi Modern -->
                                <div class="d-flex flex-wrap gap-1.5">
                                    <div class="macro-pill" style="background-color: #f0fdf4; color: #16a34a; border: 1px solid rgba(22,163,74,0.15);">
                                        <span class="lbl">P:</span> <span class="val">{{ number_format($food->protein_per_100g, 1) }}g</span>
                                    </div>
                                    <div class="macro-pill" style="background-color: #fffbeb; color: #d97706; border: 1px solid rgba(217,119,6,0.15);">
                                        <span class="lbl">L:</span> <span class="val">{{ number_format($food->lemak_per_100g, 1) }}g</span>
                                    </div>
                                    <div class="macro-pill" style="background-color: #eff6ff; color: #2563eb; border: 1px solid rgba(37,99,235,0.15);">
                                        <span class="lbl">K:</span> <span class="val">{{ number_format($food->karbohidrat_per_100g, 1) }}g</span>
                                    </div>
                                </div>
                            </td>
                            <td class="text-end pe-4">
                                <div class="d-inline-flex gap-1.5">
                                    <a href="{{ route('admin.foods.edit', $food) }}" class="action-btn edit" title="Ubah Data Nutrisi" style="padding: 5px 8px; border-radius: 4px; background-color: #f1f5f9; color: #334155;">
                                        <i class="bi bi-pencil-square"></i>
                                    </a>
                                    
                                    <form method="POST" action="{{ route('admin.foods.destroy', $food) }}" onsubmit="return confirm('Apakah Anda yakin ingin menghapus data pangan {{ $food->nama_makanan }} secara permanen?')">
                                        @csrf
                                        @method('DELETE')
                                        <button type="submit" class="action-btn del" title="Hapus dari Katalog" style="padding: 5px 8px; border-radius: 4px; background-color: #fef2f2; color: #ef4444; border: none;">
                                            <i class="bi bi-trash"></i>
                                        </button>
                                    </form>
                                </div>
                            </td>
                        </tr>
                    @empty
                        <tr>
                            <td colspan="7" class="text-center py-5 text-muted">
                                <i class="bi bi-patch-question d-block fs-2 text-secondary mb-2"></i>
                                <span class="fw-medium">Data komponen makanan tidak ditemukan dalam pustaka.</span>
                            </td>
                        </tr>
                    @endforelse
                </tbody>
            </table>
        </div>

<!-- Pagination Sistem Footer -->
        <div class="p-3 bg-light border-top d-flex flex-column flex-sm-row align-items-center justify-content-between px-4 gap-3">
            <div class="text-secondary small text-center text-sm-start order-2 order-sm-1">
                Menampilkan <span class="fw-semibold text-dark">{{ $foods->firstItem() ?? 0 }}</span> - <span class="fw-semibold text-dark">{{ $foods->lastItem() ?? 0 }}</span> 
                dari <span class="fw-semibold text-dark">{{ $foods->total() }}</span> total indeks pangan.
            </div>
            <div class="pagination-wrapper order-1 order-sm-2">
                {{ $foods->appends(request()->query())->links('pagination::bootstrap-5') }}
            </div>
        </div>
        
    </div>
</div>

<!-- Penyesuaian CSS Utility untuk Tampilan Enterprise Food Management -->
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
    .macro-pill {
        display: inline-flex;
        align-items: center;
        padding: 2px 8px;
        border-radius: 5px;
        font-size: 0.78rem;
        font-weight: 600;
        font-family: 'Inter', sans-serif;
    }
    .macro-pill .lbl {
        opacity: 0.65;
        margin-right: 2px;
        font-weight: 500;
    }

    /* SOLUSI FIX OVERSIZE PAGINATION: Memaksa batasan ukuran elemen navigasi */
    .pagination-wrapper svg {
        width: 14px !important;
        height: 14px !important;
    }
    .pagination-wrapper .pagination {
        margin-bottom: 0 !important;
        gap: 2px;
    }
    .pagination-wrapper .page-link {
        padding: 0.4rem 0.75rem !important;
        font-size: 0.82rem !important;
        font-weight: 500 !important;
        color: #475569 !important;
        background-color: #fff !important;
        border: 1px solid #cbd5e1 !important;
        border-radius: 4px !important;
        box-shadow: none !important;
        transition: all 0.15s ease;
    }
    .pagination-wrapper .page-item.active .page-link {
        background-color: #2563eb !important; /* Menyesuaikan warna tema primer */
        border-color: #2563eb !important;
        color: #fff !important;
    }
    .pagination-wrapper .page-item.disabled .page-link {
        color: #94a3b8 !important;
        background-color: #f8fafc !important;
        border-color: #e2e8f0 !important;
    }
    .pagination-wrapper .page-link:hover:not(.disabled) {
        background-color: #f1f5f9 !important;
        border-color: #cbd5e1 !important;
        color: #1e293b !important;
    }
    /* Menyembunyikan teks deskriptif bawaan Tailwind yang bertumpuk */
    .pagination-wrapper nav div:first-child {
        display: none !important;
    }
</style>
@endsection