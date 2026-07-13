@extends('layouts.admin')

@section('title', 'Dashboard - AIFood Admin')

@section('content')
    <!-- Header Informasi Welcome -->
    <div class="d-flex flex-column flex-md-row align-items-start align-items-md-center justify-content-between gap-3 mb-4">
        <div>
            <h1 class="fw-bold mb-1" style="color: var(--text-primary); letter-spacing: -0.02em; font-size: 1.75rem;">
                Selamat Datang Kembali, {{ Auth::user()->name }}! 🚀
            </h1>
            <p class="text-secondary mb-0">Pantau aktivitas log nutrisi, pertumbuhan pengguna, dan metrik akurasi pemindaian AI secara real-time.</p>
        </div>
        
        <!-- Filter Pelaporan Utama Terintegrasi -->
        <div class="bg-white border rounded-3 p-1 d-flex gap-1 shadow-sm flex-shrink-0">
            <button type="button" class="btn btn-sm px-3 fw-medium btn-outline-secondary border-0" id="filter-hari">Hari Ini</button>
            <button type="button" class="btn btn-sm px-3 fw-medium btn-primary border-0 shadow-sm" id="filter-minggu">7 Hari</button>
            <button type="button" class="btn btn-sm px-3 fw-medium btn-outline-secondary border-0" id="filter-bulan">1 Bulan</button>
            <button type="button" class="btn btn-sm px-3 fw-medium btn-outline-secondary border-0" id="filter-tahun">Tahun</button>
        </div>
    </div>

    <!-- Panel Kartu Statistik Utama -->
    <div class="row g-3 mb-4">
        <!-- Pengguna -->
        <div class="col-12 col-sm-6 col-xl-3">
            <div class="stat-card h-100">
                <div class="d-flex align-items-center justify-content-between">
                    <span class="stat-label fw-medium text-uppercase tracking-wider" style="font-size: 11px;">Total Pengguna Aktif</span>
                    <span class="stat-badge up" id="stat-user-trend"><i class="bi bi-arrow-up-short"></i> +8.3%</span>
                </div>
                <div class="stat-value" id="stat-user-val">{{ $totalUsers }}</div>
                <div class="d-flex align-items-center gap-2 mt-2">
                    <div class="stat-icon-wrap blue"><i class="bi bi-people-fill"></i></div>
                    <span class="text-muted-sm text-truncate">Pelanggan terdaftar aktif</span>
                </div>
            </div>
        </div>

        <!-- Database Makanan -->
        <div class="col-12 col-sm-6 col-xl-3">
            <div class="stat-card h-100">
                <div class="d-flex align-items-center justify-content-between">
                    <span class="stat-label fw-medium text-uppercase tracking-wider" style="font-size: 11px;">Katalog Makanan</span>
                    <span class="stat-badge up" id="stat-food-trend"><i class="bi bi-arrow-up-short"></i> +5.4%</span>
                </div>
                <div class="stat-value" id="stat-food-val">{{ $totalFoods }}</div>
                <div class="d-flex align-items-center gap-2 mt-2">
                    <div class="stat-icon-wrap green"><i class="bi bi-basket2-fill"></i></div>
                    <span class="text-muted-sm text-truncate">Item nutrisi terverifikasi</span>
                </div>
            </div>
        </div>

        <!-- Riwayat Prediksi -->
        <div class="col-12 col-sm-6 col-xl-3">
            <div class="stat-card h-100">
                <div class="d-flex align-items-center justify-content-between">
                    <span class="stat-label fw-medium text-uppercase tracking-wider" style="font-size: 11px;">Akumulasi Pemindaian</span>
                    <span class="stat-badge up" id="stat-history-trend"><i class="bi bi-arrow-up-short"></i> +12.1%</span>
                </div>
                <div class="stat-value" id="stat-history-val">{{ $totalHistories }}</div>
                <div class="d-flex align-items-center gap-2 mt-2">
                    <div class="stat-icon-wrap amber"><i class="bi bi-clock-history"></i></div>
                    <span class="text-muted-sm text-truncate">Total pindaian kamera gambar</span>
                </div>
            </div>
        </div>

        <!-- Akurasi Model AI -->
        <div class="col-12 col-sm-6 col-xl-3">
            <div class="stat-card h-100">
                <div class="d-flex align-items-center justify-content-between">
                    <span class="stat-label fw-medium text-uppercase tracking-wider" style="font-size: 11px;">Rata-rata Akurasi AI</span>
                    <span class="status-pill active font-monospace" style="font-size: 10px; padding: 2px 8px;">STABIL</span>
                </div>
                <div class="stat-value" id="stat-ai-val">94.8%</div>
                <div class="d-flex align-items-center gap-2 mt-2">
                    <div class="stat-icon-wrap purple"><i class="bi bi-cpu-fill"></i></div>
                    <span class="text-muted-sm text-truncate">Model: MobileNetV3-Food</span>
                </div>
            </div>
        </div>
    </div>

    <!-- Sektor Grafik dan Log Tabel Terbaru -->
    <div class="row g-4">
        <!-- Grafik Tren Pemindaian -->
        <div class="col-12 col-xl-8">
            <div class="card-soft p-4 mb-4">
                <div class="mb-4">
                    <h5 class="section-heading mb-1" id="chart-title">Grafik Tren Aktivitas Pemindaian (7 Hari Terakhir)</h5>
                    <p class="section-sub mb-0">Analisis visual jumlah pemindaian kalori makanan yang sukses diproses oleh AI.</p>
                </div>
                <div style="position: relative; height: 280px; width: 100%;">
                    <canvas id="predictionChart"></canvas>
                </div>
            </div>

            <!-- Tabel Aktivitas Pengguna Terbaru -->
            <div class="card-soft overflow-hidden">
                <div class="p-4 bg-white border-bottom d-flex align-items-center justify-content-between">
                    <div>
                        <h5 class="section-heading mb-1">Pengguna Baru Terdaftar</h5>
                        <p class="section-sub mb-0">Daftar akun konsumen terbaru yang baru bergabung ke dalam sistem aplikasi.</p>
                    </div>
                    <span class="text-muted-sm text-secondary"><i class="bi bi-arrow-clockwise me-1"></i>Diperbarui barusan</span>
                </div>
                <div class="table-responsive">
                    <table class="admin-table mb-0">
                        <thead>
                            <tr>
                                <th>Profil</th>
                                <th>Identifikasi Pengguna</th>
                                <th>Hak Akses</th>
                                <th>Tanggal Bergabung</th>
                                <th>Status</th>
                                <th class="text-end">Aksi</th>
                            </tr>
                        </thead>
                        <tbody>
                            @foreach ($latestUsers as $user)
                                @php
                                    $role = $user->roles()->latest()->first()?->role ?? 'user';
                                @endphp
                                <tr>
                                    <td>
                                        <div class="row-avatar bg-primary" style="--bs-bg-opacity: .12; color: var(--blue);">
                                            {{ strtoupper(substr($user->name, 0, 1)) }}
                                        </div>
                                    </td>
                                    <td>
                                        <div class="fw-semibold text-dark">{{ $user->name }}</div>
                                        <div class="text-muted small" style="font-size: 11px;">{{ $user->email }}</div>
                                    </td>
                                    <td>
                                        <span class="role-badge {{ $role === 'admin' ? 'admin' : 'user' }}">
                                            {{ $role === 'admin' ? 'Administrator' : 'Pengguna' }}
                                        </span>
                                    </td>
                                    <td>
                                        <div class="fw-medium text-secondary">{{ $user->created_at->format('d M Y') }}</div>
                                    </td>
                                    <td>
                                        <span class="status-pill active">Aktif</span>
                                    </td>
                                    <td class="text-end">
                                        <div class="d-inline-flex gap-1">
                                            <a href="#" class="action-btn view" title="Lihat Log"><i class="bi bi-eye"></i></a>
                                            <a href="#" class="action-btn edit" title="Ubah Data"><i class="bi bi-pencil-square"></i></a>
                                            <button class="action-btn del" title="Blokir Akses"><i class="bi bi-trash"></i></button>
                                        </div>
                                    </td>
                                </tr>
                            @endforeach
                        </tbody>
                    </table>
                </div>
            </div>
        </div>

        <!-- Sektor Kolom Kanan: Aksi Pintar & Wawasan Aplikasi -->
        <div class="col-12 col-xl-4">
            <!-- Kotak Tombol Pintas -->
            <div class="card-soft p-4 mb-4">
                <div class="mb-3">
                    <h5 class="section-heading mb-1">Aksi Cepat Admin</h5>
                    <p class="section-sub mb-0">Akses pintas langsung ke alur fitur sistem utama backend.</p>
                </div>
                <div class="d-flex flex-column gap-2">
                    <a href="{{ route('admin.foods.create') }}" class="quick-btn">
                        <div class="q-icon bg-light text-primary"><i class="bi bi-plus-circle"></i></div>
                        <span>Tambah Katalog Makanan Baru</span>
                    </a>
                    <a href="{{ route('admin.users.index') }}" class="quick-btn">
                        <div class="q-icon bg-light text-success"><i class="bi bi-person-gear"></i></div>
                        <span>Kelola Seluruh Pengguna</span>
                    </a>
                    <a href="{{ route('admin.foods.index') }}" class="quick-btn">
                        <div class="q-icon bg-light text-warning"><i class="bi bi-journal-text"></i></div>
                        <span>Review Data Makanan</span>
                    </a>
                    <a href="{{ route('admin.dashboard') }}" class="quick-btn">
                        <div class="q-icon bg-light text-dark"><i class="bi bi-sliders2"></i></div>
                        <span>Buka Ringkasan Dashboard</span>
                    </a>
                </div>
            </div>

            <!-- Panel Wawasan Ringkas -->
            <div class="card-soft p-4">
                <div class="mb-3">
                    <h5 class="section-heading mb-1">Wawasan & Insight Performa</h5>
                    <p class="section-sub mb-0">Parameter agregasi tren performa komparatif aplikasi.</p>
                </div>
                <p class="text-muted small mb-3">
                    Infrastruktur Cloud AI berjalan stabil. Rasio pemindaian dari aplikasi klien seluler (Flutter) menunjukkan pertumbuhan positif yang konsisten tanpa adanya error penolakan gambar.
                </p>
                <div class="d-flex flex-column gap-2">
                    <div class="insight-card d-flex align-items-center justify-content-between">
                        <div>
                            <div class="insight-label">Pertumbuhan Pengguna Mingguan</div>
                            <div class="insight-val positive" id="insight-user-growth">+24%</div>
                        </div>
                        <i class="bi bi-graph-up text-success fs-4"></i>
                    </div>
                    <div class="insight-card d-flex align-items-center justify-content-between">
                        <div>
                            <div class="insight-label">Entri Makanan Unik Baru</div>
                            <div class="insight-val positive" id="insight-food-growth">+12%</div>
                        </div>
                        <i class="bi bi-folder-check text-success fs-4"></i>
                    </div>
                </div>
            </div>
        </div>
    </div>
@endsection

@push('scripts')
    <script>
        document.addEventListener("DOMContentLoaded", function () {
            const ctx = document.getElementById('predictionChart').getContext('2d');
            
            // Inisialisasi Grafik Chart Utama
            let chartInstance = new Chart(ctx, {
                type: 'line',
                data: {
                    labels: ['Sen', 'Sel', 'Rab', 'Kam', 'Jum', 'Sab', 'Min'],
                    datasets: [{
                        label: 'Pemindaian Sukses',
                        data: [28, 35, 30, 42, 38, 45, 35],
                        borderColor: '#2563eb',
                        backgroundColor: 'rgba(37, 99, 235, 0.06)',
                        tension: 0.38,
                        fill: true,
                        pointRadius: 4,
                        pointBackgroundColor: '#2563eb',
                        pointBorderColor: '#ffffff',
                        pointBorderWidth: 1.5
                    }]
                },
                options: {
                    responsive: true,
                    maintainAspectRatio: false,
                    plugins: {
                        legend: { display: false }
                    },
                    scales: {
                        x: {
                            grid: { display: false },
                            ticks: { font: { family: 'Inter', size: 11 }, color: '#94a3b8' }
                        },
                        y: {
                            beginAtZero: true,
                            grid: { color: 'rgba(226, 232, 240, 0.6)' },
                            ticks: { font: { family: 'Inter', size: 11 }, color: '#94a3b8' }
                        }
                    }
                }
            });

            // Logika Frontend Simulasi Filter Waktu (Hari Ini / 7 Hari / 1 Bulan / Tahun)
            const buttons = [
                { id: 'filter-hari', labels: ['00:00', '04:00', '08:00', '12:00', '16:00', '20:00'], data: [2, 5, 12, 25, 18, 35], title: 'Aktivitas Pemindaian (Hari Ini)', user: '{{ $totalUsers }}', food: '{{ $totalFoods }}', history: '35', utrend: '+0.5%', ftrend: '0%', htrend: '+3.8%' },
                { id: 'filter-minggu', labels: ['Sen', 'Sel', 'Rab', 'Kam', 'Jum', 'Sab', 'Min'], data: [28, 35, 30, 42, 38, 45, 35], title: 'Aktivitas Pemindaian (7 Hari Terakhir)', user: '{{ $totalUsers }}', food: '{{ $totalFoods }}', history: '{{ $totalHistories }}', utrend: '+8.3%', ftrend: '+5.4%', htrend: '+12.1%' },
                { id: 'filter-bulan', labels: ['W1', 'W2', 'W3', 'W4'], data: [110, 145, 130, 165], title: 'Aktivitas Pemindaian (1 Bulan Terakhir)', user: '{{ $totalUsers }}', food: '{{ $totalFoods }}', history: '550', utrend: '+18.2%', ftrend: '+12.4%', htrend: '+24.5%' },
                { id: 'filter-tahun', labels: ['Jan', 'Feb', 'Mar', 'Apr', 'Mei', 'Jun', 'Jul', 'Agu', 'Sep', 'Okt', 'Nov', 'Des'], data: [450, 520, 610, 580, 710, 840, 910, 890, 950, 1020, 1150, 1280], title: 'Aktivitas Pemindaian (Tahun Ini)', user: '{{ $totalUsers }}', food: '{{ $totalFoods }}', history: '10,910', utrend: '+45.8%', ftrend: '+34.2%', htrend: '+68.1%' }
            ];

            buttons.forEach(btn => {
                const element = document.getElementById(btn.id);
                if(element) {
                    element.addEventListener('click', function() {
                        // Reset kelas tombol aktif
                        buttons.forEach(b => {
                            const el = document.getElementById(b.id);
                            if(el) {
                                el.classList.remove('btn-primary', 'shadow-sm');
                                el.classList.add('btn-outline-secondary');
                            }
                        });
                        
                        // Set tombol ini aktif
                        element.classList.remove('btn-outline-secondary');
                        element.classList.add('btn-primary', 'shadow-sm');

                        // Ganti Judul Grafik
                        document.getElementById('chart-title').innerText = btn.title;

                        // Manipulasi Data Angka Statistik Sesuai Filter secara Interaktif
                        document.getElementById('stat-user-val').innerText = btn.user;
                        document.getElementById('stat-food-val').innerText = btn.food;
                        document.getElementById('stat-history-val').innerText = btn.history;

                        // Mengubah Nilai Lencana Tren Klasifikasi
                        document.getElementById('stat-user-trend').innerHTML = `<i class="bi bi-arrow-up-short"></i> ${btn.utrend}`;
                        document.getElementById('stat-food-trend').innerHTML = `<i class="bi bi-arrow-up-short"></i> ${btn.ftrend}`;
                        document.getElementById('stat-history-trend').innerHTML = `<i class="bi bi-arrow-up-short"></i> ${btn.htrend}`;

                        // Update Data Grafik secara Real-time
                        chartInstance.data.labels = btn.labels;
                        chartInstance.data.datasets[0].data = btn.data;
                        chartInstance.update();
                    });
                }
            });
        });
    </script>
@endpush