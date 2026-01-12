// ignore_for_file: use_build_context_synchronously

import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:habit_wallet_lite/core/network/connectivity_service.dart';
import 'package:habit_wallet_lite/l10n/app_localizations.dart';
import 'package:habit_wallet_lite/main.dart';
import 'package:habit_wallet_lite/presentation/summary/widgets/monthly_summary_page.dart';
import 'package:habit_wallet_lite/presentation/transactions/bloc/add_edit_transaction_page.dart';
import 'package:habit_wallet_lite/presentation/transactions/bloc/summary_bloc.dart';
import 'package:habit_wallet_lite/presentation/transactions/bloc/summary_event.dart';
import 'package:habit_wallet_lite/presentation/transactions/bloc/transaction_event.dart';
import 'bloc/transaction_bloc.dart';

import 'bloc/transaction_state.dart';
import '../../domain/entities/transaction_entity.dart';

class TransactionListPage extends StatefulWidget {
  const TransactionListPage({super.key});

  @override
  State<TransactionListPage> createState() => _TransactionListPageState();
}

class _TransactionListPageState extends State<TransactionListPage> {

  late final StreamSubscription<bool> _netSub;

@override
void initState() {
  super.initState();

  final networkInfo = context.read<NetworkInfo>();

_netSub = networkInfo.onStatusChange.listen((isOnline) {
  setState(() {
    _isOnline = isOnline;
  });

  
  if (isOnline && _wasOffline) {
    _wasOffline = false;

    Future.delayed(const Duration(milliseconds: 500), () {
      if (mounted) {
        context.read<TransactionBloc>().add(SyncTransactions());
      }
    });
  }

  if (!isOnline) {
    _wasOffline = true;
  }
});

}



  @override
  void dispose() {
    _netSub.cancel();
    super.dispose();
  }


bool _isOnline = false;
bool _wasOffline = true;

  @override
  Widget build(BuildContext context) {
    return BlocListener<TransactionBloc, TransactionState>(
      listener: (context, state) {
        if (state is TransactionSyncing && _isOnline) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
              content: Text('Syncing in progress...'),
              duration: Duration(seconds: 2),
            ),
          );
        }

  //       if(state is TransactionLoaded) {
  //           for (final tx in state.transactions) {
  //   debugPrint('UI TX → ${tx.id} editedLocally=${tx.editedLocally}');
  // }
  //       }

           if (state is TransactionError) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text(state.message)),
          );
        }
      
      },
      child: _buildScaffold(context),
    );
  }

  Scaffold _buildScaffold(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
      title: Text(AppLocalizations.of(context)!.transactions),
      actions: [
    IconButton(
      icon:  Icon(Icons.bar_chart),
      tooltip: AppLocalizations.of(context)!.monthlySummary,
      onPressed: () {
        final state = context.read<TransactionBloc>().state;
    
        if (state is TransactionLoaded) {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (_) => BlocProvider(
                create: (_) => SummaryBloc(state.transactions)
                  ..add(LoadMonthlySummary(DateTime(2023, 7))),
                child: const MonthlySummaryPage(),
              ),
            ),
          );
        }
      },
    ),
    
      PopupMenuButton<Locale>(
      icon:  Icon(Icons.language),
      tooltip: 'Change language',
      onSelected: (locale) {
        MyApp.setLocale(context, locale);
      },
      itemBuilder: (_) =>  [
        PopupMenuItem(
          value: Locale('en'),
          child: Text('English'),
        ),
        PopupMenuItem(
          value: Locale('ta'),
          child: Text('தமிழ்'),
        ),
      ],
    ),
   BlocBuilder<TransactionBloc, TransactionState>(
      builder: (context, state) {
        // Hide completely when offline
        if (!_isOnline) {
          return const SizedBox();
        }

        // Show loader when syncing
        if (state is TransactionSyncing) {
          return const Padding(
            padding: EdgeInsets.all(12),
            child: SizedBox(
              width: 20,
              height: 20,
              child: CircularProgressIndicator(strokeWidth: 2),
            ),
          );
        }

        // // Show sync button only if unsynced data exists
        // if (state is TransactionLoaded && state.hasUnsynced) {
        //   return IconButton(
        //     icon: const Icon(Icons.sync),
        //     tooltip: 'Sync now',
        //     onPressed: () {
        //       context.read<TransactionBloc>().add(SyncTransactions());
        //     },
        //   );
        // }

        //Otherwise nothing
        return const SizedBox();
      },
    ),
    
      ],
    ),
    
      body: BlocBuilder<TransactionBloc, TransactionState>(
        builder: (context, state) {
          if (state is TransactionLoading) {
            return const Center(child: CircularProgressIndicator());
          }
    
          if (state is TransactionLoaded) {
             if (state.transactions.isEmpty) {
        return const Center(
          child: Text(
            'No transactions yet.\nTap + to add one.',
            textAlign: TextAlign.center,
          ),
        );
      }
            return _buildList(state.transactions);
          }
    
         if (state is TransactionError) {
      return Center(
    child: Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(state.message),
        ElevatedButton(
          onPressed: () {
            context.read<TransactionBloc>().add(LoadTransactions());
          },
          child: const Text('Retry'),
        ),
      ],
    ),
      );
    }
    
    
          return const SizedBox.shrink();
        },
      ),
          floatingActionButton: FloatingActionButton(
             tooltip: AppLocalizations.of(context)!.addTransaction,
      child: const Icon(Icons.add),
      onPressed: () {
       Navigator.push(
      context,
      MaterialPageRoute(
    builder: (_) => BlocProvider.value(
      value: context.read<TransactionBloc>(),
      child: const AddEditTransactionPage(),
    ),
      ),
    );
    
      },
    ),
    );
  }

  Widget _buildList(List<TransactionEntity> transactions) {
    return ListView.builder(
        itemCount: transactions.length,
        itemBuilder: (context, index) {
          final tx = transactions[index];
      
          return Semantics(
              label:
                      '${tx.category}, amount ${tx.amount} rupees. ${tx.narration}',
               button: true,

            child: ListTile(
              // leading: Icon(
              //   tx.amount < 0 ? Icons.arrow_upward : Icons.arrow_downward,
              //   color: tx.amount < 0 ? Colors.red : Colors.green,
              // ),
            title: Row(
  children: [
    Text(tx.category),
    if (tx.editedLocally)
      const Padding(
        padding: EdgeInsets.only(left: 6),
        child: Chip(
          label: Text(
            'Edited locally',
            style: TextStyle(fontSize: 10),
          ),
        ),
      ),
  ],
),

              subtitle: Text(tx.narration),
              trailing: Text('₹${tx.amount}'),
            
              onTap: () {
               Navigator.push(
  context,
  MaterialPageRoute(
    builder: (_) => BlocProvider.value(
      value: context.read<TransactionBloc>(),
      child: AddEditTransactionPage(transaction: tx),
    ),
  ),
);


                  },
                  
            ),
          );
      
          
        },
      
        
      );
  

    
  }
}
