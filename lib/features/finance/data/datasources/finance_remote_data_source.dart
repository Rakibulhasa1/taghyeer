import 'package:dio/dio.dart';

import '../models/transaction_model.dart';

abstract class FinanceRemoteDataSource {
  Future<List<TransactionModel>>
  getTransactions();
}

class FinanceRemoteDataSourceImpl
    implements FinanceRemoteDataSource {
  final Dio dio;

  FinanceRemoteDataSourceImpl(this.dio);

  @override
  Future<List<TransactionModel>>
  getTransactions() async {
    final response = await dio.get(
      'https://dummyjson.com/products',
    );

    final List products =
    response.data['products'];

    return products.map((json) {
      return TransactionModel.fromJson(json);
    }).toList();
  }
}