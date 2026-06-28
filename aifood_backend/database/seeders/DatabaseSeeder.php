<?php

namespace Database\Seeders;

use Database\Seeders\AkgStandardSeeder;
use Database\Seeders\AdminUserSeeder;
use Database\Seeders\FoodDataSeeder;
use Illuminate\Database\Console\Seeds\WithoutModelEvents;
use Illuminate\Database\Seeder;

class DatabaseSeeder extends Seeder
{
    use WithoutModelEvents;

    /**
     * Seed the application's database.
     */
    public function run(): void
    {
        $this->call([
            AkgStandardSeeder::class,
            FoodDataSeeder::class,
            UserSeeder::class,
            ConsumptionHistorySeeder::class,
            AdminUserSeeder::class,
        ]);
    }
}
