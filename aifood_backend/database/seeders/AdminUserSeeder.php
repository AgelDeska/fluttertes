<?php

namespace Database\Seeders;

use App\Models\User;
use App\Models\UserRole;
use Illuminate\Database\Console\Seeds\WithoutModelEvents;
use Illuminate\Database\Seeder;
use Illuminate\Support\Facades\Hash;

class AdminUserSeeder extends Seeder
{
    use WithoutModelEvents;

    public function run(): void
    {
        $admin = User::create([
            'name' => 'Admin AIFood',
            'email' => 'admin@aifood.test',
            'password' => Hash::make('P@ssw0rd123!'),
            'jenis_kelamin' => 'L',
            'usia' => 25,
            'berat_badan' => 70.00,
            'tinggi_badan' => 170.00,
            'tingkat_aktivitas' => 'moderate',
            'bmr' => 1700.00,
            'tdee' => 2400.00,
            'status' => 'aktif',
        ]);

        UserRole::create([
            'user_id' => $admin->id,
            'role' => 'admin',
        ]);
    }
}
