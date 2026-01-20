import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/rekammedis_controller.dart';
import '../models/RekamMedis.dart';

class RekamMedisFormView extends StatefulWidget {
  final RekamMedis? rekamMedis; // Jika null = Tambah, jika ada = Edit
  const RekamMedisFormView({super.key, this.rekamMedis});

  @override
  State<RekamMedisFormView> createState() => _RekamMedisFormViewState();
}

class _RekamMedisFormViewState extends State<RekamMedisFormView> {
  final RekamMedisController controller = Get.find<RekamMedisController>();

  // Inisialisasi controller input sesuai atribut di gambar
  final userController = TextEditingController();
  final penyakitController = TextEditingController();
  final tanggalController = TextEditingController();
  final kondisiController = TextEditingController();
  final obatController = TextEditingController();

  @override
  void initState() {
    super.initState();
    // Jika mode edit, isi form dengan data yang sudah ada
    if (widget.rekamMedis != null) {
      userController.text = widget.rekamMedis!.id_user.toString();
      penyakitController.text = widget.rekamMedis!.id_penyakit;
      tanggalController.text = widget.rekamMedis!.tanggal_rekam;
      kondisiController.text = widget.rekamMedis!.kondisi_user.toString();
      obatController.text = widget.rekamMedis!.id_obat.toString();
    } else {
      // Default tanggal hari ini untuk data baru
      tanggalController.text = DateTime.now().toString().split(' ')[0];
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.rekamMedis == null ? "Tambah Rekam Medis" : "Edit Rekam Medis"),
        backgroundColor: Colors.blue.shade700,
        foregroundColor: Colors.white,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: SingleChildScrollView(
          child: Column(
            children: [
              customTextField(userController, "ID User", isNumber: true),
              customTextField(penyakitController, "ID Penyakit (Kode/Nama)"),
              customTextField(tanggalController, "Tanggal Rekam (YYYY-MM-DD)"),
              customTextField(kondisiController, "Kondisi User (Angka/Skala)", isNumber: true),
              customTextField(obatController, "ID Obat", isNumber: true),
              
              const SizedBox(height: 30),
              
              SizedBox(
                width: double.infinity,
                height: 50,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.blue.shade700,
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10))
                  ),
                  onPressed: () {
                    // Validasi sederhana
                    if (userController.text.isEmpty || penyakitController.text.isEmpty) {
                      Get.snackbar("Error", "ID User dan Penyakit wajib diisi",
                          snackPosition: SnackPosition.BOTTOM,
                          backgroundColor: Colors.red,
                          colorText: Colors.white);
                      return;
                    }

                    // Bungkus data ke dalam Model RekamMedis
                    final dataBaru = RekamMedis(
                      idrekam: widget.rekamMedis?.idrekam ?? 0, // 0 jika data baru (auto-increment di DB)
                      id_user: int.parse(userController.text),
                      id_penyakit: penyakitController.text,
                      tanggal_rekam: tanggalController.text,
                      kondisi_user: int.parse(kondisiController.text),
                      id_obat: int.parse(obatController.text),
                    );

                    if (widget.rekamMedis == null) {
                      controller.addRekamMedis(dataBaru);
                    } else {
                      controller.updateRekamMedis(widget.rekamMedis!.idrekam, dataBaru);
                    }
                    
                    Get.back();
                  },
                  child: const Text("SIMPAN REKAM MEDIS", 
                    style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget customTextField(TextEditingController ctrl, String label, {bool isNumber = false}) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 15),
      child: TextField(
        controller: ctrl,
        keyboardType: isNumber ? TextInputType.number : TextInputType.text,
        decoration: InputDecoration(
          labelText: label,
          filled: true,
          fillColor: Colors.grey.shade100,
          border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(10),
            borderSide: const BorderSide(color: Colors.blue, width: 2),
          ),
        ),
      ),
    );
  }
}