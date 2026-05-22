import 'package:dio/dio.dart';
import 'package:get_it/get_it.dart';

import '../../features/finance/data/datasources/finance_local_data_source.dart';
import '../../features/finance/data/datasources/finance_remote_data_source.dart';
import '../../features/finance/data/repositories/finance_repository.dart';
import '../../features/finance/domain/repositories/finance_repository.dart';
import '../../features/finance/domain/usecases/get_transactions.dart';
import '../../features/finance/presentation/bloc/finance_bloc.dart';

final sl = GetIt.instance;

Future<void> init() async {
  sl.registerLazySingleton(
        () => Dio(),
  );
  sl.registerLazySingleton<
      FinanceRemoteDataSource>(
        () => FinanceRemoteDataSourceImpl(
      sl(),
    ),
  );

  sl.registerLazySingleton<
      FinanceLocalDataSource>(
        () => FinanceLocalDataSourceImpl(),
  );
  sl.registerLazySingleton<
      FinanceRepository>(
        () => FinanceRepositoryImpl(
      sl(),
      sl(),
    ),
  );
  sl.registerLazySingleton(
        () => GetTransactions(sl()),
  );
  sl.registerFactory(
        () => FinanceBloc(sl()),
  );
}