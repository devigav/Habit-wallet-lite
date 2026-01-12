import '../entities/transaction_entity.dart';

bool shouldNotifyToday(List<TransactionEntity> txs) {
  final today = DateTime.now();

  return !txs.any(
    (t) =>
        t.date.year == today.year &&
        t.date.month == today.month &&
        t.date.day == today.day,
  );
}
