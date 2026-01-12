import 'package:hive/hive.dart';

part 'transaction_hive_model.g.dart';

@HiveType(typeId: 1)
class TransactionHiveModel extends HiveObject {
  @HiveField(0)
  String id;

  @HiveField(1)
  double amount;

  @HiveField(2)
  String category;

  @HiveField(3)
  String narration;

  @HiveField(4)
  DateTime date;

  @HiveField(5)
  DateTime updatedAt;

  @HiveField(6)
  bool editedLocally;
 

  TransactionHiveModel({
    required this.id,
    required this.amount,
    required this.category,
    required this.narration,
    required this.date,
    required this.updatedAt,
    required this.editedLocally,
  });
}
