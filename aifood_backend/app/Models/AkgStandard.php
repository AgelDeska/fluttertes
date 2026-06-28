<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Factories\HasFactory;
use Illuminate\Database\Eloquent\Model;

class AkgStandard extends Model
{
    use HasFactory;

    protected $table = 'akg_standards';

    protected $fillable = [
        'usia_min',
        'usia_max',
        'jenis_kelamin',
        'akg_kalori',
        'akg_protein',
        'akg_lemak',
        'akg_karbohidrat',
    ];
}
