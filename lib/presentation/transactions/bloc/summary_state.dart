import 'package:habit_wallet_lite/domain/entities/monthly_summary.dart';

abstract class SummaryState {}

class SummaryLoading extends SummaryState {}

class SummaryLoaded extends SummaryState {
  final MonthlySummary summary;

  SummaryLoaded(this.summary);
}

class SummaryError extends SummaryState {
  final String message;

  SummaryError(this.message);
}
