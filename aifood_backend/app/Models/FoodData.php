<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Factories\HasFactory;
use Illuminate\Database\Eloquent\Model;

class FoodData extends Model
{
    use HasFactory;

    protected $table = 'food_data';

    protected $fillable = [
        'kode_tkpi',
        'nama_makanan',
        'kalori_per_100g',
        'protein_per_100g',
        'lemak_per_100g',
        'karbohidrat_per_100g',
        'serat_per_100g',
        'label_ml',
    ];

    public function histories()
    {
        return $this->hasMany(ConsumptionHistory::class, 'food_id');
    }
}
