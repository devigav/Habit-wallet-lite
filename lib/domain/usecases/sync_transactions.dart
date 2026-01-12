import '../entities/transaction_entity.dart';

Future<List<TransactionEntity>> syncTransactions({
  required List<TransactionEntity> local,
  required List<TransactionEntity> remote,
}) async {
  final Map<String, TransactionEntity> result = {};

  for (final tx in remote) {
    result[tx.id] = tx;
  }

  for (final localTx in local) {
    final remoteTx = result[localTx.id];

    if (remoteTx == null ||
        localTx.updatedAt.isAfter(remoteTx.updatedAt)) {
      result[localTx.id] =
          localTx.copyWith(editedLocally: false);
    }
  }

  return result.values.toList();
}
