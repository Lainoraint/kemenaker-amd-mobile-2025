import 'package:hive/hive.dart';
import 'package:skill_test_maganghub/models/model_transaksi.dart';

class ListTransaksiController {
  final Box<TransactionModel> box;

  ListTransaksiController(this.box);

  List<TransactionModel> getTransactions() {
    return box.values.toList();
  }

  TransactionModel? getTransactionAt(int index) {
    return box.getAt(index);
  }

  Future<void> deleteTransaction(int index) async {
    await box.deleteAt(index);
  }

  String formatCurrency(int amount) {
    final formatted = amount.toString().replaceAllMapped(
      RegExp(r'(\d{1,3})(?=(\d{3})+(?!\d))'),
      (m) => '${m[1]}.',
    );
    return 'Rp$formatted';
  }

  bool isEmpty() {
    return box.isEmpty;
  }

  int getTotalTransactions() {
    return box.length;
  }
}
