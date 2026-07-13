<?php

namespace Tests\Feature;

use App\Models\FoodData;
use App\Models\User;
use App\Models\UserRole;
use Illuminate\Foundation\Testing\RefreshDatabase;
use Tests\TestCase;

class AdminManagementTest extends TestCase
{
    use RefreshDatabase;

    protected function createAdminUser(): User
    {
        $user = User::factory()->create([
            'name' => 'Admin Tester',
            'email' => 'admin@example.com',
        ]);

        UserRole::create([
            'user_id' => $user->id,
            'role' => 'admin',
        ]);

        return $user;
    }

    public function test_admin_can_view_users_page(): void
    {
        $admin = $this->createAdminUser();

        $response = $this->actingAs($admin)->get('/admin/users');

        $response->assertOk();
        $response->assertSee('Manajemen Pengguna');
    }

    public function test_admin_can_create_food_item(): void
    {
        $admin = $this->createAdminUser();

        $response = $this->actingAs($admin)->post('/admin/foods', [
            'kode_tkpi' => 'TKPI-001',
            'nama_makanan' => 'Nasi Goreng',
            'kalori_per_100g' => 200,
            'protein_per_100g' => 5,
            'lemak_per_100g' => 8,
            'karbohidrat_per_100g' => 30,
            'serat_per_100g' => 2,
            'label_ml' => 'nasi-goreng',
        ]);

        $response->assertRedirect('/admin/foods');
        $this->assertDatabaseHas('food_data', [
            'nama_makanan' => 'Nasi Goreng',
            'label_ml' => 'nasi-goreng',
        ]);
    }
}
