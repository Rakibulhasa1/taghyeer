import 'package:flutter/material.dart';

import '../../domain/entities/transaction_entity.dart';

class TransactionTile extends StatelessWidget {
  final TransactionEntity transaction;

  const TransactionTile({
    super.key,
    required this.transaction,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      child: ListTile(
        leading: CircleAvatar(
          backgroundColor:
          transaction.isExpense
              ? Colors.red
              : Colors.green,
        ),

        title: Text(transaction.title),

        subtitle: Text(
          transaction.isExpense
              ? 'Expense'
              : 'Income',
        ),

        trailing: Text(
          '\$${transaction.amount}',
          style: TextStyle(
            color:
            transaction.isExpense
                ? Colors.red
                : Colors.green,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
    );
  }
}