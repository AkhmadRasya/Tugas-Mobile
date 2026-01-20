import 'package:get/get.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';
import '../models/RekamMedis.dart';

class RekamMedisController extends GetxController {
  var rekamMedisList = <RekamMedis>[].obs;
  
  // Gunakan 10.0.2.2 untuk Emulator Android, atau localhost/127.0.0.1 untuk Chrome
  final String apiUrl = 'http://127.0.0.1:8000/api/rekam_medis';

  @override
  void onInit() {
    super.onInit();
    tangkapDataRekamMedis();
  }

  // Fungsi untuk MENGAMBIL semua data
  Future<void> tangkapDataRekamMedis() async {
    try {
      final response = await http.get(Uri.parse(apiUrl));
      if (response.statusCode == 200) {
        List<dynamic> data = json.decode(response.body);
        rekamMedisList.value = data.map((item) => RekamMedis.fromJson(item)).toList();
      }
    } catch (e) {
      print("Error ambil data: $e");
    }
  }

  // Fungsi untuk MENYIMPAN data baru
  Future<void> addRekamMedis(RekamMedis rekamMedis) async {
    try {
      final response = await http.post(
        Uri.parse(apiUrl),
        headers: {"Content-Type": "application/json"},
        body: json.encode(rekamMedis.toJson()),
      );

      if (response.statusCode == 201 || response.statusCode == 200) {
        // Refresh data setelah berhasil simpan
        tangkapDataRekamMedis(); 
        Get.snackbar("Sukses", "Data Rekam Medis berhasil disimpan",
            snackPosition: SnackPosition.BOTTOM);
      } else {
        throw Exception('Gagal Simpan Data');
      }
    } catch (e) {
      Get.snackbar("Error", e.toString());
    }
  }

  // Fungsi untuk UPDATE data
  Future<void> updateRekamMedis(int id, RekamMedis rekamMedis) async {
    try {
      final response = await http.put(
        Uri.parse('$apiUrl/$id'),
        headers: {"Content-Type": "application/json"},
        body: json.encode(rekamMedis.toJson()),
      );

      if (response.statusCode == 200) {
        tangkapDataRekamMedis();
        Get.snackbar("Sukses", "Data Rekam Medis berhasil diupdate",
            snackPosition: SnackPosition.BOTTOM);
      }
    } catch (e) {
      print("Error update: $e");
      Get.snackbar("Error", "Gagal mengupdate data");
    }
  }

  // Fungsi untuk DELETE data
  Future<void> deleteRekamMedis(int id) async {
    try {
      final response = await http.delete(Uri.parse('$apiUrl/$id'));
      if (response.statusCode == 204 || response.statusCode == 200) {
        // Menghapus dari list lokal berdasarkan primary key 'idrekam'
        rekamMedisList.removeWhere((r) => r.idrekam == id);
        Get.snackbar("Sukses", "Data Rekam Medis berhasil dihapus",
            snackPosition: SnackPosition.BOTTOM);
      }
    } catch (e) {
      print("Error delete: $e");
      Get.snackbar("Error", "Gagal menghapus data");
    }
  }
}