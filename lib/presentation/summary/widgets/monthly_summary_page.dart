import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:habit_wallet_lite/l10n/app_localizations.dart';
import 'package:habit_wallet_lite/presentation/summary/widgets/category_breakdown.dart';
import 'package:habit_wallet_lite/presentation/summary/widgets/income_expense_chart.dart';
import 'package:habit_wallet_lite/presentation/transactions/bloc/summary_bloc.dart';
import 'package:habit_wallet_lite/presentation/transactions/bloc/summary_state.dart';


class MonthlySummaryPage extends StatelessWidget {
  const MonthlySummaryPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title:  Text(AppLocalizations.of(context)!.monthlySummary)),
      body: BlocBuilder<SummaryBloc, SummaryState>(
        builder: (context, state) {
          if (state is SummaryLoading) {
            return const Center(child: CircularProgressIndicator());
          }

          if (state is SummaryLoaded) {
            return SingleChildScrollView(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  IncomeExpenseChart(
                    income: state.summary.income,
                    expense: state.summary.expense,
                  ),
                  const SizedBox(height: 20),
                   Text(
                    AppLocalizations.of(context)!.categoryBreakdown,
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  CategoryBreakdown(
                    categories: state.summary.categoryTotals,
                  ),
                ],
              ),
            );
          }

          return const Center(child: Text('Something went wrong'));
        },
      ),
    );
  }
}
