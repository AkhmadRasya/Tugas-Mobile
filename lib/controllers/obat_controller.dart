import 'package:get/get.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';
import '../models/obat.dart';

class ObatController extends GetxController {
  var obatList = <Obat>[].obs;
  
  // Gunakan localhost jika running di Chrome, atau 10.0.2.2 untuk Emulator Android
  final String apiUrl = 'http://127.0.0.1:8000/api/obat';

  @override
  void onInit() {
    super.onInit();
    tangkapDataObat();
  }

  Future<void> tangkapDataObat() async {
    try {
      final response = await http.get(Uri.parse(apiUrl));
      if (response.statusCode == 200) {
        List<dynamic> data = json.decode(response.body);
        obatList.value = data.map((item) => Obat.fromJson(item)).toList();
      }
    } catch (e) {
      print("Error ambil data: $e");
    }
  }

  // Fungsi untuk MENYIMPAN data baru
  Future<void> addObat(Obat obat) async {
    try {
      final response = await http.post(
        Uri.parse(apiUrl),
        headers: {"Content-Type": "application/json"},
        body: json.encode(obat.toJson()),
      );

      if (response.statusCode == 201 || response.statusCode == 200) {
        // Refresh data setelah berhasil simpan
        tangkapDataObat(); 
        Get.snackbar("Sukses", "Data tanaman berhasil disimpan",
            snackPosition: SnackPosition.BOTTOM);
      } else {
        throw Exception('Gagal Simpan Data');
      }
    } catch (e) {
      Get.snackbar("Error", e.toString());
    }
  }

  // Fungsi untuk UPDATE data
  Future<void> updateObat(int id, Obat obat) async {
    try {
      final response = await http.put(
        Uri.parse('$apiUrl/$id'),
        headers: {"Content-Type": "application/json"},
        body: json.encode(obat.toJson()),
      );

      if (response.statusCode == 200) {
        tangkapDataObat();
        Get.snackbar("Sukses", "Data berhasil diupdate");
      }
    } catch (e) {
      print("Error update: $e");
    }
  }

  Future<void> deleteObat(int id) async {
    final response = await http.delete(Uri.parse('$apiUrl/$id'));
    if (response.statusCode == 204 || response.statusCode == 200) {
      obatList.removeWhere((o) => o.id_obat == id);
    }
  }
}