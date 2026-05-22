import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../domain/entities/transaction_entity.dart';
import '../bloc/finance_bloc.dart';
import '../bloc/finance_event.dart';

class SwipeDeleteWidget extends StatelessWidget {
  final TransactionEntity transaction;
  final Widget child;

  const SwipeDeleteWidget({
    super.key,
    required this.transaction,
    required this.child,
  });

  @override
  Widget build(BuildContext context) {
    return Dismissible(
      key: Key(transaction.id),

      direction: DismissDirection.endToStart,

      background: Container(
        alignment: Alignment.centerRight,
        padding: const EdgeInsets.only(right: 20),
        color: Colors.red,
        child: const Icon(
          Icons.delete,
          color: Colors.white,
        ),
      ),

      onDismissed: (_) {
        context.read<FinanceBloc>().add(
          DeleteTransaction(transaction),
        );
      },

      child: child,
    );
  }
}