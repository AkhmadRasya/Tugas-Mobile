<?php

namespace App\Http\Controllers;

use App\Models\Obat;
use Illuminate\Http\Request;

class ObatController extends Controller
{
    public function index()
    {
        return Obat::all();
    }

    public function store(Request $request)
    {
        $request->validate([
            'namatanaman'     => 'required|string',
            'khasiattanaman'  => 'required|string',
            'kandungan_zat'   => 'required|string',
            'tekanan_darah'   => 'required|integer',
            'berat_badan'     => 'required|integer',
            'foto'            => 'nullable|string',
        ]);

        return Obat::create($request->all());
    }

    public function show($id)
    {
        return Obat::findOrFail($id);
    }

    public function update(Request $request, $id)
    {
        $obat = Obat::findOrFail($id);
        
        $request->validate([
            'namatanaman'     => 'sometimes|required|string',
            'khasiattanaman'  => 'sometimes|required|string',
            'kandungan_zat'   => 'sometimes|required|string',
            'tekanan_darah'   => 'sometimes|required|integer',
            'berat_badan'     => 'sometimes|required|integer',
            'foto'            => 'nullable|string',
        ]);

        $obat->update($request->all());
        return $obat;
    }

    public function destroy($id)
    {
        $obat = Obat::findOrFail($id);
        $obat->delete();
        return response()->noContent();
    }
}