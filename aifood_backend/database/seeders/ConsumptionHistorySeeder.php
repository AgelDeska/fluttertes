<?php

namespace Database\Seeders;

use App\Models\ConsumptionHistory;
use App\Models\FoodData;
use App\Models\User;
use Illuminate\Database\Console\Seeds\WithoutModelEvents;
use Illuminate\Database\Seeder;

class ConsumptionHistorySeeder extends Seeder
{
    use WithoutModelEvents;

    public function run(): void
    {
        $foods = [
            'Bakso' => FoodData::where('nama_makanan', 'Bakso')->first(),
            'Gado-gado' => FoodData::where('nama_makanan', 'Gado-gado')->first(),
            'Mie Ayam' => FoodData::where('nama_makanan', 'Mie Ayam')->first(),
            'Martabak Telor' => FoodData::where('nama_makanan', 'Martabak Telor')->first(),
            'Soto Betawi' => FoodData::where('nama_makanan', 'Soto Betawi')->first(),
            'Nasi Goreng' => FoodData::where('nama_makanan', 'Nasi Goreng')->first(),
            'Sate Ayam' => FoodData::where('nama_makanan', 'Sate Ayam')->first(),
            'Es Teh Manis' => FoodData::where('nama_makanan', 'Es Teh Manis')->first(),
        ];

        $users = User::all();

        if (collect($foods)->contains(fn ($food) => ! $food) || $users->isEmpty()) {
            return;
        }

        $histories = [
            [
                'food_name' => 'Bakso',
                'portion' => 200,
                'confidence' => 85,
                'consumed_at' => now()->subDays(7)->subHours(2),
            ],
            [
                'food_name' => 'Gado-gado',
                'portion' => 150,
                'confidence' => 78,
                'consumed_at' => now()->subDays(6)->subHours(4),
            ],
            [
                'food_name' => 'Mie Ayam',
                'portion' => 180,
                'confidence' => 92,
                'consumed_at' => now()->subDays(5)->subHours(1),
            ],
            [
                'food_name' => 'Martabak Telor',
                'portion' => 120,
                'confidence' => 80,
                'consumed_at' => now()->subDays(4)->subHours(6),
            ],
            [
                'food_name' => 'Soto Betawi',
                'portion' => 250,
                'confidence' => 88,
                'consumed_at' => now()->subDays(3)->subHours(5),
            ],
            [
                'food_name' => 'Nasi Goreng',
                'portion' => 220,
                'confidence' => 90,
                'consumed_at' => now()->subDays(2)->subHours(8),
            ],
            [
                'food_name' => 'Sate Ayam',
                'portion' => 160,
                'confidence' => 87,
                'consumed_at' => now()->subDay()->subHours(7),
            ],
            [
                'food_name' => 'Es Teh Manis',
                'portion' => 300,
                'confidence' => 95,
                'consumed_at' => now()->subHours(5),
            ],
            [
                'food_name' => 'Bakso',
                'portion' => 180,
                'confidence' => 84,
                'consumed_at' => now()->subHours(2),
            ],
            [
                'food_name' => 'Gado-gado',
                'portion' => 170,
                'confidence' => 79,
                'consumed_at' => now()->subHours(10),
            ],
            [
                'food_name' => 'Mie Ayam',
                'portion' => 190,
                'confidence' => 91,
                'consumed_at' => now()->subHours(12),
            ],
            [
                'food_name' => 'Soto Betawi',
                'portion' => 210,
                'confidence' => 86,
                'consumed_at' => now()->subHours(15),
            ],
        ];

        foreach ($users as $user) {
            foreach ($histories as $history) {
                $food = $foods[$history['food_name']];
                $portion = $history['portion'];

                ConsumptionHistory::create([
                    'user_id' => $user->id,
                    'food_id' => $food->id,
                    'porsi_gram' => $portion,
                    'kalori' => ($food->kalori_per_100g * $portion) / 100,
                    'protein' => ($food->protein_per_100g * $portion) / 100,
                    'lemak' => ($food->lemak_per_100g * $portion) / 100,
                    'karbohidrat' => ($food->karbohidrat_per_100g * $portion) / 100,
                    'confidence_score' => $history['confidence'],
                    'waktu_konsumsi' => $history['consumed_at'],
                ]);
            }
        }
    }
}
