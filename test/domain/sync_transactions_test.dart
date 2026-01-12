import 'package:flutter_test/flutter_test.dart';
import 'package:habit_wallet_lite/domain/entities/transaction_entity.dart';
import 'package:habit_wallet_lite/domain/usecases/sync_transactions.dart';

void main() {
  test('local newer transaction overrides remote', () async {
    final local = [
      TransactionEntity(
        id: '1',
        amount: 100,
        category: 'Food',
        narration: '',
        date: DateTime.now(),
        updatedAt: DateTime(2023, 7, 10),
        editedLocally: true,
      ),
    ];

    final remote = [
      TransactionEntity(
        id: '1',
        amount: 50,
        category: 'Food',
        narration: '',
        date: DateTime.now(),
        updatedAt: DateTime(2023, 7, 1),
        editedLocally: false,
      ),
    ];

    final result =
        await syncTransactions(local: local, remote: remote);

    expect(result.first.amount, 100);
  });
}
