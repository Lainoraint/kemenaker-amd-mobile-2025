import 'package:hive/hive.dart';

part 'model_transaksi.g.dart';

@HiveType(typeId: 1)
class TransactionModel {
  @HiveField(0)
  String id;

  @HiveField(1)
  String title;

  @HiveField(2)
  int amount;

  @HiveField(3)
  DateTime date;

  @HiveField(4)
  bool isIncome;

  @HiveField(5)
  String? imagePath;

  TransactionModel({
    required this.id,
    required this.title,
    required this.amount,
    required this.date,
    required this.isIncome,
    this.imagePath,
  });
}
