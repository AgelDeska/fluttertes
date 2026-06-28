<?php

use App\Http\Controllers\Api\AkgController;
use App\Http\Controllers\Api\AuthController;
use App\Http\Controllers\Api\FoodController;
use App\Http\Controllers\Api\HistoryController;
use App\Http\Controllers\Api\StatisticsController;
use App\Http\Controllers\Api\UserController;
use Illuminate\Support\Facades\Route;

Route::prefix('auth')->group(function () {
    Route::post('register', [AuthController::class, 'register']);
    Route::post('login', [AuthController::class, 'login']);
});

Route::middleware('auth:sanctum')->group(function () {
    Route::post('auth/logout', [AuthController::class, 'logout']);

    Route::get('user/profile', [UserController::class, 'profile']);
    Route::put('user/profile', [UserController::class, 'updateProfile']);

    Route::get('food', [FoodController::class, 'index']);
    Route::get('food/search', [FoodController::class, 'search']);
    Route::get('food/{id}', [FoodController::class, 'show']);

    Route::post('history', [HistoryController::class, 'store']);
    Route::get('history', [HistoryController::class, 'index']);
    Route::delete('history/{id}', [HistoryController::class, 'destroy']);

    Route::get('statistics', [StatisticsController::class, 'index']);
    Route::get('akg', [AkgController::class, 'index']);
});
