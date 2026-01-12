import 'package:flutter/material.dart';
import 'package:habit_wallet_lite/data/datasources/local/bank_json_loader.dart';
import 'package:habit_wallet_lite/data/datasources/transaction_remote_api.dart';
import 'package:hive/hive.dart';
import '../../domain/entities/transaction_entity.dart';
import '../models/local/transaction_hive_model.dart';

class TransactionRepository {
  static const boxName = 'transactions';

    final TransactionRemoteApi remoteApi;

     TransactionRepository({required this.remoteApi});

  // Future<Box<TransactionHiveModel>> _openBox() async {
  //   return await Hive.openBox<TransactionHiveModel>(boxName);
  // }

  Future<Box<TransactionHiveModel>> _openBox() async {
  if (!Hive.isBoxOpen(boxName)) {
    return await Hive.openBox<TransactionHiveModel>(boxName);
  }
  return Hive.box<TransactionHiveModel>(boxName);
}


  Future<List<TransactionEntity>> loadTransactions() async {
  final box = await _openBox();

  
  if (box.isEmpty) {
    await seedIfEmpty();
  }

  return box.values.map(_toEntity).toList();
}


  Future<void> addTransaction(TransactionEntity entity) async {
    debugPrint('REPO SAVE → editedLocally = ${entity.editedLocally}');
    final box = await _openBox();
    await box.put(entity.id, _toHive(entity));
  }

  Future<void> updateTransaction(TransactionEntity entity) async {
    final box = await _openBox();
    await box.put(entity.id, _toHive(entity));
  }

//   Future<void> syncWithServer() async {
//   final local = await loadTransactions();
//   final remote = await remoteApi.fetchAll();

//   final merged = await syncTransactions(
//     local: local,
//     remote: remote,
//   );

//   for (final tx in merged) {
//     await addTransaction(tx);
//     await remoteApi.upsert(tx);
//   }
// }

Future<void> syncWithServer() async {
  final local = await loadTransactions();

  
  final unsynced =
      local.where((tx) => tx.editedLocally == true).toList();

  if (unsynced.isEmpty) return;

 
  for (final tx in unsynced) {
    await remoteApi.upsert(tx);
  }

  
  for (final tx in unsynced) {
    final synced = tx.copyWith(
      editedLocally: false,
      updatedAt: DateTime.now(),
    );
    await updateTransaction(synced);
  }
}


Future<void> markAllSynced() async {
  final txs = await loadTransactions();

  for (final tx in txs) {
    if (tx.editedLocally) {
      await updateTransaction(
        tx.copyWith(editedLocally: false),
      );
    }
  }
}




Future<void> seedIfEmpty() async {
  final box = await _openBox();

  if (box.isNotEmpty) return;

  final loader = BankJsonLoader();
  final rawTxs = await loader.loadTransactions();

  for (final tx in rawTxs) {
    final amount =
        tx['type'] == 'DEBIT'
            ? -double.parse(tx['amount'])
            : double.parse(tx['amount']);

    final entity = TransactionEntity(
      id: DateTime.now().microsecondsSinceEpoch.toString(),
      amount: amount,
      category: _inferCategory(tx['narration']),
      narration: tx['narration'] ?? '',
      date: DateTime.parse(tx['transactionTimestamp']),
        updatedAt: DateTime.now(),
  editedLocally: false,
    );

    await box.put(entity.id, _toHive(entity));
  }
}


  TransactionHiveModel _toHive(TransactionEntity e) {
    return TransactionHiveModel(
      id: e.id,
      amount: e.amount,
      category: e.category,
      narration: e.narration,
      date: e.date,
      updatedAt: e.updatedAt,
      editedLocally: e.editedLocally
     
    );
  }

  TransactionEntity _toEntity(TransactionHiveModel h) {
    return TransactionEntity(
      id: h.id,
      amount: h.amount,
      category: h.category,
      narration: h.narration,
      date: h.date,
      updatedAt: h.updatedAt,
      editedLocally: h.editedLocally
     
    );
  }
}


String _inferCategory(String narration) {
  final text = narration.toLowerCase();

  if (text.contains('salary')) return 'Salary';
  if (text.contains('rent')) return 'Rent';
  if (text.contains('electric')) return 'Bills';
  if (text.contains('bharatpe')) return 'Food';
  if (text.contains('petroleum')) return 'Travel';

  return 'Other';
}

