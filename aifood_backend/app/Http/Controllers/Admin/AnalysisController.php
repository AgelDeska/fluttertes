<?php

namespace App\Http\Controllers\Admin;

use App\Http\Controllers\Controller;
use App\Models\ActivityLog;
use App\Models\ConsumptionHistory;
use App\Models\FoodData;
use App\Models\User;
use Illuminate\Http\Request;
use Illuminate\Support\Arr;

class AnalysisController extends Controller
{
    public function predictions(Request $request)
    {
        $query = ConsumptionHistory::query()->with(['user', 'food']);

        if ($request->filled('search')) {
            $search = $request->input('search');
            $query->whereHas('food', function ($q) use ($search) {
                $q->where('nama_makanan', 'like', "%{$search}%");
            })->orWhereHas('user', function ($q) use ($search) {
                $q->where('name', 'like', "%{$search}%");
            });
        }

        if ($request->filled('month')) {
            $query->whereMonth('waktu_konsumsi', $request->input('month'));
        }

        if ($request->filled('year')) {
            $query->whereYear('waktu_konsumsi', $request->input('year'));
        }

        $histories = $query->latest('waktu_konsumsi')->paginate(12)->appends($request->query());

        $summary = [
            'total_predictions' => ConsumptionHistory::count(),
            'total_calories' => ConsumptionHistory::sum('kalori'),
            'avg_confidence' => ConsumptionHistory::whereNotNull('confidence_score')->avg('confidence_score'),
            'top_foods' => ConsumptionHistory::with('food')->get()->groupBy('food_id')->map(function ($items) {
                return [
                    'food' => $items->first()->food->nama_makanan ?? 'Tidak diketahui',
                    'count' => $items->count(),
                ];
            })->sortByDesc('count')->take(5),
        ];

        return view('admin.analysis.predictions', compact('histories', 'summary'));
    }

    public function reports(Request $request)
    {
        $year = $request->input('year', now()->year);

        $monthly = collect(range(1, 12))->map(function ($month) use ($year) {
            $total = ConsumptionHistory::whereYear('waktu_konsumsi', $year)
                ->whereMonth('waktu_konsumsi', $month)
                ->sum('kalori');

            $users = User::whereYear('created_at', $year)->whereMonth('created_at', $month)->count();
            $logs = ActivityLog::whereYear('created_at', $year)->whereMonth('created_at', $month)->count();

            return [
                'month' => now()->month($month)->translatedFormat('F'),
                'total' => round($total, 2),
                'users' => $users,
                'logs' => $logs,
            ];
        });

        $years = ConsumptionHistory::selectRaw('YEAR(waktu_konsumsi) as year')
            ->distinct()
            ->orderByDesc('year')
            ->pluck('year');

        $totalUsers = User::count();
        $totalFoods = FoodData::count();
        $activeUsers = User::where('status', 'aktif')->count();
        $recentActivity = ActivityLog::with('user')->latest()->take(8)->get();

        return view('admin.analysis.reports', compact('monthly', 'years', 'year', 'totalUsers', 'totalFoods', 'activeUsers', 'recentActivity'));
    }
}
