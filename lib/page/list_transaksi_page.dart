import 'dart:io';
import 'package:flutter/material.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:skill_test_maganghub/models/model_transaksi.dart';
import 'package:skill_test_maganghub/page/form_transaksi_page.dart';
import 'package:skill_test_maganghub/controller/list_transaksi_controller.dart';

class ListtransaksiPage extends StatefulWidget {
  const ListtransaksiPage({super.key});

  @override
  State<ListtransaksiPage> createState() => _ListtransaksiPageState();
}

class _ListtransaksiPageState extends State<ListtransaksiPage> {
  late ListTransaksiController _controller;

  @override
  void initState() {
    super.initState();
    final box = Hive.box<TransactionModel>('transactions');
    _controller = ListTransaksiController(box);
  }

  @override
  Widget build(BuildContext context) {
    final box = Hive.box<TransactionModel>('transactions');

    return Scaffold(
      appBar: AppBar(
        title: const Text("Daftar Transaksi"),
        backgroundColor: Colors.green,
      ),
      floatingActionButton: FloatingActionButton(
        backgroundColor: Colors.green,
        onPressed: _addTransactionHandler,
        child: const Icon(Icons.add),
      ),
      body: ValueListenableBuilder(
        valueListenable: box.listenable(),
        builder: (context, Box<TransactionModel> items, _) {
          if (_controller.isEmpty()) {
            return const Center(child: Text("Belum ada transaksi"));
          }

          return ListView.builder(
            itemCount: _controller.getTotalTransactions(),
            itemBuilder: (context, index) {
              final data = _controller.getTransactionAt(index)!;

              return ListTile(
                leading:
                    data.imagePath != null && File(data.imagePath!).existsSync()
                    ? Image.file(
                        File(data.imagePath!),
                        width: 50,
                        height: 50,
                        fit: BoxFit.cover,
                      )
                    : const Icon(Icons.receipt),
                title: Text(data.title),
                subtitle: Text(
                  "Rp ${_controller.formatCurrency(data.amount)}",
                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 14,
                  ),
                ),
                trailing: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    IconButton(
                      icon: const Icon(Icons.edit, color: Colors.blue),
                      onPressed: () => _editTransactionHandler(index, data),
                    ),

                    IconButton(
                      icon: const Icon(Icons.delete, color: Colors.red),
                      onPressed: () => _deleteTransactionHandler(index),
                    ),
                  ],
                ),
              );
            },
          );
        },
      ),
    );
  }

  Future<void> _addTransactionHandler() async {
    await Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => const FormTransaksiPage()),
    );
  }

  Future<void> _editTransactionHandler(int index, TransactionModel data) async {
    await Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => FormTransaksiPage(index: index, existingData: data),
      ),
    );
  }

  Future<void> _deleteTransactionHandler(int index) async {
    final confirm = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text("Hapus Transaksi"),
        content: const Text("Apakah Anda yakin ingin menghapus transaksi ini?"),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: const Text("Batal"),
          ),
          TextButton(
            onPressed: () => Navigator.pop(context, true),
            child: const Text("Hapus"),
          ),
        ],
      ),
    );

    if (confirm ?? false) {
      await _controller.deleteTransaction(index);
    }
  }
}
