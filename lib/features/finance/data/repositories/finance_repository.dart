import 'package:dartz/dartz.dart';

import '../../../../core/error/failures.dart';
import '../../domain/entities/transaction_entity.dart';
import '../../domain/repositories/finance_repository.dart';
import '../datasources/finance_local_data_source.dart';
import '../datasources/finance_remote_data_source.dart';

class FinanceRepositoryImpl
    implements FinanceRepository {
  final FinanceRemoteDataSource remote;
  final FinanceLocalDataSource local;

  FinanceRepositoryImpl(
      this.remote,
      this.local,
      );

  @override
  Future<Either<Failure, List<TransactionEntity>>>
  getTransactions() async {
    try {
      final remoteData =
      await remote.getTransactions();

      await local.cacheTransactions(remoteData);

      return Right(remoteData);
    } catch (e) {
      final localData =
      await local.getCachedTransactions();

      return Right(localData);
    }
  }
}