import 'dart:io';
import 'package:flutter/material.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:skill_test_maganghub/models/model_transaksi.dart';
import 'package:skill_test_maganghub/controller/form_transaksi_controller.dart';

class FormTransaksiPage extends StatefulWidget {
  final int? index;
  final TransactionModel? existingData;

  const FormTransaksiPage({super.key, this.index, this.existingData});

  @override
  State<FormTransaksiPage> createState() => _FormTransaksiPageState();
}

class _FormTransaksiPageState extends State<FormTransaksiPage> {
  final titleC = TextEditingController();
  final amountC = TextEditingController();
  final descriptionC = TextEditingController();

  late FormTransaksiController _controller;
  bool isIncome = true;
  File? selectedImage;

  String? titleError;
  String? amountError;
  String? descriptionError;

  @override
  void initState() {
    super.initState();
    final box = Hive.box<TransactionModel>('transactions');
    _controller = FormTransaksiController(box);

    if (widget.existingData != null) {
      titleC.text = widget.existingData!.title;
      amountC.text = widget.existingData!.amount.toString();
      descriptionC.text = widget.existingData!.description ?? '';
      isIncome = widget.existingData!.isIncome;

      if (widget.existingData!.imagePath != null) {
        selectedImage = File(widget.existingData!.imagePath!);
      }
    }
  }

  @override
  void dispose() {
    titleC.dispose();
    amountC.dispose();
    descriptionC.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          widget.index == null ? "Tambah Transaksi" : "Edit Transaksi",
        ),
        backgroundColor: Colors.green,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: ListView(
          children: [
            TextField(
              controller: titleC,
              onChanged: (_) => setState(() => titleError = null),
              decoration: InputDecoration(
                labelText: "Judul",
                border: const OutlineInputBorder(),
                errorText: titleError,
              ),
            ),
            const SizedBox(height: 12),
            TextField(
              controller: amountC,
              keyboardType: TextInputType.number,
              onChanged: (_) => setState(() => amountError = null),
              decoration: InputDecoration(
                labelText: "Nominal (Rp)",
                border: const OutlineInputBorder(),
                errorText: amountError,
              ),
            ),
            const SizedBox(height: 12),
            TextField(
              controller: descriptionC,
              maxLines: 3,
              onChanged: (_) => setState(() => descriptionError = null),
              decoration: InputDecoration(
                labelText: "Deskripsi",
                border: const OutlineInputBorder(),
                errorText: descriptionError,
              ),
            ),
            const SizedBox(height: 12),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  "Tipe Transaksi",
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                ),
                Row(
                  children: [
                    Expanded(
                      child: RadioListTile<bool>(
                        title: const Text(
                          "Pemasukan",
                          style: TextStyle(fontSize: 14),
                        ),
                        value: true,
                        groupValue: isIncome,
                        onChanged: (value) {
                          if (value != null) {
                            setState(() => isIncome = value);
                          }
                        },
                      ),
                    ),
                    Expanded(
                      child: RadioListTile<bool>(
                        title: const Text(
                          "Pengeluaran",
                          style: TextStyle(fontSize: 14),
                        ),
                        value: false,
                        groupValue: isIncome,
                        onChanged: (value) {
                          if (value != null) {
                            setState(() => isIncome = value);
                          }
                        },
                      ),
                    ),
                  ],
                ),
              ],
            ),
            const SizedBox(height: 12),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  "Lampiran Nota (opsional)",
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 8),
                selectedImage != null && selectedImage!.existsSync()
                    ? Image.file(selectedImage!, height: 150, fit: BoxFit.cover)
                    : Container(
                        height: 150,
                        width: double.infinity,
                        color: Colors.grey.shade200,
                        child: const Center(child: Text("Belum ada gambar")),
                      ),
                const SizedBox(height: 8),
                ElevatedButton.icon(
                  onPressed: _pickImageHandler,
                  icon: const Icon(Icons.camera_alt),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.green,
                  ),
                  label: const Text("Unggah Gambar"),
                ),
                const SizedBox(height: 12),
                ElevatedButton(
                  onPressed: _saveTransactionHandler,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.green,
                    minimumSize: const Size(double.infinity, 50),
                  ),
                  child: Text(
                    widget.index == null
                        ? "Simpan Transaksi"
                        : "Update Transaksi",
                  ),
                ),
              ],
            ),
            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }

  Future<void> _pickImageHandler() async {
    final image = await _controller.pickImage();
    if (image != null) {
      setState(() {
        selectedImage = image;
      });
    }
  }

  Future<void> _saveTransactionHandler() async {
    final title = titleC.text.trim();
    final amountText = amountC.text.trim();
    final description = descriptionC.text.trim();

    titleError = _controller.validateTitle(title);
    amountError = _controller.validateAmount(amountText);
    descriptionError = _controller.validateDescription(description);

    setState(() {});

    if (titleError != null || amountError != null || descriptionError != null) {
      return;
    }

    final amount = int.parse(amountText);

    final success = await _controller.saveTransaction(
      title: title,
      amount: amount,
      isIncome: isIncome,
      imagePath: selectedImage,
      date: widget.existingData?.date ?? DateTime.now(),
      existingId: widget.existingData?.id,
      index: widget.index,
      description: description.isEmpty ? null : description,
    );

    if (success) {
      Navigator.pop(context);
    } else {
      _showErrorSnackBar("Gagal menyimpan transaksi");
    }
  }

  void _showErrorSnackBar(String message) {
    ScaffoldMessenger.of(
      context,
    ).showSnackBar(SnackBar(content: Text(message)));
  }
}
