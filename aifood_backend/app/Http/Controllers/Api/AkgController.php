<?php

namespace App\Http\Controllers\Api;

use App\Http\Controllers\Controller;
use App\Models\AkgStandard;
use Illuminate\Http\Request;

class AkgController extends Controller
{
    public function index(Request $request)
    {
        $user = $request->user();

        $standard = AkgStandard::where('jenis_kelamin', $user->jenis_kelamin)
            ->where('usia_min', '<=', $user->usia)
            ->where('usia_max', '>=', $user->usia)
            ->first();

        if (! $standard) {
            return response()->json([
                'success' => false,
                'message' => 'No AKG standard found for user profile',
                'data' => null,
            ], 404);
        }

        return response()->json([
            'success' => true,
            'message' => 'AKG standard retrieved',
            'data' => $standard,
        ]);
    }
}
