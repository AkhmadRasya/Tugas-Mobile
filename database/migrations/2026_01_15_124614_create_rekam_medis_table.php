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
        Schema::create('rekam_medis', function (Blueprint $table) {
            // Menggunakan idrekam sebagai Primary Key
            $table->id('idrekam'); 
            
            // id_user biasanya adalah foreign key, menggunakan bigInteger agar sinkron dengan tabel users
            $table->unsignedBigInteger('id_user'); 
            
            // id_penyakit sesuai diagram bertipe String
            $table->string('id_penyakit'); 
            
            // tanggal_rekam bertipe Date
            $table->date('tanggal_rekam'); 
            
            // kondisi_user bertipe Integer
            $table->integer('kondisi_user'); 
            
            // id_obat biasanya adalah foreign key
            $table->unsignedBigInteger('id_obat'); 
            
            // Menambahkan created_at dan updated_at secara otomatis
            $table->timestamps();
        });
    }

    /**
     * Reverse the migrations.
     */
    public function down(): void
    {
        Schema::dropIfExists('rekam_medis');
    }
};