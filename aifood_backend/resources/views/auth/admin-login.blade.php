<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>AIFood Admin Login</title>
    <link rel="preconnect" href="https://fonts.googleapis.com">
    <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
    <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@400;500;600;700&display=swap" rel="stylesheet">
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css">
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.5/font/bootstrap-icons.css">
    <style>
        body {
            min-height: 100vh;
            font-family: 'Poppins', sans-serif;
            background: radial-gradient(circle at top, rgba(37, 99, 235, 0.16), transparent 32%),
                        linear-gradient(180deg, #f8fafc 0%, #e2e8f0 100%);
            display: flex;
            align-items: center;
            justify-content: center;
            padding: 2rem;
        }

        .login-card {
            border: 0;
            border-radius: 28px;
            box-shadow: 0 30px 80px rgba(15, 23, 42, 0.14);
            max-width: 480px;
            width: 100%;
            overflow: hidden;
        }

        .login-card .card-body {
            padding: 3rem;
        }

        .login-header {
            font-size: 2rem;
            font-weight: 700;
            letter-spacing: -0.03em;
        }

        .form-icon {
            width: 45px;
            height: 45px;
            display: inline-flex;
            align-items: center;
            justify-content: center;
            border-radius: 14px;
            background: rgba(37, 99, 235, 0.12);
            color: #2563eb;
        }

        .show-password {
            cursor: pointer;
        }

        .btn-login {
            background: #2563eb;
            border: 0;
            border-radius: 16px;
            box-shadow: 0 18px 34px rgba(37, 99, 235, 0.18);
            transition: transform 0.3s ease, box-shadow 0.3s ease;
        }

        .btn-login:hover {
            transform: translateY(-2px);
            box-shadow: 0 22px 42px rgba(37, 99, 235, 0.22);
        }

        .input-group .form-control:focus {
            border-color: #2563eb;
            box-shadow: 0 0 0 0.15rem rgba(59, 130, 246, 0.18);
        }

        .disabled-link {
            color: #94a3b8;
            pointer-events: none;
        }
    </style>
</head>
<body>
    <div class="card login-card">
        <div class="card-body">
            <div class="text-center mb-4">
                <div class="form-icon mb-3 mx-auto">
                    <i class="bi bi-basket3-fill fs-4"></i>
                </div>
                <h1 class="login-header">AIFood Admin</h1>
                <p class="text-muted">Sign in to continue</p>
            </div>

            @if ($errors->any())
                <div class="alert alert-danger">
                    <i class="bi bi-exclamation-triangle-fill me-2"></i>
                    Email atau Password salah
                </div>
            @endif

            <form method="POST" action="{{ route('admin.login.submit') }}" novalidate>
                @csrf

                <div class="mb-3">
                    <label class="form-label" for="email">Email</label>
                    <div class="input-group has-validation">
                        <span class="input-group-text bg-white"><i class="bi bi-envelope-fill"></i></span>
                        <input id="email" name="email" type="email" value="{{ old('email') }}" class="form-control @error('email') is-invalid @enderror" placeholder="" required autofocus>
                        @error('email')
                            <div class="invalid-feedback">{{ $message }}</div>
                        @enderror
                    </div>
                </div>

                <div class="mb-3">
                    <label class="form-label" for="password">Password</label>
                    <div class="input-group has-validation">
                        <span class="input-group-text bg-white"><i class="bi bi-lock-fill"></i></span>
                        <input id="password" name="password" type="password" class="form-control @error('password') is-invalid @enderror" placeholder="" required>
                        <span class="input-group-text bg-white show-password" onclick="togglePassword()"><i class="bi bi-eye"></i></span>
                        @error('password')
                            <div class="invalid-feedback d-block">{{ $message }}</div>
                        @enderror
                    </div>
                </div>

                <div class="d-flex justify-content-between align-items-center mb-4">
                    <div class="form-check">
                        <input class="form-check-input" type="checkbox" name="remember" id="remember" {{ old('remember') ? 'checked' : '' }}>
                        <label class="form-check-label" for="remember">Remember Me</label>
                    </div>
                    <div>
                        <a href="#" class="text-muted disabled-link">Forgot password?</a>
                    </div>
                </div>

                <button type="submit" class="btn btn-primary btn-login w-100 py-3" id="loginButton">
                    <span id="loginText">Login</span>
                    <span id="loginSpinner" class="spinner-border spinner-border-sm d-none" role="status" aria-hidden="true"></span>
                </button>
            </form>
        </div>
    </div>

    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
    <script>
        function togglePassword() {
            const password = document.getElementById('password');
            const icon = document.querySelector('.show-password i');
            if (password.type === 'password') {
                password.type = 'text';
                icon.classList.remove('bi-eye');
                icon.classList.add('bi-eye-slash');
            } else {
                password.type = 'password';
                icon.classList.remove('bi-eye-slash');
                icon.classList.add('bi-eye');
            }
        }

        const form = document.querySelector('form');
        const loginButton = document.getElementById('loginButton');
        const loginText = document.getElementById('loginText');
        const loginSpinner = document.getElementById('loginSpinner');

        form.addEventListener('submit', function () {
            loginButton.disabled = true;
            loginText.textContent = 'Loading...';
            loginSpinner.classList.remove('d-none');
        });
    </script>
</body>
</html>
