import '../../domain/entities/transaction_entity.dart';

abstract class FinanceEvent {}

class LoadTransactions extends FinanceEvent {}

class DeleteTransaction extends FinanceEvent {
  final TransactionEntity transaction;

  DeleteTransaction(this.transaction);
}