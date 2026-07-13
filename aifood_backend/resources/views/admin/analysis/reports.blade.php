@extends('layouts.admin')

@section('title', 'Laporan Tahunan - AIFood Admin')
@section('page_title', 'Laporan Tahunan')

@section('content')
<div class="container-fluid p-0">
    
    <div class="d-flex flex-column flex-lg-row align-items-start align-items-lg-center justify-content-between gap-3 mb-4">
        <div>
            <h1 class="fw-bold mb-1" style="color: #0f172a; letter-spacing: -0.02em; font-size: 1.65rem;">Laporan Tahunan 📊</h1>
            <p class="text-secondary mb-0" style="font-size: 0.88rem;">Ringkasan performa pengguna, akumulasi data nutrisi, dan metrik aktivitas sistem secara berkala.</p>
        </div>
        
        <form method="GET" class="d-flex gap-2 w-100 w-lg-auto align-items-center justify-content-lg-end">
            <div style="min-width: 140px;">
                <select name="year" class="form-select text-secondary" style="border-radius: 6px; font-size: 0.85rem; border-color: #cbd5e1;">
                    @foreach($years as $itemYear)
                        <option value="{{ $itemYear }}" {{ $itemYear == $year ? 'selected' : '' }}>
                            🗓️ Tahun {{ $itemYear }}
                        </option>
                    @endforeach
                </select>
            </div>
            <button type="submit" class="btn btn-primary px-4 fw-medium d-flex align-items-center gap-2" style="border-radius: 6px; font-size: 0.85rem; background-color: #2563eb; border-color: #2563eb;">
                <i class="bi bi-filter"></i>
                <span>Lihat Laporan</span>
            </button>
        </form>
    </div>

    <div class="row g-3 mb-4">
        <div class="col-12 col-sm-6 col-xl-3">
            <div class="p-4 bg-white border rounded-3 shadow-sm d-flex align-items-center justify-content-between" style="border-color: #e2e8f0 !important;">
                <div>
                    <div class="text-secondary fw-semibold mb-1" style="font-size: 0.72rem; text-transform: uppercase; letter-spacing: 0.05em; color: #64748b !important;">Total Pengguna</div>
                    <div class="fw-bold text-dark fs-2" style="letter-spacing: -0.03em; color: #0f172a !important;">{{ number_format($totalUsers) }}</div>
                    <div class="text-muted small mt-1" style="font-size: 0.75rem;">Terdaftar dalam database</div>
                </div>
                <div class="rounded-3 d-flex align-items-center justify-content-center" style="width: 46px; height: 46px; background-color: #eff6ff; color: #2563eb;">
                    <i class="bi bi-people fs-4"></i>
                </div>
            </div>
        </div>
        
        <div class="col-12 col-sm-6 col-xl-3">
            <div class="p-4 bg-white border rounded-3 shadow-sm d-flex align-items-center justify-content-between" style="border-color: #e2e8f0 !important;">
                <div>
                    <div class="text-secondary fw-semibold mb-1" style="font-size: 0.72rem; text-transform: uppercase; letter-spacing: 0.05em; color: #64748b !important;">Pengguna Aktif</div>
                    <div class="fw-bold text-dark fs-2" style="letter-spacing: -0.03em; color: #0f172a !important;">{{ number_format($activeUsers) }}</div>
                    <div class="text-success small mt-1 fw-medium" style="font-size: 0.75rem;"><i class="bi bi-lightning-charge-fill"></i> Retensi Stabil</div>
                </div>
                <div class="rounded-3 d-flex align-items-center justify-content-center" style="width: 46px; height: 46px; background-color: #f0fdf4; color: #16a34a;">
                    <i class="bi bi-person-check fs-4"></i>
                </div>
            </div>
        </div>
        
        <div class="col-12 col-sm-6 col-xl-3">
            <div class="p-4 bg-white border rounded-3 shadow-sm d-flex align-items-center justify-content-between" style="border-color: #e2e8f0 !important;">
                <div>
                    <div class="text-secondary fw-semibold mb-1" style="font-size: 0.72rem; text-transform: uppercase; letter-spacing: 0.05em; color: #64748b !important;">Katalog Makanan</div>
                    <div class="fw-bold text-dark fs-2" style="letter-spacing: -0.03em; color: #0f172a !important;">{{ number_format($totalFoods) }}</div>
                    <div class="text-muted small mt-1" style="font-size: 0.75rem;">Item gizi terverifikasi</div>
                </div>
                <div class="rounded-3 d-flex align-items-center justify-content-center" style="width: 46px; height: 46px; background-color: #fff7ed; color: #ea580c;">
                    <i class="bi bi-journal-text fs-4"></i>
                </div>
            </div>
        </div>
        
        <div class="col-12 col-sm-6 col-xl-3">
            <div class="p-4 bg-white border rounded-3 shadow-sm d-flex align-items-center justify-content-between" style="border-color: #e2e8f0 !important;">
                <div>
                    <div class="text-secondary fw-semibold mb-1" style="font-size: 0.72rem; text-transform: uppercase; letter-spacing: 0.05em; color: #64748b !important;">Aktivitas Sistem</div>
                    <div class="fw-bold text-dark fs-2" style="letter-spacing: -0.03em; color: #0f172a !important;">{{ number_format($recentActivity->count()) }}</div>
                    <div class="text-muted small mt-1" style="font-size: 0.75rem;">Siklus transaksi berjalan</div>
                </div>
                <div class="rounded-3 d-flex align-items-center justify-content-center" style="width: 46px; height: 46px; background-color: #faf5ff; color: #9333ea;">
                    <i class="bi bi-activity fs-4"></i>
                </div>
            </div>
        </div>
    </div>

    <div class="card-soft overflow-hidden bg-white border shadow-sm rounded-3 mb-4" style="border-color: #e2e8f0 !important;">
        <div class="p-4 border-bottom bg-white">
            <h5 class="section-heading mb-1" style="font-size: 1rem; font-weight: 700; color: #0f172a;">Ringkasan Bulanan Tahun {{ $year }}</h5>
            <p class="section-sub mb-0 text-muted" style="font-size: 0.82rem;">Perbandingan dan rekapitulasi data operasional gizi serta pertumbuhan pengguna per bulan.</p>
        </div>
        
        <div class="table-responsive">
            <table class="admin-table table table-hover mb-0 align-middle">
                <thead>
                    <tr class="bg-light">
                        <th class="ps-4" style="width: 25%;">Bulan</th>
                        <th style="width: 25%;">Total Konsumsi Energi</th>
                        <th style="width: 25%;">Pertumbuhan Pengguna Baru</th>
                        <th class="pe-4" style="width: 25%;">Volume Aktivitas Log</th>
                    </tr>
                </thead>
                <tbody>
                    @foreach($monthly as $item)
                        <tr>
                            <td class="ps-4">
                                <span class="fw-semibold text-dark" style="font-size: 0.88rem; color: #0f172a !important;">
                                    🗓️ {{ $item['month'] }}
                                </span>
                            </td>
                            <td>
                                <div class="fw-bold text-dark" style="font-size: 0.88rem;">
                                    {{ number_format($item['total'], 1) }} <span class="text-muted fw-normal small">kcal</span>
                                </div>
                            </td>
                            <td>
                                <span class="badge bg-light text-dark border px-2.5 py-1.5 font-monospace" style="font-size: 0.82rem; border-color: #cbd5e1 !important; color: #334155 !important;">
                                    +{{ $item['users'] }} User
                                </span>
                            </td>
                            <td class="pe-4 font-monospace text-secondary" style="font-size: 0.85rem;">
                                {{ number_format($item['logs']) }} hit
                            </td>
                        </tr>
                    @endforeach
                </tbody>
            </table>
        </div>
    </div>

    <div class="card-soft overflow-hidden bg-white border shadow-sm rounded-3" style="border-color: #e2e8f0 !important;">
        <div class="p-4 border-bottom bg-white">
            <h5 class="section-heading mb-1" style="font-size: 1rem; font-weight: 700; color: #0f172a;">Log Jejak Aktivitas Terbaru</h5>
            <p class="section-sub mb-0 text-muted" style="font-size: 0.82rem;">Audit internal sistem untuk memantau aksi komputasi pengguna secara langsung.</p>
        </div>
        
        <div class="table-responsive">
            <table class="admin-table table table-hover mb-0 align-middle">
                <thead>
                    <tr class="bg-light">
                        <th class="ps-4" style="width: 25%;">Waktu Transaksi</th>
                        <th style="width: 30%;">Identitas Pengguna</th>
                        <th style="width: 30%;">Deskripsi Aksi Operasional</th>
                        <th class="pe-4 text-end" style="width: 15%;">Status</th>
                    </tr>
                </thead>
                <tbody>
                    @forelse($recentActivity as $log)
                        <tr>
                            <td class="ps-4 text-secondary small font-monospace">
                                {{ $log->created_at->translatedFormat('d M Y • H:i') }}
                            </td>
                            
                            <td>
                                <div class="d-flex align-items-center gap-2">
                                    <div class="d-flex align-items-center justify-content-center rounded-circle font-monospace text-white fw-bold shadow-sm" 
                                         style="width: 28px; height: 28px; font-size: 0.75rem; background: linear-gradient(135deg, #475569, #1e293b);">
                                        {{ strtoupper(substr($log->user->name ?? 'A', 0, 1)) }}
                                    </div>
                                    <span class="fw-semibold" style="font-size: 0.85rem; color: #334155;">{{ $log->user->name ?? 'System' }}</span>
                                </div>
                            </td>
                            
                            <td>
                                <span class="fw-medium text-dark" style="font-size: 0.85rem; color: #334155 !important;">{{ $log->aksi }}</span>
                            </td>
                            
                            <td class="pe-4 text-end">
                                @if($log->status === 'success')
                                    <span class="badge bg-success-subtle text-success border border-success-subtle px-2.5 py-1.5" style="border-radius: 4px; font-size: 0.78rem; font-weight: 600;">
                                        Success
                                    </span>
                                @else
                                    <span class="badge bg-danger-subtle text-danger border border-danger-subtle px-2.5 py-1.5" style="border-radius: 4px; font-size: 0.78rem; font-weight: 600;">
                                        {{ ucfirst($log->status) }}
                                    </span>
                                @endif
                            </td>
                        </tr>
                    @empty
                        <tr>
                            <td colspan="4" class="text-center py-5 text-muted">
                                <i class="bi bi-journal-x d-block fs-3 mb-2" style="color: #94a3b8;"></i>
                                <span class="fw-medium">Belum terdeteksi adanya rekaman aktivitas log terbaru pada server.</span>
                            </td>
                        </tr>
                    @endforelse
                </tbody>
            </table>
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
</style>
@endsection