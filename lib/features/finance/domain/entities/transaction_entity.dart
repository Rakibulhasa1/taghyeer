class TransactionEntity {
  final String id;
  final String title;
  final double amount;
  final bool isExpense;

  TransactionEntity({
    required this.id,
    required this.title,
    required this.amount,
    required this.isExpense,
  });
}