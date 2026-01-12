import 'dart:convert';
import 'package:flutter/services.dart';
import '../../models/api/api_transaction_model.dart';

class TransactionRemoteDataSource {
  Future<List<ApiTransactionModel>> fetchTransactions() async {
    final jsonString =
        await rootBundle.loadString('assets/mock/data.json');

    final decoded = jsonDecode(jsonString);

    final transactions = decoded.values.first[0]
        ['decrypted_data']['Account']['Transactions']['Transaction'];

    return (transactions as List)
        .map((e) => ApiTransactionModel.fromJson(e))
        .toList();
  }
}
