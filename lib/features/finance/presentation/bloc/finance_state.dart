import '../../domain/entities/transaction_entity.dart';

abstract class FinanceState {}

class FinanceInitial extends FinanceState {}

class FinanceLoading extends FinanceState {}

class FinanceLoaded extends FinanceState {
  final List<TransactionEntity> transactions;

  FinanceLoaded(this.transactions);
}

class FinanceError extends FinanceState {
  final String message;

  FinanceError(this.message);
}