<?php

use App\Http\Controllers\Admin\AnalysisController;
use App\Http\Controllers\Admin\FoodManagementController;
use App\Http\Controllers\Admin\UserManagementController;
use App\Http\Controllers\AdminAuthController;
use App\Http\Controllers\AdminController;
use Illuminate\Support\Facades\Route;

Route::get('/', function () {
    return view('welcome');
});

Route::get('/admin/login', [AdminAuthController::class, 'showLogin'])
    ->name('admin.login');

Route::post('/admin/login', [AdminAuthController::class, 'login'])
    ->name('admin.login.submit');

Route::post('/admin/logout', [AdminAuthController::class, 'logout'])
    ->middleware('auth')
    ->name('admin.logout');

Route::prefix('admin')
    ->middleware(['auth', 'admin.role'])
    ->group(function () {
        Route::get('/', function () {
            return redirect()->route('admin.dashboard');
        });

        Route::get('/dashboard', [AdminController::class, 'dashboard'])
            ->name('admin.dashboard');

        Route::get('/users', [UserManagementController::class, 'index'])
            ->name('admin.users.index');
        Route::get('/users/{user}/edit', [UserManagementController::class, 'edit'])
            ->name('admin.users.edit');
        Route::put('/users/{user}', [UserManagementController::class, 'update'])
            ->name('admin.users.update');
        Route::delete('/users/{user}', [UserManagementController::class, 'destroy'])
            ->name('admin.users.destroy');

        Route::get('/foods', [FoodManagementController::class, 'index'])
            ->name('admin.foods.index');
        Route::get('/foods/create', [FoodManagementController::class, 'create'])
            ->name('admin.foods.create');
        Route::post('/foods', [FoodManagementController::class, 'store'])
            ->name('admin.foods.store');
        Route::get('/foods/{food}/edit', [FoodManagementController::class, 'edit'])
            ->name('admin.foods.edit');
        Route::put('/foods/{food}', [FoodManagementController::class, 'update'])
            ->name('admin.foods.update');
        Route::delete('/foods/{food}', [FoodManagementController::class, 'destroy'])
            ->name('admin.foods.destroy');

        Route::get('/predictions', [AnalysisController::class, 'predictions'])
            ->name('admin.predictions.index');
        Route::get('/reports', [AnalysisController::class, 'reports'])
            ->name('admin.reports.index');
    });
