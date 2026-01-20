class Obat {
  final int? id_obat;
  final String namatanaman;
  final String khasiattanaman;
  final String kandungan_zat;
  final int tekanan_darah;
  final int berat_badan;
  final String? foto;

  Obat({
    this.id_obat,
    required this.namatanaman,
    required this.khasiattanaman,
    required this.kandungan_zat,
    required this.tekanan_darah,
    required this.berat_badan,
    this.foto,
  });

  factory Obat.fromJson(Map<String, dynamic> json) {
    return Obat(
      id_obat: json['id_obat'],
      namatanaman: json['namatanaman'],
      khasiattanaman: json['khasiattanaman'],
      kandungan_zat: json['kandungan_zat'],
      tekanan_darah: json['tekanan_darah'],
      berat_badan: json['berat_badan'],
      foto: json['foto'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id_obat': id_obat,
      'namatanaman': namatanaman,
      'khasiattanaman': khasiattanaman,
      'kandungan_zat': kandungan_zat,
      'tekanan_darah': tekanan_darah,
      'berat_badan': berat_badan,
      'foto': foto,
    };
  }
}