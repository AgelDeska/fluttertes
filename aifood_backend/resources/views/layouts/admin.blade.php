<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>@yield('title', 'AIFood Admin')</title>

    <link rel="preconnect" href="https://fonts.googleapis.com">
    <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@400;500;600&display=swap" rel="stylesheet">
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/bootstrap-icons/1.11.3/font/bootstrap-icons.min.css">

    <style>
        /* ─── Reset & Base ─────────────────────────────────────────── */
        *, *::before, *::after { box-sizing: border-box; margin: 0; padding: 0; }

        :root {
            --font:            'Inter', system-ui, sans-serif;

            /* Sidebar */
            --sb-bg:           #0f172a;
            --sb-width:        220px;
            --sb-link:         rgba(255,255,255,0.5);
            --sb-link-hover:   rgba(255,255,255,0.85);
            --sb-link-active-bg: rgba(59,130,246,0.18);
            --sb-link-active:  #93c5fd;
            --sb-section:      rgba(255,255,255,0.25);
            --sb-border:       rgba(255,255,255,0.07);

            /* Page */
            --page-bg:         #f1f5f9;
            --card-bg:         #ffffff;
            --card-radius:     14px;
            --card-border:     1px solid #e2e8f0;
            --card-shadow:     0 1px 3px rgba(0,0,0,0.06), 0 1px 2px rgba(0,0,0,0.04);

            /* Topbar */
            --topbar-bg:       #ffffff;
            --topbar-border:   #e2e8f0;
            --topbar-height:   60px;

            /* Text */
            --text-primary:    #0f172a;
            --text-secondary:  #64748b;
            --text-tertiary:   #94a3b8;

            /* Accent */
            --blue:            #2563eb;
            --blue-light:      #eff6ff;
            --blue-text:       #1d4ed8;
        }

        html, body {
            height: 100%;
            font-family: var(--font);
            font-size: 14px;
            background: var(--page-bg);
            color: var(--text-primary);
            -webkit-font-smoothing: antialiased;
        }

        /* ─── Layout shell ──────────────────────────────────────────── */
        .admin-shell {
            display: flex;
            min-height: 100vh;
        }

        /* ─── Sidebar ───────────────────────────────────────────────── */
        .sidebar {
            width: var(--sb-width);
            min-width: var(--sb-width);
            background: var(--sb-bg);
            min-height: 100vh;
            position: fixed;
            left: 0;
            top: 0;
            padding: 20px 12px 20px;
            display: flex;
            flex-direction: column;
            z-index: 100;
        }

        /* Brand */
        .sidebar-brand {
            padding: 0 6px 18px;
            border-bottom: 1px solid var(--sb-border);
            margin-bottom: 6px;
        }

        .brand-logo {
            width: 32px;
            height: 32px;
            border-radius: 9px;
            background: var(--blue);
            display: flex;
            align-items: center;
            justify-content: center;
            color: #fff;
            font-size: 16px;
            flex-shrink: 0;
        }

        .brand-name {
            color: #fff;
            font-size: 15px;
            font-weight: 600;
            letter-spacing: -0.01em;
        }

        /* Section labels */
        .nav-section-label {
            display: block;
            font-size: 10px;
            font-weight: 600;
            text-transform: uppercase;
            letter-spacing: 0.08em;
            color: var(--sb-section);
            padding: 8px 10px 4px;
        }

        /* Nav links */
        .sidebar .nav-link {
            color: var(--sb-link);
            font-size: 13px;
            font-weight: 400;
            padding: 8px 10px;
            border-radius: 9px;
            transition: all 0.15s ease;
            text-decoration: none;
            line-height: 1;
        }

        .sidebar .nav-link .nav-icon {
            font-size: 15px;
            flex-shrink: 0;
            width: 18px;
            text-align: center;
        }

        .sidebar .nav-link:hover {
            color: var(--sb-link-hover);
            background: rgba(255,255,255,0.06);
        }

        .sidebar .nav-link.active {
            color: var(--sb-link-active);
            background: var(--sb-link-active-bg);
            font-weight: 500;
        }

        /* Footer */
        .sidebar-footer {
            border-top: 1px solid var(--sb-border);
            padding-top: 14px;
        }

        .sidebar-user {
            padding: 6px 8px;
            border-radius: 10px;
        }

        .sidebar-avatar {
            width: 30px;
            height: 30px;
            border-radius: 8px;
            background: var(--blue);
            color: #fff;
            font-size: 12px;
            font-weight: 600;
            display: flex;
            align-items: center;
            justify-content: center;
            flex-shrink: 0;
        }

        .sidebar-user-name {
            font-size: 12.5px;
            font-weight: 500;
            color: rgba(255,255,255,0.85);
        }

        .sidebar-user-role {
            font-size: 11px;
            color: rgba(255,255,255,0.35);
            margin-top: 1px;
        }

        .btn-logout {
            background: transparent;
            border: 1px solid rgba(255,255,255,0.1);
            border-radius: 9px;
            color: rgba(255,255,255,0.45);
            font-size: 12.5px;
            font-weight: 400;
            padding: 8px 12px;
            cursor: pointer;
            transition: all 0.15s;
            font-family: var(--font);
        }

        .btn-logout:hover {
            background: rgba(239,68,68,0.12);
            border-color: rgba(239,68,68,0.3);
            color: #fca5a5;
        }

        /* ─── Main area ─────────────────────────────────────────────── */
        .content-wrapper {
            margin-left: var(--sb-width);
            flex: 1;
            display: flex;
            flex-direction: column;
            min-height: 100vh;
        }

        /* ─── Topbar ────────────────────────────────────────────────── */
        .topbar {
            height: var(--topbar-height);
            background: var(--topbar-bg);
            border-bottom: 1px solid var(--topbar-border);
            padding: 0 24px;
            position: sticky;
            top: 0;
            z-index: 50;
        }

        .topbar-page-title {
            font-size: 15px;
            font-weight: 600;
            color: var(--text-primary);
        }

        .topbar-search {
            background: #f8fafc;
            border: 1px solid #e2e8f0;
            border-radius: 9px;
            padding: 6px 12px;
        }

        .topbar-search-icon {
            color: var(--text-tertiary);
            font-size: 13px;
        }

        .topbar-search-input {
            border: none;
            background: transparent;
            font-size: 13px;
            font-family: var(--font);
            color: var(--text-primary);
            outline: none;
            width: 160px;
        }

        .topbar-search-input::placeholder { color: var(--text-tertiary); }

        .topbar-icon-btn {
            width: 34px;
            height: 34px;
            border-radius: 9px;
            background: #f8fafc;
            border: 1px solid #e2e8f0;
            display: flex;
            align-items: center;
            justify-content: center;
            color: var(--text-secondary);
            font-size: 16px;
            cursor: pointer;
            transition: all 0.15s;
        }

        .topbar-icon-btn:hover {
            background: #f1f5f9;
            border-color: #cbd5e1;
        }

        .notif-dot {
            position: absolute;
            top: 6px;
            right: 6px;
            width: 7px;
            height: 7px;
            border-radius: 50%;
            background: #ef4444;
            border: 1.5px solid #fff;
        }

        .topbar-divider {
            width: 1px;
            height: 22px;
            background: #e2e8f0;
            margin: 0 4px;
        }

        .topbar-avatar {
            width: 32px;
            height: 32px;
            border-radius: 9px;
            background: var(--blue);
            color: #fff;
            font-size: 13px;
            font-weight: 600;
            display: flex;
            align-items: center;
            justify-content: center;
            flex-shrink: 0;
        }

        .topbar-user-name {
            font-size: 13px;
            font-weight: 500;
            color: var(--text-primary);
            line-height: 1.2;
        }

        .topbar-user-role {
            font-size: 11px;
            color: var(--text-tertiary);
        }

        /* ─── Page content ──────────────────────────────────────────── */
        .page-content {
            flex: 1;
            padding: 24px 24px 0;
        }

        /* ─── Footer ────────────────────────────────────────────────── */
        .admin-footer {
            padding: 14px 24px;
            font-size: 12px;
            color: var(--text-tertiary);
            border-top: 1px solid #e2e8f0;
            margin-top: 24px;
        }

        /* ─── Reusable card ─────────────────────────────────────────── */
        .card-soft {
            background: var(--card-bg);
            border: var(--card-border);
            border-radius: var(--card-radius);
            box-shadow: var(--card-shadow);
        }

        /* ─── Stat cards ────────────────────────────────────────────── */
        .stat-card {
            background: var(--card-bg);
            border: var(--card-border);
            border-radius: var(--card-radius);
            box-shadow: var(--card-shadow);
            padding: 18px;
        }

        .stat-icon-wrap {
            width: 36px;
            height: 36px;
            border-radius: 10px;
            display: flex;
            align-items: center;
            justify-content: center;
            font-size: 17px;
        }

        .stat-icon-wrap.blue   { background: #eff6ff; color: #2563eb; }
        .stat-icon-wrap.green  { background: #f0fdf4; color: #16a34a; }
        .stat-icon-wrap.amber  { background: #fffbeb; color: #d97706; }
        .stat-icon-wrap.red    { background: #fef2f2; color: #dc2626; }
        .stat-icon-wrap.purple { background: #f5f3ff; color: #7c3aed; }

        .stat-value {
            font-size: 26px;
            font-weight: 600;
            color: var(--text-primary);
            letter-spacing: -0.02em;
            line-height: 1;
            margin: 10px 0 4px;
        }

        .stat-label {
            font-size: 12px;
            color: var(--text-secondary);
        }

        .stat-badge {
            font-size: 11px;
            font-weight: 500;
            padding: 2px 7px;
            border-radius: 20px;
        }

        .stat-badge.up   { background: #f0fdf4; color: #15803d; }
        .stat-badge.down { background: #fef2f2; color: #dc2626; }

        /* ─── Tables ────────────────────────────────────────────────── */
        .admin-table {
            width: 100%;
            border-collapse: collapse;
        }

        .admin-table th {
            font-size: 11px;
            font-weight: 600;
            text-transform: uppercase;
            letter-spacing: 0.05em;
            color: var(--text-tertiary);
            padding: 10px 14px;
            border-bottom: 1px solid #f1f5f9;
            text-align: left;
            background: #fafafa;
        }

        .admin-table td {
            font-size: 13px;
            color: var(--text-primary);
            padding: 12px 14px;
            border-bottom: 1px solid #f8fafc;
            vertical-align: middle;
        }

        .admin-table tr:last-child td { border-bottom: none; }
        .admin-table tbody tr:hover td { background: #fafcff; }

        /* Row avatars */
        .row-avatar {
            width: 32px;
            height: 32px;
            border-radius: 9px;
            display: inline-flex;
            align-items: center;
            justify-content: center;
            font-size: 12px;
            font-weight: 600;
            color: #fff;
            flex-shrink: 0;
        }

        /* Status pills */
        .status-pill {
            font-size: 11px;
            font-weight: 500;
            padding: 3px 9px;
            border-radius: 20px;
            display: inline-block;
        }

        .status-pill.active   { background: #f0fdf4; color: #15803d; }
        .status-pill.inactive { background: #fef2f2; color: #dc2626; }
        .status-pill.pending  { background: #fffbeb; color: #b45309; }

        /* Role badges */
        .role-badge {
            font-size: 11px;
            font-weight: 500;
            padding: 3px 9px;
            border-radius: 20px;
            display: inline-block;
        }

        .role-badge.admin { background: #eff6ff; color: #1d4ed8; }
        .role-badge.user  { background: #f1f5f9; color: #475569; }

        /* Action buttons */
        .action-btn {
            width: 30px;
            height: 30px;
            border-radius: 8px;
            display: inline-flex;
            align-items: center;
            justify-content: center;
            font-size: 14px;
            border: 1px solid #e2e8f0;
            background: #fff;
            cursor: pointer;
            transition: all 0.15s;
            color: var(--text-secondary);
            text-decoration: none;
        }

        .action-btn:hover { background: #f8fafc; border-color: #cbd5e1; }
        .action-btn.edit:hover  { background: #eff6ff; border-color: #bfdbfe; color: #2563eb; }
        .action-btn.view:hover  { background: #f0fdf4; border-color: #bbf7d0; color: #16a34a; }
        .action-btn.del:hover   { background: #fef2f2; border-color: #fecaca; color: #dc2626; }

        /* ─── Quick action buttons ──────────────────────────────────── */
        .quick-btn {
            display: flex;
            align-items: center;
            gap: 8px;
            padding: 10px 14px;
            border-radius: 10px;
            border: 1px solid #e2e8f0;
            background: #fff;
            font-size: 13px;
            font-weight: 500;
            color: var(--text-primary);
            font-family: var(--font);
            cursor: pointer;
            transition: all 0.15s;
            text-decoration: none;
            width: 100%;
        }

        .quick-btn:hover {
            background: #f8fafc;
            border-color: #cbd5e1;
            color: var(--text-primary);
        }

        .quick-btn .q-icon {
            width: 28px;
            height: 28px;
            border-radius: 8px;
            display: flex;
            align-items: center;
            justify-content: center;
            font-size: 14px;
            flex-shrink: 0;
        }

        /* ─── Insight mini cards ────────────────────────────────────── */
        .insight-card {
            background: #f8fafc;
            border: 1px solid #e2e8f0;
            border-radius: 10px;
            padding: 12px 14px;
        }

        .insight-label {
            font-size: 12px;
            color: var(--text-secondary);
            margin-bottom: 4px;
        }

        .insight-val {
            font-size: 18px;
            font-weight: 600;
            color: var(--text-primary);
        }

        .insight-val.positive { color: #16a34a; }
        .insight-val.negative { color: #dc2626; }

        /* ─── Misc helpers ──────────────────────────────────────────── */
        .section-heading {
            font-size: 14px;
            font-weight: 600;
            color: var(--text-primary);
        }

        .section-sub {
            font-size: 12px;
            color: var(--text-tertiary);
            margin-top: 1px;
        }

        .text-muted-sm {
            font-size: 12px;
            color: var(--text-tertiary);
        }

        /* ─── Responsive ────────────────────────────────────────────── */
        @media (max-width: 1024px) {
            .sidebar {
                transform: translateX(-100%);
                transition: transform 0.25s ease;
            }

            .sidebar.open {
                transform: translateX(0);
            }

            .content-wrapper {
                margin-left: 0;
            }
        }
    </style>

    @stack('styles')
</head>
<body>

<div class="admin-shell">
    @include('partials.sidebar')

    <div class="content-wrapper">
        @include('partials.navbar')

        <main class="page-content">
            @yield('content')
        </main>

        @include('partials.footer')
    </div>
</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
<script src="https://cdn.jsdelivr.net/npm/chart.js@4.4.0/dist/chart.umd.min.js"></script>
@stack('scripts')

</body>
</html>