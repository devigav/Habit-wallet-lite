class TransactionEntity {
  final String id;
  final double amount;
  final String category;
  final String narration;
  final DateTime date;
  final DateTime updatedAt;
  final bool editedLocally;

  TransactionEntity({
    required this.id,
    required this.amount,
    required this.category,
    required this.narration,
    required this.date,
    required this.updatedAt,
    required this.editedLocally,
  });

  TransactionEntity copyWith({
    String? id,
    double? amount,
    String? category,
    String? narration,
    DateTime? date,
    DateTime? updatedAt,
    bool? editedLocally,
  }) {
    return TransactionEntity(
      id: id ?? this.id,
      amount: amount ?? this.amount,
      category: category ?? this.category,
      narration: narration ?? this.narration,
      date: date ?? this.date,
      updatedAt: updatedAt ?? this.updatedAt,
      editedLocally: editedLocally ?? this.editedLocally,
    );
  }
}
