import '../models/transaction_model.dart';

abstract class FinanceLocalDataSource {
  Future<void> cacheTransactions(
      List<TransactionModel> transactions,
      );

  Future<List<TransactionModel>>
  getCachedTransactions();
}

class FinanceLocalDataSourceImpl
    implements FinanceLocalDataSource {
  List<TransactionModel> cache = [];

  @override
  Future<void> cacheTransactions(
      List<TransactionModel> transactions,
      ) async {
    cache = transactions;
  }

  @override
  Future<List<TransactionModel>>
  getCachedTransactions() async {
    return cache;
  }
}