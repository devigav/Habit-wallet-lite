class MonthlySummary {
  final double income;
  final double expense;
  final Map<String, double> categoryTotals;

  MonthlySummary({
    required this.income,
    required this.expense,
    required this.categoryTotals,
  });
}
