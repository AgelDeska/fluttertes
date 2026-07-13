@extends('layouts.admin')

@section('title', 'Riwayat Prediksi AI - AIFood Admin')
@section('page_title', 'Riwayat Prediksi AI')

@section('content')
<div class="container-fluid p-0">
    
    <div class="d-flex flex-column flex-xl-row justify-content-between align-items-start align-items-xl-center gap-3 mb-4">
        <div>
            <h1 class="fw-bold mb-1" style="color: #0f172a; letter-spacing: -0.02em; font-size: 1.6rem;">Riwayat Prediksi AI 🤖</h1>
            <p class="text-secondary mb-0" style="font-size: 0.88rem;">Pantau data konsumsi makanan, skor keyakinan, dan pola prediksi yang diproses aplikasi secara real-time.</p>
        </div>
        
        <form method="GET" class="d-flex flex-wrap gap-2 w-100 w-xl-auto">
            <div class="input-group flex-grow-1 flex-sm-grow-0" style="min-width: 280px;">
                <span class="input-group-text bg-white border-end-0 text-muted" style="border-radius: 6px 0 0 6px; border-color: #cbd5e1;"><i class="bi bi-search"></i></span>
                <input type="text" name="search" value="{{ request('search') }}" class="form-control border-start-0 ps-0" placeholder="Cari nama makanan atau pengguna..." style="border-radius: 0 6px 6px 0; font-size: 0.85rem; border-color: #cbd5e1;">
            </div>
            
            <div class="flex-grow-1 flex-sm-grow-0" style="min-width: 150px;">
                <select name="month" class="form-select text-secondary" style="border-radius: 6px; font-size: 0.85rem; border-color: #cbd5e1;">
                    <option value="">Semua Bulan</option>
                    @for ($m = 1; $m <= 12; $m++)
                        <option value="{{ $m }}" {{ request('month') == $m ? 'selected' : '' }}>
                            🗓️ {{ \Carbon\Carbon::create()->month($m)->translatedFormat('F') }}
                        </option>
                    @endfor
                </select>
            </div>
            
            <button class="btn btn-primary px-4 fw-medium d-flex align-items-center gap-2" style="border-radius: 6px; font-size: 0.85rem; background-color: #2563eb; border-color: #2563eb;">
                <i class="bi bi-funnel"></i>
                <span>Filter</span>
            </button>
        </form>
    </div>

    <div class="row g-3 mb-4">
        <div class="col-12 col-sm-6 col-xl-3">
            <div class="p-4 bg-white border rounded-3 shadow-sm d-flex align-items-center justify-content-between" style="border-color: #e2e8f0 !important;">
                <div>
                    <div class="text-secondary fw-semibold mb-1" style="font-size: 0.72rem; text-transform: uppercase; letter-spacing: 0.05em; color: #64748b !important;">Total Prediksi</div>
                    <div class="fw-bold text-dark fs-2" style="letter-spacing: -0.03em; color: #0f172a !important;">{{ number_format($summary['total_predictions']) }}</div>
                    <div class="text-muted small mt-1" style="font-size: 0.75rem;">Kumulatif log sistem</div>
                </div>
                <div class="rounded-3 d-flex align-items-center justify-content-center" style="width: 46px; height: 46px; background-color: #eff6ff; color: #2563eb;">
                    <i class="bi bi-cpu fs-4"></i>
                </div>
            </div>
        </div>
        
        <div class="col-12 col-sm-6 col-xl-3">
            <div class="p-4 bg-white border rounded-3 shadow-sm d-flex align-items-center justify-content-between" style="border-color: #e2e8f0 !important;">
                <div>
                    <div class="text-secondary fw-semibold mb-1" style="font-size: 0.72rem; text-transform: uppercase; letter-spacing: 0.05em; color: #64748b !important;">Total Energi</div>
                    <div class="fw-bold text-dark fs-2" style="letter-spacing: -0.03em; color: #0f172a !important;">
                        {{ number_format($summary['total_calories'], 1) }} <span class="text-muted fw-normal" style="font-size: 0.8rem;">kcal</span>
                    </div>
                    <div class="text-muted small mt-1" style="font-size: 0.75rem;">Konsumsi terdeteksi</div>
                </div>
                <div class="rounded-3 d-flex align-items-center justify-content-center" style="width: 46px; height: 46px; background-color: #fff7ed; color: #ea580c;">
                    <i class="bi bi-fire fs-4"></i>
                </div>
            </div>
        </div>
        
        <div class="col-12 col-sm-6 col-xl-3">
            <div class="p-4 bg-white border rounded-3 shadow-sm d-flex align-items-center justify-content-between" style="border-color: #e2e8f0 !important;">
                <div>
                    <div class="text-secondary fw-semibold mb-1" style="font-size: 0.72rem; text-transform: uppercase; letter-spacing: 0.05em; color: #64748b !important;">Rata-rata Akurasi</div>
                    <div class="fw-bold text-dark fs-2" style="letter-spacing: -0.03em; color: #0f172a !important;">{{ number_format($summary['avg_confidence'] ?? 0, 1) }}%</div>
                    <div class="text-success small mt-1 fw-medium" style="font-size: 0.75rem;"><i class="bi bi-shield-check"></i> Model Stabil</div>
                </div>
                <div class="rounded-3 d-flex align-items-center justify-content-center" style="width: 46px; height: 46px; background-color: #f0fdf4; color: #16a34a;">
                    <i class="bi bi-graph-up fs-4"></i>
                </div>
            </div>
        </div>
        
        <div class="col-12 col-sm-6 col-xl-3">
            <div class="p-4 bg-white border rounded-3 shadow-sm d-flex align-items-center justify-content-between" style="border-color: #e2e8f0 !important;">
                <div class="overflow-hidden">
                    <div class="text-secondary fw-semibold mb-1" style="font-size: 0.72rem; text-transform: uppercase; letter-spacing: 0.05em; color: #64748b !important;">Top Pola Makanan</div>
                    <div class="fw-bold text-dark text-truncate pt-1" style="font-size: 1.25rem; letter-spacing: -0.02em; color: #0f172a !important;">
                        {{ $summary['top_foods']->first()['food'] ?? '-' }}
                    </div>
                    <div class="text-muted small mt-1 text-truncate" style="font-size: 0.75rem;">Sering di-scan user</div>
                </div>
                <div class="rounded-3 d-flex align-items-center justify-content-center flex-shrink-0" style="width: 46px; height: 46px; background-color: #faf5ff; color: #9333ea;">
                    <i class="bi bi-bookmark-star fs-4"></i>
                </div>
            </div>
        </div>
    </div>

    <div class="card-soft overflow-hidden bg-white border shadow-sm rounded-3" style="border-color: #e2e8f0 !important;">
        <div class="p-4 border-bottom bg-white">
            <h5 class="section-heading mb-1" style="font-size: 1rem; font-weight: 700; color: #0f172a;">Daftar Aktivitas Prediksi</h5>
            <p class="section-sub mb-0 text-muted" style="font-size: 0.82rem;">Kumpulan riwayat pemindaian gambar nutrisi dari aplikasi klien seluler.</p>
        </div>
        
        <div class="table-responsive">
            <table class="admin-table table table-hover mb-0 align-middle">
                <thead>
                    <tr class="bg-light">
                        <th class="ps-4" style="width: 22%;">Pengguna</th>
                        <th style="width: 24%;">Hasil Klasifikasi AI</th>
                        <th style="width: 12%;">Takaran Porsi</th>
                        <th style="width: 14%;">Output Energi</th>
                        <th style="width: 14%;">Confidence Score</th>
                        <th class="pe-4" style="width: 14%;">Waktu</th>
                    </tr>
                </thead>
                <tbody>
                    @forelse($histories as $history)
                        <tr>
                            <td class="ps-4">
                                <div class="d-flex align-items-center gap-2">
                                    <div class="d-flex align-items-center justify-content-center rounded-circle font-monospace text-white fw-bold shadow-sm" 
                                         style="width: 32px; height: 32px; font-size: 0.8rem; background: linear-gradient(135deg, #3b82f6, #1d4ed8);">
                                        {{ strtoupper(substr($history->user->name ?? 'U', 0, 1)) }}
                                    </div>
                                    <span class="fw-semibold style-text-main" style="color: #334155;">{{ $history->user->name ?? '-' }}</span>
                                </div>
                            </td>
                            
                            <td>
                                <span class="fw-bold text-dark" style="font-size: 0.88rem; color: #0f172a !important;">{{ $history->food->nama_makanan ?? '-' }}</span>
                            </td>
                            
                            <td>
                                <span class="text-secondary fw-medium" style="font-size: 0.85rem;">{{ number_format($history->porsi_gram, 1) }} g</span>
                            </td>
                            
                            <td>
                                <div class="fw-bold text-dark" style="font-size: 0.88rem;">
                                    {{ number_format($history->kalori, 1) }} <span class="text-muted fw-normal small">kcal</span>
                                </div>
                            </td>
                            
                            <td>
                                @if($history->confidence_score)
                                    @php 
                                        $score = $history->confidence_score;
                                        $badgeColor = $score >= 85 ? 'bg-success-subtle text-success border-success-subtle' : ($score >= 60 ? 'bg-warning-subtle text-warning border-warning-subtle' : 'bg-danger-subtle text-danger border-danger-subtle');
                                    @endphp
                                    <span class="badge {{ $badgeColor }} border px-2.5 py-1.5 font-monospace" style="font-size: 0.78rem; font-weight: 600; border-radius: 4px;">
                                        {{ number_format($score, 1) }}%
                                    </span>
                                @else
                                    <span class="text-muted small">-</span>
                                @endif
                            </td>
                            
                            <td class="pe-4 text-secondary small font-monospace">
                                {{ $history->waktu_konsumsi ? \Carbon\Carbon::parse($history->waktu_konsumsi)->translatedFormat('d M Y • H:i') : '-' }}
                            </td>
                        </tr>
                    @empty
                        <tr>
                            <td colspan="6" class="text-center py-5 text-muted">
                                <i class="bi bi-patch-question d-block fs-3 mb-2" style="color: #94a3b8;"></i>
                                <span class="fw-medium">Belum ada riwayat aktivitas prediksi yang terdaftar pada sistem database.</span>
                            </td>
                        </tr>
                    @endforelse
                </tbody>
            </table>
        </div>

        <div class="p-3 bg-light border-top d-flex flex-column flex-sm-row align-items-center justify-content-between px-4 gap-3">
            <div class="text-secondary small text-center text-sm-start order-2 order-sm-1">
                Menampilkan <span class="fw-semibold text-dark">{{ $histories->firstItem() ?? 0 }}</span> - <span class="fw-semibold text-dark">{{ $histories->lastItem() ?? 0 }}</span> 
                dari <span class="fw-semibold text-dark">{{ $histories->total() }}</span> entri log AI.
            </div>
            <div class="pagination-wrapper order-1 order-sm-2">
                {{ $histories->appends(request()->query())->links('pagination::bootstrap-5') }}
            </div>
        </div>
    </div>
</div>

<style>
    .admin-table th {
        font-weight: 700 !important;
        text-transform: uppercase !important;
        letter-spacing: 0.05em !important;
        font-size: 11px !important;
        color: #64748b !important;
        padding-top: 14px !important;
        padding-bottom: 14px !important;
        border-bottom: 1px solid #e2e8f0 !important;
    }
    .admin-table tbody tr {
        transition: background-color 0.15s ease;
    }
    .admin-table tbody tr:hover {
        background-color: #f8fafc !important;
    }
    .admin-table td {
        border-bottom: 1px solid #f1f5f9 !important;
        padding-top: 12px !important;
        padding-bottom: 12px !important;
    }
    .style-text-main {
        font-size: 0.88rem;
    }

    /* FIX OVERSIZED BUTTONS PAGINATION SYSTEM */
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
    }
    .pagination-wrapper .page-item.active .page-link {
        background-color: #2563eb !important;
        border-color: #2563eb !important;
        color: #fff !important;
    }
    .pagination-wrapper .page-item.disabled .page-link {
        color: #94a3b8 !important;
        background-color: #f8fafc !important;
        border-color: #e2e8f0 !important;
    }
    .pagination-wrapper nav div:first-child {
        display: none !important;
    }
</style>
@endsection