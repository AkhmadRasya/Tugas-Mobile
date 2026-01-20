<?php

use Illuminate\Database\Migrations\Migration;
use Illuminate\Database\Schema\Blueprint;
use Illuminate\Support\Facades\Schema;

return new class extends Migration
{
    /**
     * Run the migrations.
     */
    public function up(): void
    {
        Schema::create('obats', function (Blueprint $table) {
            $table->id('id_obat'); // Primary Key
            $table->string('namatanaman');
            $table->string('khasiattanaman');
            $table->string('kandungan_zat');
            $table->integer('tekanan_darah');
            $table->integer('berat_badan');
            $table->string('foto')->nullable(); // String untuk path foto
            $table->timestamps();
        });
    }

    /**
     * Reverse the migrations.
     */
    public function down(): void
    {
        Schema::dropIfExists('obats');
    }
};