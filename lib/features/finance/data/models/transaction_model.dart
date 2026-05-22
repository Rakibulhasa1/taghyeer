import '../../domain/entities/transaction_entity.dart';

class TransactionModel extends TransactionEntity {
  TransactionModel({
    required super.id,
    required super.title,
    required super.amount,
    required super.isExpense,
  });

  factory TransactionModel.fromJson(
      Map<String, dynamic> json,
      ) {
    final double price =
    (json['price'] as num).toDouble();

    return TransactionModel(
      id: json['id'].toString(),

      title: json['title'],

      amount: price,
      isExpense: price > 500,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'amount': amount,
      'isExpense': isExpense,
    };
  }
}