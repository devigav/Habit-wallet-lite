import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:habit_wallet_lite/core/network/connectivity_service.dart';
import 'package:habit_wallet_lite/core/notifications/notification_service.dart';
import 'package:habit_wallet_lite/domain/entities/transaction_entity.dart';
import 'package:habit_wallet_lite/domain/usecases/should_notify_today.dart';
import 'transaction_event.dart';
import 'transaction_state.dart';
import '../../../data/repositories/transaction_repository.dart';

class TransactionBloc
    extends Bloc<TransactionEvent, TransactionState> {

  final TransactionRepository repository;
  final NetworkInfo networkInfo;
  TransactionBloc(this.repository, this.networkInfo,)
      : super(TransactionInitial()) {

    // on<LoadTransactions>((event, emit) async {
    //   emit(TransactionLoading());
    //   try {
        
    //     final transactions = await repository.loadTransactions();
        
    //     emit(TransactionLoaded(transactions));
    //   } catch (e) {
    //     emit(TransactionError('Failed to load transactions'));
    //   }
    // });

void _checkAndNotify(List<TransactionEntity> txs) {
  final now = DateTime.now();

  // Only after user interaction
  if (now.hour == 20 && txs.isNotEmpty) {
    if (shouldNotifyToday(txs)) {
      NotificationService.showReminder();
    }
  }
}



 on<LoadTransactions>((event, emit) async {
  emit(TransactionLoading());

  try {
    //await repository.seedIfEmpty();
    final txs = await repository.loadTransactions();
    emit(TransactionLoaded(txs));
    _checkAndNotify(txs);
  } catch (e, s) {
    debugPrint('LOAD ERROR: $e');
    debugPrint('STACK: $s');
    emit(TransactionError(e.toString()));
  }
});





// on<AddTransaction>((event, emit) async {
//   final localTx = event.transaction.copyWith(
//     editedLocally: false,
//     updatedAt: DateTime.now(),
//   );


//   await repository.addTransaction(localTx);

//   final localList = await repository.loadTransactions();

  
//   emit(TransactionLoaded(localList));


//   if (await networkInfo.isConnected) {
//     add(SyncTransactions());
//   }
// });

on<AddTransaction>((event, emit) async {
  final isOnline = await networkInfo.isConnected;
 debugPrint('BLOC RECEIVED → editedLocally = ${event.transaction.editedLocally}');
  // final localTx = event.transaction.copyWith(
  //   editedLocally: !isOnline, 
  //   updatedAt: DateTime.now(),
  // );

  await repository.addTransaction(event.transaction);

  final localList = await repository.loadTransactions();
  emit(TransactionLoaded(localList));
  _checkAndNotify(localList);

  if (isOnline) {
    add(SyncTransactions());
  }
});



// on<UpdateTransaction>((event, emit) async {
//   final localTx = event.transaction.copyWith(
//     editedLocally: false,
//     updatedAt: DateTime.now(),
//   );

//   await repository.updateTransaction(localTx);

 
//   final localList = await repository.loadTransactions();
//   emit(TransactionLoaded(localList));

 
//   if (await networkInfo.isConnected) {
//     add(SyncTransactions());
//   }
// });
on<UpdateTransaction>((event, emit) async {
  final isOnline = await networkInfo.isConnected;

  // final localTx = event.transaction.copyWith(
  //   editedLocally: !isOnline, 
  //   updatedAt: DateTime.now(),
  // );

  await repository.updateTransaction(event.transaction);

  final localList = await repository.loadTransactions();
  emit(TransactionLoaded(localList));
  _checkAndNotify(localList);

  if (isOnline) {
    add(SyncTransactions());
  }
});





// on<SyncTransactions>((event, emit) async {
//   if (!await networkInfo.isConnected) return;

//   emit(TransactionSyncing());

//   try {
//     await repository.syncWithServer();
//     final updated = await repository.loadTransactions();
//     emit(TransactionLoaded(updated));
//      _checkAndNotify(updated);
//   } catch (_) {
//     emit(TransactionError('Sync failed'));
//   }
// });



// on<SyncTransactions>((event, emit) async {
//   if (!await networkInfo.isConnected) return;

//   emit(TransactionSyncing());

//   try {
//     await repository.syncWithServer();

  
//     await repository.markAllSynced();

//     final updated = await repository.loadTransactions();
//     emit(TransactionLoaded(updated));
//     _checkAndNotify(updated);
//   } catch (_) {
//     emit(TransactionError('Sync failed'));
//   }
// });

// on<SyncTransactions>((event, emit) async {

//   if (!await networkInfo.isConnected) return;

//   final currentState = state;
//   if (currentState is! TransactionLoaded) return;

 
//   final unsynced =
//       currentState.transactions.where((t) => t.editedLocally).toList();

 
//   if (unsynced.isEmpty) return;

//   emit(TransactionSyncing());

//   try {
 
//     await repository.syncWithServer();

   
//     final updated = await repository.loadTransactions();

//     emit(TransactionLoaded(updated));
//     _checkAndNotify(updated);
//   } catch (e) {
//     emit(TransactionError('Sync failed'));
//   }
// });


on<SyncTransactions>((event, emit) async {
  if (!await networkInfo.isConnected) return;

  final currentState = state;
  if (currentState is! TransactionLoaded) return;

  final unsynced =
      currentState.transactions.where((t) => t.editedLocally).toList();

  if (unsynced.isEmpty) return;

  emit(TransactionSyncing());

  try {
    await repository.syncWithServer();
    final updated = await repository.loadTransactions();
    emit(TransactionLoaded(updated));
  } catch (_) {
    emit(TransactionError('Sync failed'));
  }
});






  }
}
