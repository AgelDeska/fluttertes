<aside class="sidebar">

    {{-- Brand / Logo --}}
    <div class="sidebar-brand">
        <div class="d-flex align-items-center gap-2">
            <div class="brand-logo">
                <i class="bi bi-fire"></i>
            </div>
            <span class="brand-name">AIFood Admin</span>
        </div>
    </div>

    {{-- Navigasi Menu --}}
    <nav class="d-flex flex-column gap-1 mt-3 flex-grow-1">
        <span class="nav-section-label">Utama</span>

        <a href="{{ route('admin.dashboard') }}"
           class="nav-link d-flex align-items-center gap-2 {{ request()->routeIs('admin.dashboard') ? 'active' : '' }}">
            <i class="bi bi-grid-1x2-fill nav-icon"></i>
            <span>Dashboard</span>
        </a>

        <a href="{{ route('admin.users.index') }}" 
           class="nav-link d-flex align-items-center gap-2 {{ request()->routeIs('admin.users*') ? 'active' : '' }}">
            <i class="bi bi-people nav-icon"></i>
            <span>Manajemen Pengguna</span>
        </a>

        <a href="{{ route('admin.foods.index') }}" 
           class="nav-link d-flex align-items-center gap-2 {{ request()->routeIs('admin.foods*') ? 'active' : '' }}">
            <i class="bi bi-egg-fried nav-icon"></i>
            <span>Data Makanan</span>
        </a>

        <span class="nav-section-label mt-2">Analisis & Data</span>

        <a href="{{ route('admin.predictions.index') }}" 
           class="nav-link d-flex align-items-center gap-2 {{ request()->routeIs('admin.predictions*') ? 'active' : '' }}">
            <i class="bi bi-cpu nav-icon"></i>
            <span>Riwayat Prediksi AI</span>
        </a>

        <a href="{{ route('admin.reports.index') }}" 
           class="nav-link d-flex align-items-center gap-2 {{ request()->routeIs('admin.reports*') ? 'active' : '' }}">
            <i class="bi bi-bar-chart-steps nav-icon"></i>
            <span>Laporan Tahunan</span>
        </a>

        <span class="nav-section-label mt-2">Pengaturan</span>

        <a href="#" 
           class="nav-link d-flex align-items-center gap-2 {{ request()->routeIs('admin.settings*') ? 'active' : '' }}">
            <i class="bi bi-sliders nav-icon"></i>
            <span>Konfigurasi Sistem</span>
        </a>
    </nav>

    {{-- Profil Pengguna & Keluar --}}
    <div class="sidebar-footer">
        <div class="sidebar-user d-flex align-items-center gap-2 mb-3">
            <div class="sidebar-avatar">
                {{ strtoupper(substr(Auth::user()->name ?? 'A', 0, 1)) }}
            </div>
            <div class="flex-grow-1 overflow-hidden" style="min-width: 0;">
                <div class="sidebar-user-name text-truncate">{{ Auth::user()->name ?? 'Admin' }}</div>
                <div class="sidebar-user-role text-truncate">Administrator Utama</div>
            </div>
        </div>

        <form method="POST" action="{{ route('admin.logout') }}">
            @csrf
            <button type="submit" class="btn-logout w-100 d-flex align-items-center justify-content-center gap-2">
                <i class="bi bi-box-arrow-left"></i>
                <span>Keluar Sistem</span>
            </button>
        </form>
    </div>

</aside>