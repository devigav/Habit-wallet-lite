import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:habit_wallet_lite/core/network/connectivity_service.dart';
import 'package:habit_wallet_lite/data/datasources/transaction_remote_api.dart';
import 'package:habit_wallet_lite/data/repositories/transaction_repository.dart';
import 'package:habit_wallet_lite/presentation/transactions/bloc/auth_bloc.dart';
import 'package:habit_wallet_lite/presentation/transactions/bloc/auth_state.dart';
import 'package:habit_wallet_lite/presentation/transactions/bloc/login_page.dart';
import 'package:habit_wallet_lite/presentation/transactions/bloc/transaction_bloc.dart';
import 'package:habit_wallet_lite/presentation/transactions/bloc/transaction_event.dart';
import 'package:habit_wallet_lite/presentation/transactions/transaction_list_page.dart';



class AuthGate extends StatelessWidget {
  const AuthGate({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<AuthBloc, AuthState>(
      builder: (context, state) {
        if (state is Authenticated) {
          //   final remoteApi = TransactionRemoteApi();
          // final repository =
          //     TransactionRepository(remoteApi: remoteApi);

          // return BlocProvider(
          //   create: (_) => TransactionBloc(context.read<TransactionRepository>(),context.read<NetworkInfo>())
          //     ..add(LoadTransactions()),
          //   child: const TransactionListPage(),
          // );
          return BlocProvider(
  create: (ctx) => TransactionBloc(
    ctx.read<TransactionRepository>(),
    ctx.read<NetworkInfo>(),
  )..add(LoadTransactions()),
  child: const TransactionListPage(),
);

        }

        if (state is Unauthenticated) {
          return  LoginPage();
        }

        return  Scaffold(
          body: Center(child: CircularProgressIndicator()),
        );
      },
    );
  }
}
