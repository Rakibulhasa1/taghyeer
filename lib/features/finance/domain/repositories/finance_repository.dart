import 'package:dartz/dartz.dart';

import '../../../../core/error/failures.dart';
import '../entities/transaction_entity.dart';

abstract class FinanceRepository {
  Future<Either<Failure, List<TransactionEntity>>>
  getTransactions();
}