import 'dart:async';

import 'package:flutter/material.dart';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:habit_wallet_lite/core/network/connectivity_service.dart';
import 'package:habit_wallet_lite/core/notifications/notification_service.dart';
import 'package:habit_wallet_lite/core/theme/app_theme.dart';
import 'package:habit_wallet_lite/data/datasources/auth_secure_storage.dart';
import 'package:habit_wallet_lite/data/datasources/transaction_remote_api.dart';
import 'package:habit_wallet_lite/data/models/local/transaction_hive_model.dart';
import 'package:habit_wallet_lite/data/repositories/auth_repository_impl.dart';
import 'package:habit_wallet_lite/data/repositories/transaction_repository.dart';
import 'package:habit_wallet_lite/l10n/app_localizations.dart';
import 'package:habit_wallet_lite/presentation/auth/auth_gate.dart';
import 'package:habit_wallet_lite/presentation/transactions/bloc/auth_bloc.dart';
import 'package:habit_wallet_lite/presentation/transactions/bloc/auth_event.dart';
import 'package:habit_wallet_lite/presentation/transactions/bloc/theme_bloc.dart';
import 'package:habit_wallet_lite/presentation/transactions/bloc/theme_state.dart';

import 'package:hive_flutter/hive_flutter.dart';
import 'package:path_provider/path_provider.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();


  final dir = await getApplicationDocumentsDirectory();
  Hive.init(dir.path);
  
 // await Hive.initFlutter();


  // if (!Hive.isAdapterRegistered(1)) {
  //   Hive.registerAdapter(TransactionHiveModelAdapter());
  // }

    Hive.registerAdapter(TransactionHiveModelAdapter());


await NotificationService.init();

 FlutterError.onError = (details) {
    FlutterError.presentError(details);
   
  };

  final authRepo = AuthRepositoryImpl(AuthSecureStorage());


      runApp(
    MultiRepositoryProvider(
      providers: [
        // RepositoryProvider(
        //   create: (_) => TransactionRepository(
        //     remoteApi: TransactionRemoteApi(),
        //   ),
        // ),

           RepositoryProvider<NetworkInfo>(
          create: (_) => NetworkInfo(),
        ),
        RepositoryProvider<TransactionRepository>(
          create: (_) => TransactionRepository(
             remoteApi: TransactionRemoteApi(),
          ),
        ),
      ],
      child: MultiBlocProvider(
        providers: [
          BlocProvider(
            create: (_) => AuthBloc(authRepo)..add(AppStarted()),
          ),
          BlocProvider(
            create: (_) => ThemeBloc(),
          ),
        ],
        child: const MyApp(),
      ),
    ),
  
  

);
  
}



class MyApp extends StatefulWidget {
  

   const MyApp({super.key});

  static void setLocale(BuildContext context, Locale locale) {
    final _MyAppState? state =
        context.findAncestorStateOfType<_MyAppState>();
    state?.setLocale(locale);
  }

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  Locale? _locale;

  void setLocale(Locale locale) {
    setState(() => _locale = locale);
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ThemeBloc, ThemeState>(
      builder: (context, themeState) {
        return MaterialApp(
          debugShowCheckedModeBanner: false,
          locale: _locale,
          theme: AppTheme.light(),
          darkTheme: AppTheme.dark(),
          themeMode: themeState.mode,
          localizationsDelegates: const [
            AppLocalizations.delegate,
            GlobalMaterialLocalizations.delegate,
            GlobalWidgetsLocalizations.delegate,
            GlobalCupertinoLocalizations.delegate,
          ],
          supportedLocales: const [
            Locale('en'),
            Locale('ta'),
          ],
          home: const AuthGate(), 
        );
      },
    );
  }
}
