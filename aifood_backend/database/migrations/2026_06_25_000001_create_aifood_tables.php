<?php

use Illuminate\Database\Migrations\Migration;
use Illuminate\Database\Schema\Blueprint;
use Illuminate\Support\Facades\Schema;

return new class extends Migration
{
    public function up(): void
    {
        Schema::table('users', function (Blueprint $table) {
            $table->tinyInteger('usia')->nullable()->after('email');
            $table->enum('jenis_kelamin', ['L', 'P'])->nullable()->after('usia');
            $table->decimal('berat_badan', 5, 2)->nullable()->after('jenis_kelamin');
            $table->decimal('tinggi_badan', 5, 2)->nullable()->after('berat_badan');
            $table->enum('tingkat_aktivitas', ['sedentary', 'light', 'moderate', 'active'])->default('sedentary')->after('tinggi_badan');
            $table->decimal('bmr', 7, 2)->nullable()->after('tingkat_aktivitas');
            $table->decimal('tdee', 7, 2)->nullable()->after('bmr');
            $table->enum('status', ['aktif', 'nonaktif'])->default('aktif')->after('tdee');
        });

        Schema::create('user_roles', function (Blueprint $table) {
            $table->id();
            $table->foreignId('user_id')->constrained('users')->cascadeOnDelete();
            $table->enum('role', ['user', 'admin'])->default('user');
            $table->timestamps();
        });

        Schema::create('food_data', function (Blueprint $table) {
            $table->id();
            $table->string('kode_tkpi', 20)->nullable();
            $table->string('nama_makanan', 150);
            $table->decimal('kalori_per_100g', 6, 2);
            $table->decimal('protein_per_100g', 6, 2)->default(0);
            $table->decimal('lemak_per_100g', 6, 2)->default(0);
            $table->decimal('karbohidrat_per_100g', 6, 2)->default(0);
            $table->decimal('serat_per_100g', 6, 2)->default(0);
            $table->string('label_ml', 100)->nullable();
            $table->timestamps();
            $table->index('label_ml');
        });

        Schema::create('consumption_history', function (Blueprint $table) {
            $table->id();
            $table->foreignId('user_id')->constrained('users')->cascadeOnDelete();
            $table->foreignId('food_id')->constrained('food_data')->cascadeOnDelete();
            $table->decimal('porsi_gram', 6, 2);
            $table->decimal('kalori', 7, 2);
            $table->decimal('protein', 6, 2);
            $table->decimal('lemak', 6, 2);
            $table->decimal('karbohidrat', 6, 2);
            $table->decimal('confidence_score', 5, 2)->nullable();
            $table->dateTime('waktu_konsumsi')->default(DB::raw('CURRENT_TIMESTAMP'));
            $table->timestamps();
            $table->index(['user_id', 'waktu_konsumsi']);
        });

        Schema::create('akg_standards', function (Blueprint $table) {
            $table->id();
            $table->tinyInteger('usia_min');
            $table->tinyInteger('usia_max');
            $table->enum('jenis_kelamin', ['L', 'P']);
            $table->decimal('akg_kalori', 6, 2);
            $table->decimal('akg_protein', 6, 2);
            $table->decimal('akg_lemak', 6, 2);
            $table->decimal('akg_karbohidrat', 6, 2);
            $table->timestamps();
        });

        Schema::create('activity_logs', function (Blueprint $table) {
            $table->id();
            $table->foreignId('user_id')->nullable()->constrained('users')->nullOnDelete();
            $table->string('aksi', 100);
            $table->string('target', 150)->nullable();
            $table->enum('status', ['success', 'error'])->default('success');
            $table->timestamps();
        });
    }

    public function down(): void
    {
        Schema::dropIfExists('activity_logs');
        Schema::dropIfExists('akg_standards');
        Schema::dropIfExists('consumption_history');
        Schema::dropIfExists('food_data');
        Schema::dropIfExists('user_roles');

        Schema::table('users', function (Blueprint $table) {
            $table->dropColumn([
                'usia',
                'jenis_kelamin',
                'berat_badan',
                'tinggi_badan',
                'tingkat_aktivitas',
                'bmr',
                'tdee',
                'status',
            ]);
        });
    }
};
