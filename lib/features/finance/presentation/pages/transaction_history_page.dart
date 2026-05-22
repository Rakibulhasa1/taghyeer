import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../bloc/finance_bloc.dart';
import '../bloc/finance_state.dart';
import '../widgets/swipe_delete_widget.dart';
import '../widgets/transaction_tile.dart';

class HistoryPage extends StatelessWidget {
  const HistoryPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title:
        const Text('Transaction History'),
      ),

      body: BlocBuilder<
          FinanceBloc,
          FinanceState>(
        builder: (context, state) {

          if (state is FinanceLoaded) {

            if (state.transactions
                .isEmpty) {
              return const Center(
                child: Text(
                  'No Transactions',
                ),
              );
            }

            return ListView.builder(
              itemCount:
              state.transactions.length,

              itemBuilder:
                  (context, index) {

                final transaction =
                state.transactions[index];

                return SwipeDeleteWidget(
                  transaction:
                  transaction,

                  child: TransactionTile(
                    transaction:
                    transaction,
                  ),
                );
              },
            );
          }

          return const Center(
            child:
            CircularProgressIndicator(),
          );
        },
      ),
    );
  }
}