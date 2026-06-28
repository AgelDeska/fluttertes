<?php

namespace App\Http\Controllers\Api;

use App\Http\Controllers\Controller;
use App\Models\ConsumptionHistory;
use Illuminate\Http\Request;

class StatisticsController extends Controller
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
        }

        $histories = $query->get();

        $totalCalories = $histories->sum('kalori');
        $averageCalories = $histories->count() ? $totalCalories / $histories->count() : 0;
        $totalProtein = $histories->sum('protein');
        $totalFat = $histories->sum('lemak');
        $totalCarbs = $histories->sum('karbohidrat');

        $topFoods = $histories->groupBy('food_id')
            ->map(fn($group) => [
                'food_id' => $group->first()->food_id,
                'count' => $group->count(),
                'name' => $group->first()->food->nama_makanan,
            ])
            ->sortByDesc('count')
            ->take(5)
            ->values();

        return response()->json([
            'success' => true,
            'message' => 'Statistics retrieved',
            'data' => [
                'total_calories' => $totalCalories,
                'average_calories' => $averageCalories,
                'total_protein' => $totalProtein,
                'total_fat' => $totalFat,
                'total_carbs' => $totalCarbs,
                'top_foods' => $topFoods,
            ],
        ]);
    }
}
