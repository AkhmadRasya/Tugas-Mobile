<?php

namespace App\Http\Controllers;

use App\Models\RekamMedis;
use Illuminate\Http\Request;

class RekamMedisController extends Controller
{
    /**
     * Menampilkan semua data rekam medis.
     */
    public function index()
    {
        $data = RekamMedis::all();
        return response()->json($data); // Atau return view('rekam_medis.index', compact('data'));
    }

    /**
     * Menyimpan data rekam medis baru ke database.
     */
    public function store(Request $request)
    {
        // Validasi input sesuai tipe data di UML
        $validated = $request->validate([
            'id_user'       => 'required|integer',
            'id_penyakit'   => 'required|string',
            'tanggal_rekam' => 'required|date',
            'kondisi_user'  => 'required|integer',
            'id_obat'       => 'required|integer',
        ]);

        $rekamMedis = RekamMedis::create($validated);

        return response()->json([
            'message' => 'Data rekam medis berhasil ditambahkan',
            'data'    => $rekamMedis
        ], 201);
    }

    /**
     * Menampilkan detail satu rekam medis.
     */
    public function show($id)
    {
        $rekamMedis = RekamMedis::findOrFail($id);
        return response()->json($rekamMedis);
    }

    /**
     * Memperbarui data rekam medis.
     */
    public function update(Request $request, $id)
    {
        $rekamMedis = RekamMedis::findOrFail($id);

        $validated = $request->validate([
            'id_user'       => 'integer',
            'id_penyakit'   => 'string',
            'tanggal_rekam' => 'date',
            'kondisi_user'  => 'integer',
            'id_obat'       => 'integer',
        ]);

        $rekamMedis->update($validated);

        return response()->json([
            'message' => 'Data rekam medis berhasil diperbarui',
            'data'    => $rekamMedis
        ]);
    }

    /**
     * Menghapus data rekam medis.
     */
    public function destroy($id)
    {
        $rekamMedis = RekamMedis::findOrFail($id);
        $rekamMedis->delete();

        return response()->json([
            'message' => 'Data rekam medis berhasil dihapus'
        ]);
    }
}