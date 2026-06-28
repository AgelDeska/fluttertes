<aside class="sidebar d-flex flex-column">

    {{-- Brand --}}
    <div class="sidebar-brand">
        <div class="d-flex align-items-center gap-2">
            <div class="brand-logo">
                <i class="bi bi-lightning-charge-fill"></i>
            </div>
            <span class="brand-name">AIFood</span>
        </div>
    </div>

    {{-- Navigation --}}
    <nav class="nav flex-column gap-1 mt-3">
        <span class="nav-section-label">Main</span>

        <a href="{{ route('admin.dashboard') }}"
           class="nav-link d-flex align-items-center gap-3 {{ request()->routeIs('admin.dashboard') ? 'active' : '' }}">
            <i class="bi bi-grid-1x2-fill nav-icon"></i>
            <span>Dashboard</span>
        </a>

        <a href="#" class="nav-link d-flex align-items-center gap-3 {{ request()->routeIs('admin.users*') ? 'active' : '' }}">
            <i class="bi bi-people-fill nav-icon"></i>
            <span>Users</span>
        </a>

        <a href="#" class="nav-link d-flex align-items-center gap-3 {{ request()->routeIs('admin.foods*') ? 'active' : '' }}">
            <i class="bi bi-basket2-fill nav-icon"></i>
            <span>Foods</span>
        </a>

        <span class="nav-section-label mt-2">Analytics</span>

        <a href="#" class="nav-link d-flex align-items-center gap-3 {{ request()->routeIs('admin.predictions*') ? 'active' : '' }}">
            <i class="bi bi-graph-up-arrow nav-icon"></i>
            <span>Prediction History</span>
        </a>

        <a href="#" class="nav-link d-flex align-items-center gap-3 {{ request()->routeIs('admin.reports*') ? 'active' : '' }}">
            <i class="bi bi-bar-chart-line-fill nav-icon"></i>
            <span>Reports</span>
        </a>

        <span class="nav-section-label mt-2">System</span>

        <a href="#" class="nav-link d-flex align-items-center gap-3 {{ request()->routeIs('admin.settings*') ? 'active' : '' }}">
            <i class="bi bi-gear-fill nav-icon"></i>
            <span>Settings</span>
        </a>
    </nav>

    {{-- User Profile & Logout --}}
    <div class="mt-auto pt-3 sidebar-footer">
        <div class="sidebar-user d-flex align-items-center gap-2 mb-3">
            <div class="sidebar-avatar">
                {{ strtoupper(substr(Auth::user()->name ?? 'A', 0, 1)) }}
            </div>
            <div class="flex-grow-1 overflow-hidden">
                <div class="sidebar-user-name text-truncate">{{ Auth::user()->name ?? 'Admin' }}</div>
                <div class="sidebar-user-role">Administrator</div>
            </div>
        </div>

        <form method="POST" action="{{ route('admin.logout') }}">
            @csrf
            <button type="submit" class="btn-logout w-100 d-flex align-items-center justify-content-center gap-2">
                <i class="bi bi-box-arrow-left"></i>
                <span>Sign out</span>
            </button>
        </form>
    </div>

</aside>