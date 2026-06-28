<?php

namespace App\Http\Controllers\Api;

use App\Http\Controllers\Controller;
use App\Models\ConsumptionHistory;
use App\Models\FoodData;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\Validator;

class HistoryController extends Controller
{
    public function index(Request $request)
    {
        $period = $request->query('period');
        $user = $request->user();

        $query = ConsumptionHistory::where('user_id', $user->id);

        if ($period === 'today') {
            $query->whereDate('waktu_konsumsi', now()->toDateString());
        } elseif ($period === 'week') {
            $query->whereBetween('waktu_konsumsi', [now()->subDays(7), now()]);
        } elseif ($period === 'month') {
            $query->whereBetween('waktu_konsumsi', [now()->subDays(30), now()]);
        } elseif ($period === 'year') {
            $query->whereBetween('waktu_konsumsi', [now()->subYear(), now()]);
        } elseif ($period === 'all' || $period === null) {
            // no additional filter, return all history entries for the user
        }

        $histories = $query->with('food')->orderBy('waktu_konsumsi', 'desc')->get();

        return response()->json([
            'success' => true,
            'message' => 'Consumption history retrieved',
            'requested_period' => $period ?? 'all',
            'user_id' => $user->id,
            'data' => $histories,
        ]);
    }

    public function store(Request $request)
    {
        $validator = Validator::make($request->all(), [
            'food_id' => 'required|exists:food_data,id',
            'porsi_gram' => 'required|numeric|min:1',
            'confidence_score' => 'nullable|numeric|min:0|max:100',
        ]);

        if ($validator->fails()) {
            return response()->json([
                'success' => false,
                'message' => 'Validation failed',
                'data' => $validator->errors(),
            ], 422);
        }

        $food = FoodData::find($request->food_id);
        $portion = $request->porsi_gram;

        $history = ConsumptionHistory::create([
            'user_id' => $request->user()->id,
            'food_id' => $food->id,
            'porsi_gram' => $portion,
            'kalori' => ($food->kalori_per_100g * $portion) / 100,
            'protein' => ($food->protein_per_100g * $portion) / 100,
            'lemak' => ($food->lemak_per_100g * $portion) / 100,
            'karbohidrat' => ($food->karbohidrat_per_100g * $portion) / 100,
            'confidence_score' => $request->confidence_score,
            'waktu_konsumsi' => now(),
        ]);

        return response()->json([
            'success' => true,
            'message' => 'Consumption history saved',
            'data' => $history,
        ]);
    }

    public function destroy(Request $request, int $id)
    {
        $history = ConsumptionHistory::find($id);

        if (! $history || $history->user_id !== $request->user()->id) {
            return response()->json([
                'success' => false,
                'message' => 'History entry not found or unauthorized',
                'data' => null,
            ], 404);
        }

        $history->delete();

        return response()->json([
            'success' => true,
            'message' => 'History entry deleted',
            'data' => null,
        ]);
    }
}
