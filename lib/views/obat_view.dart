import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/obat_controller.dart';
import 'obat_form_view.dart'; // Import form untuk tambah dan edit

class ObatView extends StatelessWidget {
  ObatView({super.key});

  // Inisialisasi controller
  final ObatController controller = Get.put(ObatController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Daftar Tanaman Obat"),
        backgroundColor: Colors.green.shade700,
        foregroundColor: Colors.white,
      ),
      // Tombol Tambah Data
      floatingActionButton: FloatingActionButton(
        onPressed: () => Get.to(() => ObatFormView()),
        backgroundColor: Colors.green,
        child: const Icon(Icons.add, color: Colors.white),
      ),
      body: Column(
        children: [
          Expanded(
            child: Obx(() {
              // Tampilkan loading jika list kosong (opsional)
              if (controller.obatList.isEmpty) {
                return const Center(
                  child: Text("Data obat tidak ditemukan."),
                );
              }

              return ListView.builder(
                padding: const EdgeInsets.all(10),
                itemCount: controller.obatList.length,
                itemBuilder: (context, index) {
                  final obat = controller.obatList[index];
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
                          // Menampilkan Nama Tanaman
                          Text(
                            obat.namatanaman,
                            style: const TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                              color: Colors.green,
                            ),
                          ),
                          const Divider(),
                          // Menampilkan Khasiat dan Kandungan
                          Text("Khasiat: ${obat.khasiattanaman}"),
                          Text("Kandungan: ${obat.kandungan_zat}"),
                          const SizedBox(height: 5),
                          // Menampilkan Tekanan Darah dan Berat Badan
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text("Tekanan Darah: ${obat.tekanan_darah} mmHg"),
                              Text("BB: ${obat.berat_badan} kg"),
                            ],
                          ),
                          const SizedBox(height: 10),
                          // Barisan Tombol Aksi
                          Row(
                            mainAxisAlignment: MainAxisAlignment.end,
                            children: [
                              // Tombol Edit
                              IconButton(
                                icon: const Icon(Icons.edit, color: Colors.blue),
                                onPressed: () => Get.to(() => ObatFormView(obat: obat)),
                              ),
                              // Tombol Hapus
                              IconButton(
                                icon: const Icon(Icons.delete, color: Colors.red),
                                onPressed: () {
                                  // Konfirmasi hapus
                                  Get.defaultDialog(
                                    title: "Hapus Data",
                                    middleText: "Apakah Anda yakin ingin menghapus ${obat.namatanaman}?",
                                    textConfirm: "Ya",
                                    textCancel: "Tidak",
                                    confirmTextColor: Colors.white,
                                    onConfirm: () {
                                      controller.deleteObat(obat.id_obat!);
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