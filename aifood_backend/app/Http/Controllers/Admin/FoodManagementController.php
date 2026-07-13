<?php

namespace App\Http\Controllers\Admin;

use App\Http\Controllers\Controller;
use App\Models\FoodData;
use Illuminate\Http\Request;

class FoodManagementController extends Controller
{
    public function index(Request $request)
    {
        $query = FoodData::query();

        if ($request->filled('search')) {
            $search = $request->input('search');
            $query->where(function ($q) use ($search) {
                $q->where('nama_makanan', 'like', "%{$search}%")
                    ->orWhere('label_ml', 'like', "%{$search}%")
                    ->orWhere('kode_tkpi', 'like', "%{$search}%");
            });
        }

        $foods = $query->latest()->paginate(10)->appends($request->query());

        return view('admin.foods.index', compact('foods'));
    }

    public function create()
    {
        return view('admin.foods.create');
    }

    public function store(Request $request)
    {
        $validated = $request->validate([
            'kode_tkpi' => 'nullable|string|max:20',
            'nama_makanan' => 'required|string|max:150',
            'kalori_per_100g' => 'required|numeric|min:0',
            'protein_per_100g' => 'nullable|numeric|min:0',
            'lemak_per_100g' => 'nullable|numeric|min:0',
            'karbohidrat_per_100g' => 'nullable|numeric|min:0',
            'serat_per_100g' => 'nullable|numeric|min:0',
            'label_ml' => 'nullable|string|max:100',
        ]);

        FoodData::create($validated);

        return redirect()->route('admin.foods.index')->with('success', 'Data makanan berhasil ditambahkan.');
    }

    public function edit(FoodData $food)
    {
        return view('admin.foods.edit', compact('food'));
    }

    public function update(Request $request, FoodData $food)
    {
        $validated = $request->validate([
            'kode_tkpi' => 'nullable|string|max:20',
            'nama_makanan' => 'required|string|max:150',
            'kalori_per_100g' => 'required|numeric|min:0',
            'protein_per_100g' => 'nullable|numeric|min:0',
            'lemak_per_100g' => 'nullable|numeric|min:0',
            'karbohidrat_per_100g' => 'nullable|numeric|min:0',
            'serat_per_100g' => 'nullable|numeric|min:0',
            'label_ml' => 'nullable|string|max:100',
        ]);

        $food->update($validated);

        return redirect()->route('admin.foods.index')->with('success', 'Data makanan berhasil diperbarui.');
    }

    public function destroy(FoodData $food)
    {
        $food->delete();

        return back()->with('success', 'Data makanan berhasil dihapus.');
    }
}
