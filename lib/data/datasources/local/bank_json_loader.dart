import 'dart:convert';
import 'package:flutter/services.dart';

class BankJsonLoader {
  Future<List<Map<String, dynamic>>> loadTransactions() async {
    final jsonStr = await rootBundle.loadString(
      'assets/mock/data.json',
    );

    final Map<String, dynamic> decoded = json.decode(jsonStr);

    final List transactions = decoded.values
        .first[0]['decrypted_data']['Account']['Transactions']
            ['Transaction'];

    return transactions.cast<Map<String, dynamic>>();
  }
}
