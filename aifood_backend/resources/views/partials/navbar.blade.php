<header class="topbar d-flex align-items-center justify-content-between gap-3">

    {{-- Left: Page breadcrumb / title --}}
    <div class="d-flex align-items-center gap-2">
        <span class="topbar-page-title">@yield('page_title', 'Dashboard')</span>
    </div>

    {{-- Right: Actions --}}
    <div class="d-flex align-items-center gap-2">

        {{-- Search --}}
        <div class="topbar-search d-flex align-items-center gap-2">
            <i class="bi bi-search topbar-search-icon"></i>
            <input type="search" class="topbar-search-input" placeholder="Search...">
        </div>

        {{-- Notification --}}
        <div class="topbar-icon-btn position-relative">
            <i class="bi bi-bell"></i>
            <span class="notif-dot"></span>
        </div>

        {{-- Divider --}}
        <div class="topbar-divider"></div>

        {{-- Avatar --}}
        <div class="d-flex align-items-center gap-2">
            <div class="topbar-avatar">
                {{ strtoupper(substr(Auth::user()->name ?? 'A', 0, 1)) }}
            </div>
            <div class="topbar-user-info d-none d-md-block">
                <div class="topbar-user-name">{{ Auth::user()->name ?? 'Admin' }}</div>
                <div class="topbar-user-role">Administrator</div>
            </div>
        </div>

    </div>

</header>