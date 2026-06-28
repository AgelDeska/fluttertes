<?php

namespace App\Http\Controllers\Api;

use App\Http\Controllers\Controller;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\Validator;

class UserController extends Controller
{
    public function profile(Request $request)
    {
        return response()->json([
            'success' => true,
            'message' => 'User profile retrieved',
            'data' => $request->user(),
        ]);
    }

    public function updateProfile(Request $request)
    {
        $validator = Validator::make($request->all(), [
            'name' => 'sometimes|string|max:255',
            'usia' => 'sometimes|integer|min:1|max:120',
            'jenis_kelamin' => 'sometimes|in:L,P',
            'berat_badan' => 'sometimes|numeric|min:1',
            'tinggi_badan' => 'sometimes|numeric|min:1',
            'tingkat_aktivitas' => 'sometimes|in:sedentary,light,moderate,active',
        ]);

        if ($validator->fails()) {
            return response()->json([
                'success' => false,
                'message' => 'Validation failed',
                'data' => $validator->errors(),
            ], 422);
        }

        $user = $request->user();
        $data = $validator->validated();

        $user->fill($data);

        if (isset($data['usia']) || isset($data['jenis_kelamin']) || isset($data['berat_badan']) || isset($data['tinggi_badan']) || isset($data['tingkat_aktivitas'])) {
            $bmr = $this->calculateBmr(
                $user->jenis_kelamin,
                $user->berat_badan,
                $user->tinggi_badan,
                $user->usia
            );
            $user->bmr = $bmr;
            $user->tdee = $this->calculateTdee($bmr, $user->tingkat_aktivitas);
        }

        $user->save();

        return response()->json([
            'success' => true,
            'message' => 'Profile updated successfully',
            'data' => $user,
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
