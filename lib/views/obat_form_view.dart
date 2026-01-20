import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/obat_controller.dart';
import '../models/obat.dart';

class ObatFormView extends StatefulWidget {
  final Obat? obat; // Jika ada data, berarti mode Edit. Jika null, berarti mode Tambah.
  const ObatFormView({super.key, this.obat});

  @override
  State<ObatFormView> createState() => _ObatFormViewState();
}

class _ObatFormViewState extends State<ObatFormView> {
  final ObatController controller = Get.find<ObatController>();
  
  // Inisialisasi controller input
  final namaController = TextEditingController();
  final khasiatController = TextEditingController();
  final kandunganController = TextEditingController();
  final tekananController = TextEditingController();
  final beratController = TextEditingController();

  @override
  void initState() {
    super.initState();
    // Jika mode edit, isi form dengan data yang sudah ada
    if (widget.obat != null) {
      namaController.text = widget.obat!.namatanaman;
      khasiatController.text = widget.obat!.khasiattanaman;
      kandunganController.text = widget.obat!.kandungan_zat;
      tekananController.text = widget.obat!.tekanan_darah.toString();
      beratController.text = widget.obat!.berat_badan.toString();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.obat == null ? "Tambah Tanaman" : "Edit Tanaman"),
        backgroundColor: Colors.green,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: SingleChildScrollView(
          child: Column(
            children: [
              customTextField(namaController, "Nama Tanaman Obat"),
              customTextField(khasiatController, "Khasiat Tanaman"),
              customTextField(kandunganController, "Kandungan Zat"),
              customTextField(tekananController, "Tekanan Darah (Angka)", isNumber: true),
              customTextField(beratController, "Berat Badan (Angka)", isNumber: true),
              const SizedBox(height: 30),
              SizedBox(
                width: double.infinity,
                height: 50,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(backgroundColor: Colors.green),
                  onPressed: () {
                    // Validasi sederhana
                    if (namaController.text.isEmpty || tekananController.text.isEmpty) {
                      Get.snackbar("Peringatan", "Nama dan data angka wajib diisi");
                      return;
                    }

                    // Bungkus data ke dalam Model Obat
                    final dataBaru = Obat(
                      id_obat: widget.obat?.id_obat,
                      namatanaman: namaController.text,
                      khasiattanaman: khasiatController.text,
                      kandungan_zat: kandunganController.text,
                      tekanan_darah: int.parse(tekananController.text),
                      berat_badan: int.parse(beratController.text),
                      foto: widget.obat?.foto ?? "" 
                    );

                    if (widget.obat == null) {
                      controller.addObat(dataBaru); // Simpan Baru
                    } else {
                      controller.updateObat(widget.obat!.id_obat!, dataBaru); // Update
                    }
                    
                    Get.back(); // Kembali ke halaman list
                  },
                  child: const Text("SIMPAN DATA", style: TextStyle(color: Colors.white)),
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
          border: const OutlineInputBorder(),
          focusedBorder: const OutlineInputBorder(borderSide: BorderSide(color: Colors.green)),
        ),
      ),
    );
  }
}