import '../../../domain/entities/transaction_entity.dart';
import 'api_transaction_model.dart';

extension ApiTransactionMapper on ApiTransactionModel {
  TransactionEntity toEntity() {
    final parsedAmount = double.tryParse(amount) ?? 0.0;
  final parsedDate = DateTime.parse(transactionTimestamp);
  
    return TransactionEntity(
      id: transactionTimestamp,
      amount: type == 'DEBIT' ? -parsedAmount : parsedAmount,
      category: _inferCategory(narration),
      date: DateTime.parse(transactionTimestamp),
      narration: narration,
         updatedAt: parsedDate,
      editedLocally: false,
     
    );
  }
}

String _inferCategory(String narration) {
  final text = narration.toLowerCase();

  if (text.contains('salary')) return 'Salary';
  if (text.contains('rent')) return 'Rent';
  if (text.contains('electricity')) return 'Bills';
  if (text.contains('petroleum')) return 'Travel';
  if (text.contains('bharatpe')) return 'Food';

  return 'Other';
}
