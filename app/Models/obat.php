<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Model;

class obat extends Model
{
    // Nama tabel di database
    protected $table = 'obats';

    // Menentukan primary key karena bukan bernama 'id'
    protected $primaryKey = 'id_obat';

    // Kolom yang diperbolehkan untuk diisi (Mass Assignment)
    protected $fillable = [
        'namatanaman',
        'khasiattanaman',
        'kandungan_zat',
        'tekanan_darah',
        'berat_badan',
        'foto',
    ];
}