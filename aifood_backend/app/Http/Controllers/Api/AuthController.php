<?php

namespace App\Http\Controllers\Api;

use App\Http\Controllers\Controller;
use App\Models\User;
use App\Models\UserRole;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\Hash;
use Illuminate\Support\Facades\Validator;

class AuthController extends Controller
{
    public function register(Request $request)
    {
        $validator = Validator::make($request->all(), [
            'name' => 'required|string|max:255',
            'email' => 'required|string|email|max:255|unique:users',
            'password' => 'required|string|min:8',
            'usia' => 'required|integer|min:1|max:120',
            'jenis_kelamin' => 'required|in:L,P',
            'berat_badan' => 'required|numeric|min:1',
            'tinggi_badan' => 'required|numeric|min:1',
            'tingkat_aktivitas' => 'required|in:sedentary,light,moderate,active',
        ]);

        if ($validator->fails()) {
            return response()->json([
                'success' => false,
                'message' => 'Validation failed',
                'data' => $validator->errors(),
            ], 422);
        }

        $data = $validator->validated();
        $bmr = $this->calculateBmr($data['jenis_kelamin'], $data['berat_badan'], $data['tinggi_badan'], $data['usia']);
        $tdee = $this->calculateTdee($bmr, $data['tingkat_aktivitas']);

        $user = User::create([
            'name' => $data['name'],
            'email' => $data['email'],
            'password' => Hash::make($data['password']),
            'usia' => $data['usia'],
            'jenis_kelamin' => $data['jenis_kelamin'],
            'berat_badan' => $data['berat_badan'],
            'tinggi_badan' => $data['tinggi_badan'],
            'tingkat_aktivitas' => $data['tingkat_aktivitas'],
            'bmr' => $bmr,
            'tdee' => $tdee,
            'status' => 'aktif',
        ]);

        UserRole::create([
            'user_id' => $user->id,
            'role' => 'user',
        ]);

        $token = $user->createToken('aifood_token')->plainTextToken;

        return response()->json([
            'success' => true,
            'message' => 'Registration successful',
            'data' => [
                'user' => $user,
                'token' => $token,
            ],
        ]);
    }

    public function login(Request $request)
    {
        $validator = Validator::make($request->all(), [
            'email' => 'required|email',
            'password' => 'required|string',
        ]);

        if ($validator->fails()) {
            return response()->json([
                'success' => false,
                'message' => 'Validation failed',
                'data' => $validator->errors(),
            ], 422);
        }

        $user = User::where('email', $request->email)->first();

        if (! $user || ! Hash::check($request->password, $user->password)) {
            return response()->json([
                'success' => false,
                'message' => 'Invalid email or password',
                'data' => null,
            ], 401);
        }

        $token = $user->createToken('aifood_token')->plainTextToken;
        $role = $user->roles()->latest()->first()?->role ?? 'user';

        return response()->json([
            'success' => true,
            'message' => 'Login successful',
            'data' => [
                'user' => $user,
                'token' => $token,
                'role' => $role,
            ],
        ]);
    }

    public function logout(Request $request)
    {
        $request->user()?->currentAccessToken()?->delete();

        return response()->json([
            'success' => true,
            'message' => 'Logout successful',
            'data' => null,
        ]);
    }

    private function calculateBmr(string $gender, float $weight, float $height, int $age): float
    {
        if ($gender === 'L') {
            return 66.47 + (13.75 * $weight) + (5.0 * $height) - (6.75 * $age);
        }

        return 655.1 + (9.56 * $weight) + (1.85 * $height) - (4.68 * $age);
    }

    private function calculateTdee(float $bmr, string $activityLevel): float
    {
        return match ($activityLevel) {
            'light' => $bmr * 1.375,
            'moderate' => $bmr * 1.55,
            'active' => $bmr * 1.725,
            default => $bmr * 1.2,
        };
    }
}
