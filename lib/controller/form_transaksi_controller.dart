import 'dart:io';
import 'package:hive/hive.dart';
import 'package:image_picker/image_picker.dart';
import 'package:path_provider/path_provider.dart';
import 'package:skill_test_maganghub/models/model_transaksi.dart';

class FormTransaksiController {
  final Box<TransactionModel> box;

  FormTransaksiController(this.box);

  Future<File?> pickImage() async {
    final picker = ImagePicker();
    final XFile? photo = await picker.pickImage(source: ImageSource.gallery);

    if (photo == null) return null;

    final dir = await getApplicationDocumentsDirectory();
    final newPath = "${dir.path}/${DateTime.now().millisecondsSinceEpoch}.jpg";
    final File newImage = await File(photo.path).copy(newPath);

    return newImage;
  }

  String? validateTitle(String title) {
    if (title.isEmpty) {
      return "Judul wajib diisi";
    }
    return null;
  }

  String? validateAmount(String amountText) {
    if (amountText.isEmpty) {
      return "Nominal wajib diisi";
    }

    final amount = int.tryParse(amountText);
    if (amount == null) {
      return "Nominal harus berupa angka";
    }

    if (amount <= 0) {
      return "Nominal harus lebih dari 0";
    }

    return null;
  }

  String? validateDescription(String description) {
    if (description.isEmpty) {
      return "Deskripsi wajib diisi";
    }
    return null;
  }

  Future<bool> saveTransaction({
    required String title,
    required int amount,
    required bool isIncome,
    required File? imagePath,
    required DateTime date,
    required String? existingId,
    required int? index,
    required String? description,
  }) async {
    try {
      final data = TransactionModel(
        id: existingId ?? DateTime.now().millisecondsSinceEpoch.toString(),
        title: title,
        amount: amount,
        isIncome: isIncome,
        imagePath: imagePath?.path,
        date: date,
        description: description,
      );

      if (index == null) {
        await box.add(data);
      } else {
        await box.putAt(index, data);
      }

      return true;
    } catch (e) {
      return false;
    }
  }
}
