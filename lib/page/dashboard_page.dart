import 'package:flutter/material.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:skill_test_maganghub/models/model_transaksi.dart';
import 'package:skill_test_maganghub/page/list_transaksi_page.dart';
import 'package:skill_test_maganghub/controller/dashboard_controller.dart';

class DashboardPage extends StatefulWidget {
  const DashboardPage({super.key});

  @override
  State<DashboardPage> createState() => _DashboardPageState();
}

class _DashboardPageState extends State<DashboardPage> {
  late DashboardController _controller;

  @override
  void initState() {
    super.initState();
    final box = Hive.box<TransactionModel>('transactions');
    _controller = DashboardController(box);
  }

  @override
  Widget build(BuildContext context) {
    final box = Hive.box<TransactionModel>('transactions');

    return Scaffold(
      appBar: AppBar(
        title: const Text("Ringkasan Keuangan"),
        backgroundColor: Colors.green,
      ),
      body: ValueListenableBuilder(
        valueListenable: box.listenable(),
        builder: (context, Box<TransactionModel> items, _) {
          final pemasukan = _controller.getTotalPemasukan();
          final pengeluaran = _controller.getTotalPengeluaran();
          final selisih = _controller.getSelisih();

          return Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              children: [
                summaryCard("Total Pemasukan", pemasukan, Colors.green),
                summaryCard("Total Pengeluaran", pengeluaran, Colors.red),
                summaryCard("Selisih", selisih, Colors.blue),

                const SizedBox(height: 20),

                ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.green,
                    minimumSize: const Size(double.infinity, 50),
                  ),
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => const ListtransaksiPage(),
                      ),
                    );
                  },
                  child: const Text("Lihat / Tambah Transaksi"),
                ),
              ],
            ),
          );
        },
      ),
    );
  }

  Widget summaryCard(String title, int amount, Color color) {
    return Card(
      elevation: 3,
      margin: const EdgeInsets.only(bottom: 12),
      child: ListTile(
        leading: Icon(Icons.wallet, color: color, size: 40),
        title: Text(title, style: const TextStyle(fontSize: 18)),
        subtitle: Text(
          _controller.formatCurrency(amount),
          style: TextStyle(
            fontSize: 22,
            fontWeight: FontWeight.bold,
            color: color,
          ),
        ),
      ),
    );
  }
}
