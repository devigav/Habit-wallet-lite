import 'package:equatable/equatable.dart';
import 'package:habit_wallet_lite/domain/entities/transaction_entity.dart';

abstract class TransactionEvent extends Equatable {
  const TransactionEvent();

  @override
  List<Object?> get props => [];
}

class LoadTransactions extends TransactionEvent {}

class AddTransaction extends TransactionEvent {
  final TransactionEntity transaction;

  const AddTransaction(this.transaction);

  @override
  List<Object?> get props => [transaction];
}

class UpdateTransaction extends TransactionEvent {
  final TransactionEntity transaction;

  const UpdateTransaction(this.transaction);

  @override
  List<Object?> get props => [transaction];
}


class SyncTransactions extends TransactionEvent {}

