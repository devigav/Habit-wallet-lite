import 'package:habit_wallet_lite/domain/entities/transaction_entity.dart';

class TransactionRemoteApi {
  // Mock server memory
  final Map<String, TransactionEntity> _serverDb = {};

  Future<List<TransactionEntity>> fetchAll() async {
    await Future.delayed(const Duration(seconds: 1));
    return _serverDb.values.toList();
  }

  Future<void> upsert(TransactionEntity tx) async {
    await Future.delayed(const Duration(milliseconds: 500));
    _serverDb[tx.id] = tx;
  }
}
