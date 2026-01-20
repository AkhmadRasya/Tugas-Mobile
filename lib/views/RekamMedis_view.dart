import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/rekammedis_controller.dart'; // Pastikan nama file controller sesuai
import 'rekammedis_form_view.dart'; // Asumsi Anda akan membuat form input/edit

class RekamMedisView extends StatelessWidget {
  RekamMedisView({super.key});

  // Inisialisasi controller
  final RekamMedisController controller = Get.put(RekamMedisController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Daftar Rekam Medis"),
        backgroundColor: Colors.blue.shade700,
        foregroundColor: Colors.white,
      ),
      // Tombol Tambah Data Rekam Medis
      floatingActionButton: FloatingActionButton(
        onPressed: () => Get.to(() => RekamMedisFormView()),
        backgroundColor: Colors.blue,
        child: const Icon(Icons.add, color: Colors.white),
      ),
      body: Column(
        children: [
          Expanded(
            child: Obx(() {
              // Tampilkan pesan jika data kosong
              if (controller.rekamMedisList.isEmpty) {
                return const Center(
                  child: Text("Data rekam medis tidak ditemukan."),
                );
              }

              return ListView.builder(
                padding: const EdgeInsets.all(10),
                itemCount: controller.rekamMedisList.length,
                itemBuilder: (context, index) {
                  final rm = controller.rekamMedisList[index];
                  return Card(
                    elevation: 3,
                    margin: const EdgeInsets.only(bottom: 10),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Padding(
                      padding: const EdgeInsets.all(12.0),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          // Baris Atas: ID Penyakit & Tanggal
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text(
                                "Penyakit: ${rm.id_penyakit}",
                                style: const TextStyle(
                                  fontSize: 16,
                                  fontWeight: FontWeight.bold,
                                  color: Colors.blue,
                                ),
                              ),
                              Text(
                                rm.tanggal_rekam,
                                style: TextStyle(color: Colors.grey.shade600),
                              ),
                            ],
                          ),
                          const Divider(),
                          
                          // Detail Kondisi dan Obat
                          Text("Kondisi User: ${rm.kondisi_user}"),
                          Text("ID Obat: ${rm.id_obat}"),
                          const SizedBox(height: 5),
                          
                          // Info User
                          Text(
                            "User ID: ${rm.id_user}",
                            style: const TextStyle(fontSize: 12, color: Colors.grey),
                          ),
                          
                          const SizedBox(height: 10),
                          
                          // Tombol Aksi (Edit & Hapus)
                          Row(
                            mainAxisAlignment: MainAxisAlignment.end,
                            children: [
                              // Tombol Edit
                              IconButton(
                                icon: const Icon(Icons.edit, color: Colors.orange),
                                onPressed: () => Get.to(() => RekamMedisFormView(rekamMedis: rm)),
                              ),
                              // Tombol Hapus
                              IconButton(
                                icon: const Icon(Icons.delete, color: Colors.red),
                                onPressed: () {
                                  Get.defaultDialog(
                                    title: "Hapus Rekam Medis",
                                    middleText: "Hapus data rekam medis ID: ${rm.idrekam}?",
                                    textConfirm: "Ya",
                                    textCancel: "Tidak",
                                    confirmTextColor: Colors.white,
                                    onConfirm: () {
                                      controller.deleteRekamMedis(rm.idrekam);
                                      Get.back();
                                    },
                                  );
                                },
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  );
                },
              );
            }),
          ),
        ],
      ),
    );
  }
}