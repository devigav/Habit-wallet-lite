import 'package:flutter_test/flutter_test.dart';
import 'package:habit_wallet_lite/domain/entities/transaction_entity.dart';
import 'package:habit_wallet_lite/domain/usecases/calculate_monthly_summary.dart';

void main() {
  test('calculates income and expense correctly', () {
    final txs = [
      TransactionEntity(
        id: '1',
        amount: 30000,
        category: 'Salary',
        narration: '',
        date: DateTime(2023, 7, 1),
        updatedAt: DateTime.now(),
        editedLocally: false,
      ),
      TransactionEntity(
        id: '2',
        amount: -500,
        category: 'Food',
        narration: '',
        date: DateTime(2023, 7, 2),
        updatedAt: DateTime.now(),
        editedLocally: false,
      ),
    ];

    final summary =
        calculateMonthlySummary(txs, DateTime(2023, 7));

    expect(summary.income, 30000);
    expect(summary.expense, 500);
    expect(summary.categoryTotals['Food'], 500);
  });
}
