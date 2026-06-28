<?php

namespace Database\Seeders;

use App\Models\FoodData;
use Illuminate\Database\Console\Seeds\WithoutModelEvents;
use Illuminate\Database\Seeder;

class FoodDataSeeder extends Seeder
{
    use WithoutModelEvents;

    public function run(): void
    {
        $foods = [
            ['kode_tkpi' => null, 'nama_makanan' => 'Bakso', 'kalori_per_100g' => 114.00, 'protein_per_100g' => 5.30, 'lemak_per_100g' => 3.00, 'karbohidrat_per_100g' => 16.40, 'serat_per_100g' => 0.0, 'label_ml' => 'Bakso'],
            ['kode_tkpi' => null, 'nama_makanan' => 'Gado-gado', 'kalori_per_100g' => 137.00, 'protein_per_100g' => 6.10, 'lemak_per_100g' => 3.20, 'karbohidrat_per_100g' => 21.00, 'serat_per_100g' => 0.0, 'label_ml' => 'Gado-gado'],
            ['kode_tkpi' => null, 'nama_makanan' => 'Mie Ayam', 'kalori_per_100g' => 102.00, 'protein_per_100g' => 6.20, 'lemak_per_100g' => 3.90, 'karbohidrat_per_100g' => 10.50, 'serat_per_100g' => 0.0, 'label_ml' => 'Mie Ayam'],
            ['kode_tkpi' => null, 'nama_makanan' => 'Martabak Telor', 'kalori_per_100g' => 278.00, 'protein_per_100g' => 5.10, 'lemak_per_100g' => 8.60, 'karbohidrat_per_100g' => 45.00, 'serat_per_100g' => 0.0, 'label_ml' => 'Martabak Telor'],
            ['kode_tkpi' => null, 'nama_makanan' => 'Nasi Goreng', 'kalori_per_100g' => 198.00, 'protein_per_100g' => 4.50, 'lemak_per_100g' => 7.30, 'karbohidrat_per_100g' => 27.40, 'serat_per_100g' => 1.8, 'label_ml' => 'Nasi Goreng'],
            ['kode_tkpi' => null, 'nama_makanan' => 'Sate Ayam', 'kalori_per_100g' => 220.00, 'protein_per_100g' => 18.00, 'lemak_per_100g' => 14.00, 'karbohidrat_per_100g' => 5.00, 'serat_per_100g' => 0.5, 'label_ml' => 'Sate Ayam'],
            ['kode_tkpi' => null, 'nama_makanan' => 'Es Teh Manis', 'kalori_per_100g' => 38.00, 'protein_per_100g' => 0.0, 'lemak_per_100g' => 0.0, 'karbohidrat_per_100g' => 9.40, 'serat_per_100g' => 0.0, 'label_ml' => 'Es Teh Manis'],
            ['kode_tkpi' => null, 'nama_makanan' => 'Ketoprak', 'kalori_per_100g' => 153.00, 'protein_per_100g' => 7.90, 'lemak_per_100g' => 7.70, 'karbohidrat_per_100g' => 13.00, 'serat_per_100g' => 0.0, 'label_ml' => 'Ketoprak'],
            ['kode_tkpi' => null, 'nama_makanan' => 'Rendang', 'kalori_per_100g' => 193.00, 'protein_per_100g' => 22.60, 'lemak_per_100g' => 7.90, 'karbohidrat_per_100g' => 7.80, 'serat_per_100g' => 0.0, 'label_ml' => 'Rendang'],
            ['kode_tkpi' => null, 'nama_makanan' => 'Soto Betawi', 'kalori_per_100g' => 135.00, 'protein_per_100g' => 2.50, 'lemak_per_100g' => 8.80, 'karbohidrat_per_100g' => 11.50, 'serat_per_100g' => 0.0, 'label_ml' => 'Soto Betawi'],
            ['kode_tkpi' => null, 'nama_makanan' => 'Gulai Kambing', 'kalori_per_100g' => 126.00, 'protein_per_100g' => 4.20, 'lemak_per_100g' => 9.40, 'karbohidrat_per_100g' => 6.20, 'serat_per_100g' => 0.0, 'label_ml' => 'Gulai Kambing'],
            ['kode_tkpi' => null, 'nama_makanan' => 'Semur Jengkol', 'kalori_per_100g' => 212.00, 'protein_per_100g' => 6.00, 'lemak_per_100g' => 10.00, 'karbohidrat_per_100g' => 29.10, 'serat_per_100g' => 0.0, 'label_ml' => 'Semur Jengkol'],
            ['kode_tkpi' => null, 'nama_makanan' => 'Sate', 'kalori_per_100g' => 225.00, 'protein_per_100g' => 19.54, 'lemak_per_100g' => 14.82, 'karbohidrat_per_100g' => 14.82, 'serat_per_100g' => 0.0, 'label_ml' => 'Sate'],
        ];

        foreach ($foods as $food) {
            FoodData::create($food);
        }
    }
}
