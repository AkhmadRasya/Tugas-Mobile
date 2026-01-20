<?php

use Illuminate\Http\Request;
use Illuminate\Support\Facades\Route;

use App\Http\Controllers\obatController; // Sesuaikan dengan nama file controller Anda
use App\Http\Controllers\RekamMedisController; // Sesuaikan dengan nama file controller Anda
Route::apiResource('rekam_medis', RekamMedisController::class);
Route::apiResource('obat', obatController::class);
