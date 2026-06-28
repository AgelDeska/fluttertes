<?php

namespace App\Http\Controllers\Api;

use App\Http\Controllers\Controller;
use App\Models\FoodData;
use Illuminate\Http\Request;

class FoodController extends Controller
{
    public function index()
    {
        $foods = FoodData::all();

        return response()->json([
            'success' => true,
            'message' => 'Food list retrieved',
            'data' => $foods,
        ]);
    }

    public function search(Request $request)
    {
        $query = $request->query('q', '');

        $foods = FoodData::where('nama_makanan', 'like', "%{$query}%")
            ->orWhere('label_ml', 'like', "%{$query}%")
            ->get();

        if ($foods->isEmpty()) {
            $normalized = preg_replace('/\s+/', '', strtolower($query));
            $foods = FoodData::whereRaw('LOWER(REPLACE(nama_makanan, " ", "")) like ?', ["%{$normalized}%"])
                ->orWhereRaw('LOWER(REPLACE(label_ml, " ", "")) like ?', ["%{$normalized}%"])
                ->get();
        }

        return response()->json([
            'success' => true,
            'message' => 'Food search results',
            'data' => $foods,
        ]);
    }

    public function show(int $id)
    {
        $food = FoodData::find($id);

        if (! $food) {
            return response()->json([
                'success' => false,
                'message' => 'Food item not found',
                'data' => null,
            ], 404);
        }

        return response()->json([
            'success' => true,
            'message' => 'Food item retrieved',
            'data' => $food,
        ]);
    }
}
