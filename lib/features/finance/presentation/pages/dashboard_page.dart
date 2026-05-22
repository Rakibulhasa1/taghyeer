import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:tagyeer/features/finance/presentation/pages/transaction_history_page.dart';
import '../bloc/finance_bloc.dart';
import '../bloc/finance_event.dart';
import '../bloc/finance_state.dart';
import '../widgets/custom_arc_meter.dart';
import '../widgets/line_chart_widget.dart';
import '../widgets/swipe_delete_widget.dart';
import '../widgets/transaction_tile.dart';
import 'add_transaction_page.dart';

class DashboardPage extends StatefulWidget {
  const DashboardPage({super.key});

  @override
  State<DashboardPage> createState() =>
      _DashboardPageState();
}

class _DashboardPageState
    extends State<DashboardPage> {
  @override
  void initState() {
    super.initState();

    context.read<FinanceBloc>().add(
      LoadTransactions(),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('SpendArc'),
        actions: [
          IconButton(
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => BlocProvider.value(
                    value: context.read<FinanceBloc>(),
                    child: const HistoryPage(),
                  ),
                ),
              );
            },

            icon: const Icon(Icons.list_alt_outlined),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (_) =>
              const AddTransactionPage(),
            ),
          );
        },

        child: const Icon(
          Icons.add,
        ),
      ),
      body: BlocBuilder<
          FinanceBloc,
          FinanceState>(
        builder: (context, state) {

          if (state is FinanceLoading) {
            return const Center(
              child:
              CircularProgressIndicator(),
            );
          }

          if (state is FinanceLoaded) {

            return SingleChildScrollView(
              padding:
              const EdgeInsets.all(12),

              child: Column(
                children: [
                  const SizedBox(
                    height: 180,
                    width: 180,
                    child: CustomArcMeter(value: 0.75,
                    ),
                  ),
                  const SizedBox(
                    height: 200,
                    child: LineChartWidget(),
                  ),

                  const SizedBox(height: 30),
                  ListView.builder(
                    shrinkWrap: true,

                    physics:
                    const NeverScrollableScrollPhysics(),

                    itemCount:
                    state.transactions.length,

                    itemBuilder:
                        (context, index) {

                      final transaction =
                      state.transactions[index];

                      return SwipeDeleteWidget(
                        transaction:
                        transaction,

                        child:
                        TransactionTile(
                          transaction:
                          transaction,
                        ),
                      );
                    },
                  ),
                  const SizedBox(height: 20),
                ],
              ),
            );
          }

          return const SizedBox();
        },
      ),
    );
  }
}