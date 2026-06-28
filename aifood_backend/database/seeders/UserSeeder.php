<?php

namespace Database\Seeders;

use App\Models\User;
use App\Models\UserRole;
use Illuminate\Database\Console\Seeds\WithoutModelEvents;
use Illuminate\Database\Seeder;
use Illuminate\Support\Facades\Hash;

class UserSeeder extends Seeder
{
    use WithoutModelEvents;

    public function run(): void
    {
        $users = [
            [
                'name' => 'Andi',
                'email' => 'andi@aifood.test',
                'password' => Hash::make('password123'),
                'usia' => 28,
                'jenis_kelamin' => 'L',
                'berat_badan' => 68.0,
                'tinggi_badan' => 170.0,
                'tingkat_aktivitas' => 'moderate',
                'bmr' => 1650.0,
                'tdee' => 2557.5,
                'status' => 'aktif',
            ],
            [
                'name' => 'Intan',
                'email' => 'intan@aifood.test',
                'password' => Hash::make('password123'),
                'usia' => 24,
                'jenis_kelamin' => 'P',
                'berat_badan' => 55.0,
                'tinggi_badan' => 160.0,
                'tingkat_aktivitas' => 'light',
                'bmr' => 1400.0,
                'tdee' => 1925.0,
                'status' => 'aktif',
            ],
        ];

        foreach ($users as $userData) {
            $user = User::updateOrCreate(
                ['email' => $userData['email']],
                [
                    'name' => $userData['name'],
                    'password' => $userData['password'],
                    'usia' => $userData['usia'],
                    'jenis_kelamin' => $userData['jenis_kelamin'],
                    'berat_badan' => $userData['berat_badan'],
                    'tinggi_badan' => $userData['tinggi_badan'],
                    'tingkat_aktivitas' => $userData['tingkat_aktivitas'],
                    'bmr' => $userData['bmr'],
                    'tdee' => $userData['tdee'],
                    'status' => $userData['status'],
                ],
            );

            UserRole::updateOrCreate([
                'user_id' => $user->id,
            ], [
                'role' => 'user',
            ]);
        }
    }
}
