<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Factories\HasFactory;
use Illuminate\Database\Eloquent\Model;

class RekamMedis extends Model
{
    use HasFactory;

    // Menentukan nama tabel (opsional jika nama tabel sudah rekam_medis)
    protected $table = 'rekam_medis';

    // Menentukan Primary Key karena bukan bernama 'id'
    protected $primaryKey = 'idrekam';

    // Jika idrekam bukan auto-increment, set ke false (tapi di migrasi tadi kita pakai id())
    public $incrementing = true;

    // Atribut yang boleh diisi secara mass-assignment
    protected $fillable = [
        'id_user',
        'id_penyakit',
        'tanggal_rekam',
        'kondisi_user',
        'id_obat',
    ];

    // Mengatur tipe data kolom agar otomatis dikonversi oleh Eloquent
    protected $casts = [
        'tanggal_rekam' => 'date',
        'kondisi_user' => 'integer',
    ];

    /**
     * Relasi ke User (Jika ada tabel users)
     */
    public function user()
    {
        return $this->belongsTo(User::class, 'id_user');
    }
}