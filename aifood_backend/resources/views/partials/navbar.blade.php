<header class="topbar d-flex align-items-center justify-content-between">

    {{-- Sisi Kiri: Judul Halaman Dinamis --}}
    <div class="topbar-page-title">
        @yield('page_title', 'Ringkasan Dashboard')
    </div>

    {{-- Sisi Kanan: Pencarian, Notifikasi & Profil --}}
    <div class="d-flex align-items-center gap-3">

        {{-- Fitur Pencarian Cepat --}}
        <div class="topbar-search d-flex align-items-center gap-2 d-none d-sm-flex">
            <i class="bi bi-search topbar-search-icon"></i>
            <input type="search" class="topbar-search-input" placeholder="Cari parameter data...">
        </div>

        {{-- Pusat Notifikasi Sistem --}}
        <div class="position-relative">
            <button class="topbar-icon-btn">
                <i class="bi bi-bell"></i>
            </button>
            <span class="notif-dot"></span>
        </div>

        <div class="topbar-divider"></div>

        {{-- Foto / Profil Informasi --}}
        <div class="d-flex align-items-center gap-2">
            <div class="topbar-avatar">
                {{ strtoupper(substr(Auth::user()->name ?? 'A', 0, 1)) }}
            </div>
            <div class="d-none d-md-block">
                <div class="topbar-user-name">{{ Auth::user()->name ?? 'Admin' }}</div>
                <div class="topbar-user-role">Super Admin</div>
            </div>
        </div>

    </div>

</header>