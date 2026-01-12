class ApiTransactionModel {
  final String type;
  final String mode;
  final String amount;
  final String transactionTimestamp;
  final String narration;
 

  ApiTransactionModel({
    required this.type,
    required this.mode,
    required this.amount,
    required this.transactionTimestamp,
    required this.narration,
   
  });

  factory ApiTransactionModel.fromJson(Map<String, dynamic> json) {
    return ApiTransactionModel(
      type: json['type'],
      mode: json['mode'],
      amount: json['amount'],
      transactionTimestamp: json['transactionTimestamp'],
      narration: json['narration'],
    );
  }
}
