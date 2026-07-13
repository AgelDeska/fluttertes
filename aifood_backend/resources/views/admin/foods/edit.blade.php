@extends('layouts.admin')

@section('title', 'Edit Data Makanan - AIFood Admin')
@section('page_title', 'Katalog Pangan')

@section('content')
<div class="container-fluid p-0">
    
    <div class="d-flex flex-column flex-sm-row align-items-start align-items-sm-center justify-content-between mb-4 pb-3 border-bottom gap-3">
        <div>
            <div class="d-flex align-items-center gap-2 mb-1">
                <span class="badge bg-primary-subtle text-primary fw-semibold px-2 py-1" style="font-size: 0.725rem; border: 1px solid rgba(37,99,235,0.15);">DATASET ID: #{{ $food->id }}</span>
                <span class="text-muted small">/</span>
                <span class="text-muted small">Katalog Makanan</span>
                <span class="text-muted small">/</span>
                <span class="text-muted small">Edit</span>
            </div>
            <h1 class="fw-bold m-0" style="color: var(--text-primary); letter-spacing: -0.02em; font-size: 1.6rem;">
                Modifikasi Komposisi Nutrisi
            </h1>
        </div>
        <a href="{{ route('admin.foods.index') }}" class="btn btn-sm px-3 py-2 fw-medium btn-outline-secondary d-flex align-items-center gap-2" style="border-radius: 6px; font-size: 0.85rem; transition: all 0.2s;">
            <i class="bi bi-arrow-left"></i>
            <span>Kembali ke Katalog</span>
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

    <form method="POST" action="{{ route('admin.foods.update', $food) }}">
        @csrf
        @method('PUT')

        <div class="row g-4">
            
            <div class="col-12 col-xl-8">
                
                <div class="card border border-slate-200 shadow-sm mb-4" style="border-radius: 8px; border: 1px solid #e2e8f0;">
                    <div class="card-header bg-white py-3 px-4 d-flex align-items-center gap-2 border-bottom" style="border-top-left-radius: 8px; border-top-right-radius: 8px;">
                        <div class="p-1.5 bg-primary-subtle text-primary rounded-2 d-flex align-items-center justify-content-center" style="width: 28px; height: 28px; background-color: #eff6ff; color: #2563eb;">
                            <i class="bi bi-bookmark-star fs-6"></i>
                        </div>
                        <h5 class="fw-bold m-0 text-dark" style="font-size: 0.95rem;">Identifikasi Komoditas & Labeling AI</h5>
                    </div>
                    <div class="card-body p-4 bg-white">
                        <div class="row g-3">
                            <div class="col-12">
                                <label class="form-label fw-semibold text-secondary small mb-1">Nama Makanan / Produk Pangan</label>
                                <input type="text" name="nama_makanan" class="form-control form-control-modern fw-medium" value="{{ old('nama_makanan', $food->nama_makanan) }}" placeholder="Contoh: Nasi Goreng Ayam Kampoeng" required>
                            </div>
                            <div class="col-12 col-sm-6">
                                <label class="form-label fw-semibold text-secondary small mb-1">Kode TKPI (Tabel Komposisi Pangan Indonesia)</label>
                                <input type="text" name="kode_tkpi" class="form-control form-control-modern font-monospace" value="{{ old('kode_tkpi', $food->kode_tkpi) }}" placeholder="Contoh: A-G001">
                            </div>
                            <div class="col-12 col-sm-6">
                                <label class="form-label fw-semibold text-secondary small mb-1">Label Dataset Machine Learning (Python Class)</label>
                                <input type="text" name="label_ml" class="form-control form-control-modern font-monospace" value="{{ old('label_ml', $food->label_ml) }}" placeholder="Contoh: fried_rice">
                            </div>
                        </div>
                    </div>
                </div>

                <div class="card border border-slate-200 shadow-sm" style="border-radius: 8px; border: 1px solid #e2e8f0;">
                    <div class="card-header bg-white py-3 px-4 d-flex align-items-center gap-2 border-bottom">
                        <div class="p-1.5 rounded-2 d-flex align-items-center justify-content-center" style="width: 28px; height: 28px; background-color: #f0fdf4; color: #16a34a;">
                            <i class="bi bi-activity fs-6"></i>
                        </div>
                        <h5 class="fw-bold m-0 text-dark" style="font-size: 0.95rem;">Komposisi Zat Gizi Makro <span class="text-muted fw-normal" style="font-size: 0.8rem;">(Takaran Saji Dasar Per 100g)</span></h5>
                    </div>
                    <div class="card-body p-4 bg-white">
                        <div class="row g-3">
                            <div class="col-6 col-md-3">
                                <label class="form-label fw-semibold text-secondary small mb-1">Protein</label>
                                <div class="input-group input-group-modern border-green">
                                    <input type="number" step="0.01" name="protein_per_100g" class="form-control text-center fw-semibold text-dark" value="{{ old('protein_per_100g', $food->protein_per_100g) }}" placeholder="0.00">
                                    <span class="input-group-text px-2.5 small">g</span>
                                </div>
                            </div>
                            <div class="col-6 col-md-3">
                                <label class="form-label fw-semibold text-secondary small mb-1">Lemak</label>
                                <div class="input-group input-group-modern border-amber">
                                    <input type="number" step="0.01" name="lemak_per_100g" class="form-control text-center fw-semibold text-dark" value="{{ old('lemak_per_100g', $food->lemak_per_100g) }}" placeholder="0.00">
                                    <span class="input-group-text px-2.5 small">g</span>
                                </div>
                            </div>
                            <div class="col-6 col-md-3">
                                <label class="form-label fw-semibold text-secondary small mb-1">Karbohidrat</label>
                                <div class="input-group input-group-modern border-blue">
                                    <input type="number" step="0.01" name="karbohidrat_per_100g" class="form-control text-center fw-semibold text-dark" value="{{ old('karbohidrat_per_100g', $food->karbohidrat_per_100g) }}" placeholder="0.00">
                                    <span class="input-group-text px-2.5 small">g</span>
                                </div>
                            </div>
                            <div class="col-6 col-md-3">
                                <label class="form-label fw-semibold text-secondary small mb-1">Serat (Fiber)</label>
                                <div class="input-group input-group-modern border-purple">
                                    <input type="number" step="0.01" name="serat_per_100g" class="form-control text-center fw-semibold text-dark" value="{{ old('serat_per_100g', $food->serat_per_100g) }}" placeholder="0.00">
                                    <span class="input-group-text px-2.5 small">g</span>
                                </div>
                            </div>
                        </div>
                    </div>
                </div>

            </div>

            <div class="col-12 col-xl-4">
                <div class="card border shadow-sm" style="border-radius: 8px; border: 1px solid #e2e8f0; position: sticky; top: 24px; background-color: #fff;">
                    <div class="card-header bg-white py-3 px-4 border-bottom">
                        <h5 class="fw-bold m-0 text-dark" style="font-size: 0.95rem;">Parameter Densitas Energi</h5>
                    </div>
                    <div class="card-body p-4">
                        
                        <div class="mb-4">
                            <label class="form-label fw-bold text-secondary small mb-1">Total Energi Utama (Kalori)</label>
                            <div class="input-group input-group-modern shadow-inner">
                                <span class="input-group-text bg-light border-end-0 px-3 text-muted"><i class="bi bi-fire text-danger fs-5"></i></span>
                                <input type="number" step="0.01" name="kalori_per_100g" class="form-control form-control-lg fw-bold text-dark text-end pe-3" value="{{ old('kalori_per_100g', $food->kalori_per_100g) }}" placeholder="0.00" style="font-size: 1.35rem; letter-spacing: -0.02em;" required>
                                <span class="input-group-text bg-white border-start-0 fw-bold text-secondary px-3" style="font-size: 0.85rem;">kcal</span>
                            </div>
                            <div class="form-text text-muted mt-2" style="font-size: 0.75rem; line-height: 1.4;">
                                <i class="bi bi-info-circle me-1"></i> Nilai ini menjadi basis referensi utama algoritma AI Mobile saat melakukan pencocokan gambar (*image recognition value*).
                            </div>
                        </div>

                        <div class="p-3 mb-4 rounded-3" style="font-size: 0.78rem; border: 1px solid #e2e8f0; background-color: #f8fafc;">
                            <div class="d-flex justify-content-between mb-1.5 pb-1.5 border-bottom border-dashed">
                                <span class="text-secondary">Status Integrasi:</span>
                                <span class="fw-semibold {{ $food->label_ml ? 'text-success' : 'text-warning' }}">
                                    {!! $food->label_ml ? '<i class="bi bi-cpu-fill me-1"></i>Dataset Siap' : '<i class="bi bi-exclamation-circle me-1"></i>Tanpa Label AI' !!}
                                </span>
                            </div>
                            <div class="d-flex justify-content-between">
                                <span class="text-secondary">Indeks Kode TKPI:</span>
                                <span class="font-monospace fw-bold text-dark">{{ $food->kode_tkpi ?? 'N/A (Belum Terindeks)' }}</span>
                            </div>
                        </div>

                        <div class="d-flex flex-column gap-2">
                            <button type="submit" class="btn btn-primary w-100 py-2.5 fw-semibold d-flex align-items-center justify-content-center gap-2 shadow-sm" style="border-radius: 6px; font-size: 0.88rem;">
                                <i class="bi bi-cloud-check-fill fs-5"></i>
                                <span>Simpan Perubahan</span>
                            </button>
                            <a href="{{ route('admin.foods.index') }}" class="btn btn-light w-100 py-2.5 border text-secondary fw-medium" style="border-radius: 6px; font-size: 0.88rem; background-color: #fafafa;">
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
        padding: 0.58rem 0.75rem !important;
        color: #334155 !important;
        transition: all 0.15s ease-in-out !important;
    }
    .form-control-modern:focus, .input-group-modern .form-control:focus {
        border-color: #3b82f6 !important;
        box-shadow: 0 0 0 3px rgba(59, 130, 246, 0.12) !important;
        color: #0f172a !important;
    }
    .input-group-modern .form-control {
        border-radius: 6px 0 0 6px !important;
        border: 1px solid #cbd5e1 !important;
        border-right: none !important;
        font-size: 0.88rem !important;
        padding: 0.55rem 0.75rem !important;
    }
    .input-group-modern .input-group-text {
        background-color: #f8fafc !important;
        border: 1px solid #cbd5e1 !important;
        border-left: none !important;
        color: #64748b !important;
        font-size: 0.8rem !important;
        font-weight: 500;
        border-radius: 0 6px 6px 0 !important;
    }
    
    /* Garis Aksen Sisi Kanan Input Gizi (Pencegah Salah Input Data Makro) */
    .border-green .input-group-text { border-left: 3px solid #16a34a !important; }
    .border-amber .input-group-text { border-left: 3px solid #d97706 !important; }
    .border-blue .input-group-text { border-left: 3px solid #2563eb !important; }
    .border-purple .input-group-text { border-left: 3px solid #9333ea !important; }

    .border-dashed {
        border-style: dashed !important;
    }
</style>
@endsection