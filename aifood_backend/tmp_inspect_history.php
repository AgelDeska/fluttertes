<?php
require __DIR__ . '/vendor/autoload.php';
define('LARAVEL_START', microtime(true));
$app = require __DIR__ . '/bootstrap/app.php';
$kernel = $app->make(Illuminate\Contracts\Console\Kernel::class);
$kernel->bootstrap();
use App\Models\ConsumptionHistory;
$history = ConsumptionHistory::with('food')->first();
var_export($history?->toArray());
