class RekamMedis {
  final int idrekam;
  final int id_user;
  final String id_penyakit;
  final String tanggal_rekam;
  final int kondisi_user;
  final int id_obat;

  RekamMedis({
    required this.idrekam,
    required this.id_user,
    required this.id_penyakit,
    required this.tanggal_rekam,
    required this.kondisi_user,
    required this.id_obat,
  });

  factory RekamMedis.fromJson(Map<String, dynamic> json) {
    return RekamMedis(
      idrekam: json['idrekam'],
      id_user: json['id_user'],
      id_penyakit: json['id_penyakit'],
      tanggal_rekam: json['tanggal_rekam'],
      kondisi_user: json['kondisi_user'],
      id_obat: json['id_obat'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id_user': id_user,
      'id_penyakit': id_penyakit,
      'tanggal_rekam': tanggal_rekam,
      'kondisi_user': kondisi_user,
      'id_obat': id_obat,
    };
  }
}