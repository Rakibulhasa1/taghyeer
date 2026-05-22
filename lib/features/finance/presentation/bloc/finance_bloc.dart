import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/usecase/usecase.dart';
import '../../domain/usecases/get_transactions.dart';
import 'finance_event.dart';
import 'finance_state.dart';

class FinanceBloc
    extends Bloc<FinanceEvent, FinanceState> {
  final GetTransactions getTransactions;

  FinanceBloc(this.getTransactions)
      : super(FinanceInitial()) {
    on<LoadTransactions>(_onLoadTransactions);
    on<DeleteTransaction>(_onDeleteTransaction);
  }

  Future<void> _onLoadTransactions(
      LoadTransactions event,
      Emitter<FinanceState> emit,
      ) async {
    emit(FinanceLoading());

    final result =
    await getTransactions(NoParams());

    result.fold(
          (failure) {
        emit(FinanceError(failure.message));
      },
          (transactions) {
        emit(FinanceLoaded(transactions));
      },
    );
  }

  void _onDeleteTransaction(
      DeleteTransaction event,
      Emitter<FinanceState> emit,
      ) {
    if (state is FinanceLoaded) {
      final current =
          (state as FinanceLoaded).transactions;

      final updated = current
          .where(
            (e) => e.id != event.transaction.id,
      )
          .toList();

      emit(FinanceLoaded(updated));
    }
  }
}