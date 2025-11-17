import 'package:hive/hive.dart';
import 'package:skill_test_maganghub/models/model_transaksi.dart';

class DashboardController {
  final Box<TransactionModel> box;

  DashboardController(this.box);

  int getTotalPemasukan() {
    return box.values
        .where((e) => e.isIncome)
        .fold(0, (sum, item) => sum + item.amount);
  }

  int getTotalPengeluaran() {
    return box.values
        .where((e) => !e.isIncome)
        .fold(0, (sum, item) => sum + item.amount);
  }

  int getSelisih() {
    return getTotalPemasukan() - getTotalPengeluaran();
  }

  String formatCurrency(int amount) {
    final formatted = amount.toString().replaceAllMapped(
      RegExp(r'(\d{1,3})(?=(\d{3})+(?!\d))'),
      (m) => '${m[1]}.',
    );
    return 'Rp$formatted';
  }
}
