import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:habit_wallet_lite/core/network/connectivity_service.dart';
import 'package:habit_wallet_lite/domain/entities/transaction_entity.dart';
import 'package:habit_wallet_lite/l10n/app_localizations.dart';
import 'package:habit_wallet_lite/presentation/transactions/bloc/transaction_bloc.dart';
import 'package:habit_wallet_lite/presentation/transactions/bloc/transaction_event.dart';
import 'package:uuid/uuid.dart';


class AddEditTransactionPage extends StatefulWidget {
  final TransactionEntity? transaction;

  const AddEditTransactionPage({super.key, this.transaction});

  @override
  State<AddEditTransactionPage> createState() =>
      _AddEditTransactionPageState();
}

class _AddEditTransactionPageState
    extends State<AddEditTransactionPage> {
  final _formKey = GlobalKey<FormState>();
  final _amountCtrl = TextEditingController();
  final _categoryCtrl = TextEditingController();
  final _noteCtrl = TextEditingController();

  @override
  void initState() {
    super.initState();
    final tx = widget.transaction;
    if (tx != null) {
      _amountCtrl.text = tx.amount.toString();
      _categoryCtrl.text = tx.category;
      _noteCtrl.text = tx.narration;
    }
  }

  void _save() {
    if (!_formKey.currentState!.validate()) return;
final isOnline = context.read<NetworkInfo>().isConnectedSync;
    final tx = TransactionEntity(
      id: widget.transaction?.id ?? const Uuid().v4(),
      amount: double.parse(_amountCtrl.text),
      category: _categoryCtrl.text,
      narration: _noteCtrl.text,
      date: DateTime.now(),
       updatedAt: DateTime.now(),
  editedLocally: true,
     
    );

    // final bloc = context.read<TransactionBloc>();

    // if (widget.transaction == null) {
    //   bloc.add(AddTransaction(tx));
    // } else {
    //   bloc.add(UpdateTransaction(tx));
    // }

    debugPrint('SAVE TX → editedLocally = ${tx.editedLocally}');

context.read<TransactionBloc>().add(
  widget.transaction == null
      ? AddTransaction(tx)
      : UpdateTransaction(tx),
);
    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.transaction == null
            ? AppLocalizations.of(context)!.addTransaction
            : AppLocalizations.of(context)!.editTransaction),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              TextFormField(
                controller: _amountCtrl,
                keyboardType: TextInputType.number,
                decoration: const InputDecoration(labelText: 'Amount'),
                validator: (v) =>
                    v == null || v.isEmpty ? 'Enter amount' : null,
              ),
              TextFormField(
                controller: _categoryCtrl,
                decoration:
                    const InputDecoration(labelText: 'Category'),
              ),
              TextFormField(
                controller: _noteCtrl,
                decoration: const InputDecoration(labelText: 'Note'),
              ),
              const SizedBox(height: 20),
              ElevatedButton(
                onPressed: _save,
                child: const Text('Save'),
              )
            ],
          ),
        ),
      ),
    );
  }
}
