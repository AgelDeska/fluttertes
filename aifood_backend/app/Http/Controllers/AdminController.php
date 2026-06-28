<?php

namespace App\Http\Controllers;

use App\Models\FoodData;
use App\Models\User;
use App\Models\ConsumptionHistory;
use Illuminate\Http\Request;

class AdminController extends Controller
{
    public function dashboard(Request $request)
    {
        $totalUsers = User::count();
        $totalFoods = FoodData::count();
        $totalHistories = ConsumptionHistory::count();
        $latestUsers = User::orderBy('created_at', 'desc')->take(5)->get();

        return view('admin.dashboard', compact(
            'totalUsers',
            'totalFoods',
            'totalHistories',
            'latestUsers'
        ));
    }
}
