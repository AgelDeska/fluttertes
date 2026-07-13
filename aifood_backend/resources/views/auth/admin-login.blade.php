<!DOCTYPE html>
<html lang="id">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Masuk Admin - AIFood Panel</title>
    <link rel="preconnect" href="https://fonts.googleapis.com">
    <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@400;500;600;700&display=swap" rel="stylesheet">
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css">
    <style>
        :root {
            --font: 'Inter', system-ui, sans-serif;
            --primary: #2563eb;
            --primary-hover: #1d4ed8;
            --text-dark: #0f172a;
            --text-secondary: #64748b;
            --border-color: #e2e8f0;
        }

        body {
            min-height: 100vh;
            font-family: var(--font);
            background-color: #f8fafc;
            background-image: 
                radial-gradient(circle at 85% 15%, rgba(37, 99, 235, 0.08) 0%, transparent 45%),
                radial-gradient(circle at 15% 85%, rgba(15, 23, 42, 0.05) 0%, transparent 40%);
            display: flex;
            align-items: center;
            justify-content: center;
            padding: 1.5rem;
        }

        .login-card {
            background: #ffffff;
            border: 1px solid var(--border-color);
            border-radius: 16px;
            width: 100%;
            max-width: 440px;
            padding: 2.75rem 2.5rem;
            box-shadow: 0 20px 25px -5px rgba(15, 23, 42, 0.04), 0 8px 10px -6px rgba(15, 23, 42, 0.04);
        }

        .brand-logo {
            width: 52px;
            height: 52px;
            background: linear-gradient(135deg, #2563eb, #1d4ed8);
            border-radius: 12px;
            display: flex;
            align-items: center;
            justify-content: center;
            font-size: 1.6rem;
            margin-bottom: 1.25rem;
            box-shadow: 0 8px 20px rgba(37, 99, 235, 0.25);
        }

        .brand-title {
            color: var(--text-dark);
            font-size: 1.5rem;
            font-weight: 700;
            letter-spacing: -0.025em;
            margin-bottom: 0.4rem;
        }

        .brand-subtitle {
            color: var(--text-secondary);
            font-size: 0.88rem;
            font-weight: 400;
        }

        .form-label {
            color: var(--text-dark);
            font-size: 0.78rem;
            font-weight: 700;
            margin-bottom: 0.5rem;
            text-transform: uppercase;
            letter-spacing: 0.05em;
        }

        .input-group-custom {
            position: relative;
            display: flex;
            align-items: center;
        }

        /* Menggunakan Gambar SVG Lokal agar Ikon Pasti Muncul Tanpa Internet */
        .icon-email {
            position: absolute;
            left: 1rem;
            width: 18px;
            height: 18px;
            background-image: url("data:image/svg+xml,%3Csvg xmlns='http://www.w3.org/2000/svg' fill='none' viewBox='0 0 24 24' stroke='%2394a3b8'%3E%3Cpath stroke-linecap='round' stroke-linejoin='round' stroke-width='2' d='M3 8l7.89 5.26a2 2 0 002.22 0L21 8M5 19h14a2 2 0 002-2V7a2 2 0 00-2-2H5a2 2 0 00-2 2v10a2 2 0 002 2z'/%3E%3C/svg%3E");
            background-repeat: no-repeat;
            pointer-events: none;
        }

        .icon-lock {
            position: absolute;
            left: 1rem;
            width: 18px;
            height: 18px;
            background-image: url("data:image/svg+xml,%3Csvg xmlns='http://www.w3.org/2000/svg' fill='none' viewBox='0 0 24 24' stroke='%2394a3b8'%3E%3Cpath stroke-linecap='round' stroke-linejoin='round' stroke-width='2' d='M12 15v2m-6 4h12a2 2 0 002-2v-6a2 2 0 00-2-2H6a2 2 0 00-2 2v6a2 2 0 002 2zm10-10V7a4 4 0 00-8 0v4h8z'/%3E%3C/svg%3E");
            background-repeat: no-repeat;
            pointer-events: none;
        }

        .form-control-custom {
            width: 100%;
            padding: 0.78rem 1rem 0.78rem 2.75rem;
            font-size: 0.92rem;
            color: var(--text-dark);
            background-color: #ffffff;
            border: 1px solid #cbd5e1;
            border-radius: 8px;
            transition: all 0.15s ease-in-out;
        }

        .form-control-custom:focus {
            outline: none;
            border-color: var(--primary);
            box-shadow: 0 0 0 4px rgba(37, 99, 235, 0.1);
        }

        .form-check {
            display: flex;
            align-items: center;
            gap: 0.5rem;
        }

        .form-check-input {
            width: 16px;
            height: 16px;
            margin: 0;
            cursor: pointer;
        }

        .form-check-label {
            color: var(--text-secondary);
            font-size: 0.85rem;
            user-select: none;
            cursor: pointer;
        }

        .btn-login {
            background-color: var(--primary);
            color: #ffffff;
            font-size: 0.92rem;
            font-weight: 600;
            padding: 0.85rem;
            border: none;
            border-radius: 8px;
            transition: all 0.2s ease;
            box-shadow: 0 4px 12px rgba(37, 99, 235, 0.15);
        }

        .btn-login:hover {
            background-color: var(--primary-hover);
        }

        .footer-note {
            text-align: center;
            margin-top: 2.5rem;
            color: #94a3b8;
            font-size: 0.75rem;
        }
    </style>
</head>
<body>

    <div class="login-card">
        <div class="brand-header text-center d-flex flex-column align-items-center">
            <!-- Mengganti ikon font eksternal dengan emoji robot universal -->
            <div class="brand-logo">🤖</div>
            <h1 class="brand-title">AIFood Admin</h1>
            <p class="brand-subtitle">Silakan masuk untuk mengakses panel kendali infrastruktur</p>
        </div>

        @if ($errors->any())
            <div class="alert alert-danger p-3 mb-4 border-0" style="font-size: 0.85rem; background-color: #fef2f2; color: #dc2626; border-radius: 8px;">
                <ul class="mb-0 ps-3">
                    @foreach ($errors->all() as $error)
                        <li class="fw-medium">{{ $error }}</li>
                    @endforeach
                </ul>
            </div>
        @endif

        <form method="POST" action="{{ route('admin.login.submit') }}">
            @csrf

            <!-- Input Email -->
            <div class="mb-3">
                <label for="email" class="form-label">Alamat Email</label>
                <div class="input-group-custom">
                    <div class="icon-email"></div>
                    <input type="email" name="email" id="email" class="form-control-custom" placeholder="nama@aifood.id" value="{{ old('email') }}" required autofocus>
                </div>
            </div>

            <!-- Input Password -->
            <div class="mb-4">
                <label for="password" class="form-label">Kata Sandi</label>
                <div class="input-group-custom">
                    <div class="icon-lock"></div>
                    <input type="password" name="password" id="password" class="form-control-custom" placeholder="••••••••" required>
                </div>
            </div>

            <!-- Remember Me -->
            <div class="d-flex align-items-center justify-content-between mb-4">
                <div class="form-check m-0 p-0">
                    <input class="form-check-input" type="checkbox" name="remember" id="remember" {{ old('remember') ? 'checked' : '' }}>
                    <label class="form-check-label" for="remember">Ingat sesi login saya</label>
                </div>
            </div>

            <button type="submit" class="btn-login w-100 d-flex align-items-center justify-content-center gap-2" id="loginButton">
                <span id="loginText">Masuk Ke Dashboard</span>
                <span id="loginSpinner" class="spinner-border spinner-border-sm d-none" role="status" aria-hidden="true"></span>
            </button>
        </form>

        <div class="footer-note">
            &copy; 2026 AIFood Engine Panel. All Rights Reserved.
        </div>
    </div>

    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
    <script>
        const loginForm = document.querySelector('form');
        const loginButton = document.getElementById('loginButton');
        const loginText = document.getElementById('loginText');
        const loginSpinner = document.getElementById('loginSpinner');

        loginForm.addEventListener('submit', function () {
            loginButton.disabled = true;
            loginText.textContent = 'Autentikasi Sistem...';
            loginSpinner.classList.remove('d-none');
        });
    </script>
</body>
</html>