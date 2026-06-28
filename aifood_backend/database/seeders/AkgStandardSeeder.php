<?php

namespace Database\Seeders;

use App\Models\AkgStandard;
use Illuminate\Database\Console\Seeds\WithoutModelEvents;
use Illuminate\Database\Seeder;

class AkgStandardSeeder extends Seeder
{
    use WithoutModelEvents;

    public function run(): void
    {
        $standards = [
            ['usia_min' => 19, 'usia_max' => 29, 'jenis_kelamin' => 'L', 'akg_kalori' => 2550, 'akg_protein' => 65, 'akg_lemak' => 85, 'akg_karbohidrat' => 360],
            ['usia_min' => 30, 'usia_max' => 49, 'jenis_kelamin' => 'L', 'akg_kalori' => 2500, 'akg_protein' => 65, 'akg_lemak' => 85, 'akg_karbohidrat' => 360],
            ['usia_min' => 50, 'usia_max' => 64, 'jenis_kelamin' => 'L', 'akg_kalori' => 2400, 'akg_protein' => 65, 'akg_lemak' => 85, 'akg_karbohidrat' => 360],
            ['usia_min' => 19, 'usia_max' => 29, 'jenis_kelamin' => 'P', 'akg_kalori' => 2050, 'akg_protein' => 55, 'akg_lemak' => 70, 'akg_karbohidrat' => 320],
            ['usia_min' => 30, 'usia_max' => 49, 'jenis_kelamin' => 'P', 'akg_kalori' => 2000, 'akg_protein' => 55, 'akg_lemak' => 70, 'akg_karbohidrat' => 320],
            ['usia_min' => 50, 'usia_max' => 64, 'jenis_kelamin' => 'P', 'akg_kalori' => 1900, 'akg_protein' => 55, 'akg_lemak' => 70, 'akg_karbohidrat' => 320],
        ];

        foreach ($standards as $standard) {
            AkgStandard::create($standard);
        }
    }
}
