import '../entities/transaction_entity.dart';
import '../entities/monthly_summary.dart';

MonthlySummary calculateMonthlySummary(
  List<TransactionEntity> transactions,
  DateTime month,
) {
  double income = 0;
  double expense = 0;
  final Map<String, double> categoryTotals = {};

  for (final tx in transactions) {
    if (tx.date.year == month.year &&
        tx.date.month == month.month) {
      if (tx.amount > 0) {
        income += tx.amount;
      } else {
        expense += tx.amount.abs();
        categoryTotals[tx.category] =
            (categoryTotals[tx.category] ?? 0) +
                tx.amount.abs();
      }
    }
  }

  return MonthlySummary(
    income: income,
    expense: expense,
    categoryTotals: categoryTotals,
  );
}
