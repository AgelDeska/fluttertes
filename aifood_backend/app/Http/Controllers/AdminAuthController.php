<?php

namespace App\Http\Controllers;

use Illuminate\Http\Request;
use Illuminate\Support\Facades\Auth;
use Illuminate\Support\Facades\RateLimiter;
use Illuminate\Support\Str;

class AdminAuthController extends Controller
{
    public function showLogin()
    {
        if (Auth::check() && $this->userIsAdmin(Auth::user())) {
            return redirect()->route('admin.dashboard');
        }

        return view('auth.admin-login');
    }

    public function login(Request $request)
    {
        $credentials = $request->validate([
            'email' => 'required|email',
            'password' => 'required|string|min:6',
        ]);

        $throttleKey = Str::lower($request->input('email')).'|'.$request->ip();

        if (RateLimiter::tooManyAttempts($throttleKey, 5)) {
            $seconds = RateLimiter::availableIn($throttleKey);

            return back()->withErrors([
                'email' => "Terlalu banyak percobaan login. Silakan coba lagi setelah {$seconds} detik.",
            ])->withInput();
        }

        $remember = $request->boolean('remember');

        if (! Auth::attempt($credentials, $remember) || ! $this->userIsAdmin(Auth::user())) {
            RateLimiter::hit($throttleKey, 60);
            Auth::logout();

            return back()->withErrors([
                'email' => 'Email atau Password salah',
            ])->withInput($request->only('email', 'remember'));
        }

        RateLimiter::clear($throttleKey);
        $request->session()->regenerate();

        return redirect()->route('admin.dashboard');
    }

    public function logout(Request $request)
    {
        Auth::logout();
        $request->session()->invalidate();
        $request->session()->regenerateToken();

        return redirect()->route('admin.login');
    }

    private function userIsAdmin($user): bool
    {
        return $user && $user->roles()->latest()->first()?->role === 'admin';
    }
}
