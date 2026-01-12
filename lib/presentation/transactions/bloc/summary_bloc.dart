import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:habit_wallet_lite/domain/entities/transaction_entity.dart';
import 'package:habit_wallet_lite/domain/usecases/calculate_monthly_summary.dart';


import 'summary_event.dart';
import 'summary_state.dart';

class SummaryBloc extends Bloc<SummaryEvent, SummaryState> {
  final List<TransactionEntity> allTransactions;

  SummaryBloc(this.allTransactions) : super(SummaryLoading()) {
    on<LoadMonthlySummary>((event, emit) {
      try {
        final summary =
            calculateMonthlySummary(allTransactions, event.month);
        emit(SummaryLoaded(summary));
      } catch (e) {
        emit(SummaryError('Failed to load summary'));
      }
    });
  }
}
