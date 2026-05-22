import 'package:dartz/dartz.dart';

import '../../../../core/error/failures.dart';
import '../../../../core/usecase/usecase.dart';
import '../entities/transaction_entity.dart';
import '../repositories/finance_repository.dart';

class GetTransactions
    extends UseCase<
        Either<Failure, List<TransactionEntity>>,
        NoParams> {
  final FinanceRepository repository;

  GetTransactions(this.repository);

  @override
  Future<Either<Failure, List<TransactionEntity>>> call(
      NoParams params,
      ) async {
    return await repository.getTransactions();
  }
}