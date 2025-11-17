import 'package:hive/hive.dart';

part 'model_transaksi.g.dart';

@HiveType(typeId: 1)
class TransactionModel {
  @HiveField(0)
  final String id;

  @HiveField(1)
  final String title;

  @HiveField(2)
  final int amount;

  @HiveField(3)
  final DateTime date;

  @HiveField(4)
  final bool isIncome;

  @HiveField(5)
  final String? imagePath;

  @HiveField(6)
  final String? description;

  TransactionModel({
    required this.id,
    required this.title,
    required this.amount,
    required this.date,
    required this.isIncome,
    this.imagePath,
    this.description,
  });
}
