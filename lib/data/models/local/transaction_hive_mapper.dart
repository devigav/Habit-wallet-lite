import '../../../domain/entities/transaction_entity.dart';
import 'transaction_hive_model.dart';

extension HiveMapper on TransactionEntity {
  TransactionHiveModel toHive() {
    return TransactionHiveModel(
      id: id,
      amount: amount,
      category: category,
      date: date,
      narration: narration,
      updatedAt: updatedAt,
      editedLocally: editedLocally
    );
  }
}

extension EntityMapper on TransactionHiveModel {
  TransactionEntity toEntity() {
    return TransactionEntity(
      id: id,
      amount: amount,
      category: category,
      date: date,
      narration: narration,
      updatedAt: updatedAt,
      editedLocally: editedLocally
    );
  }
}
