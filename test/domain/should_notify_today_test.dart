import 'package:flutter_test/flutter_test.dart';
import 'package:habit_wallet_lite/domain/entities/transaction_entity.dart';
import 'package:habit_wallet_lite/domain/usecases/should_notify_today.dart';

void main() {
  test('returns true if no transaction today', () {
    final txs = [
      TransactionEntity(
        id: '1',
        amount: 100,
        category: 'Food',
        narration: '',
        date: DateTime(2023, 7, 1),
        updatedAt: DateTime.now(),
        editedLocally: false,
      ),
    ];

    expect(shouldNotifyToday(txs), true);
  });
}
