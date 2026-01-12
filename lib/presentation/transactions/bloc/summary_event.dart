abstract class SummaryEvent {}

class LoadMonthlySummary extends SummaryEvent {
  final DateTime month;

  LoadMonthlySummary(this.month);
}
