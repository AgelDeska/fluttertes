<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Factories\HasFactory;
use Illuminate\Database\Eloquent\Model;

class ConsumptionHistory extends Model
{
    use HasFactory;

    protected $table = 'consumption_history';

    protected $fillable = [
        'user_id',
        'food_id',
        'porsi_gram',
        'kalori',
        'protein',
        'lemak',
        'karbohidrat',
        'confidence_score',
        'waktu_konsumsi',
    ];

    protected $casts = [
        'waktu_konsumsi' => 'datetime',
    ];

    public function food()
    {
        return $this->belongsTo(FoodData::class, 'food_id');
    }

    public function user()
    {
        return $this->belongsTo(User::class);
    }
}
