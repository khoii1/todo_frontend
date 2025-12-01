import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:equatable/equatable.dart';
import '../../../domain/entities/transaction.dart';
import '../../../domain/entities/transaction_statistics.dart';
import '../../../domain/repositories/transaction_repository.dart';
import '../../../initializer/injection.dart';

part 'transaction_event.dart';
part 'transaction_state.dart';

class TransactionBloc extends Bloc<TransactionEvent, TransactionState> {
  final TransactionRepository _transactionRepository = getIt<TransactionRepository>();

  TransactionBloc() : super(TransactionInitial()) {
    on<LoadTransactions>(_onLoadTransactions);
    on<CreateTransaction>(_onCreateTransaction);
    on<UpdateTransaction>(_onUpdateTransaction);
    on<DeleteTransaction>(_onDeleteTransaction);
    on<LoadStatistics>(_onLoadStatistics);
    on<LoadStatisticsByCategory>(_onLoadStatisticsByCategory);
  }

  Future<void> _onLoadTransactions(
    LoadTransactions event,
    Emitter<TransactionState> emit,
  ) async {
    emit(TransactionLoading());
    final result = await _transactionRepository.getAllTransactions(
      type: event.type,
      categoryId: event.categoryId,
      dateFrom: event.dateFrom,
      dateTo: event.dateTo,
    );
    result.fold(
      (error) => emit(TransactionError(error)),
      (transactions) => emit(TransactionLoaded(transactions)),
    );
  }

  Future<void> _onCreateTransaction(
    CreateTransaction event,
    Emitter<TransactionState> emit,
  ) async {
    if (state is TransactionLoaded) {
      final currentState = state as TransactionLoaded;
      emit(TransactionLoading());
      final result = await _transactionRepository.createTransaction(
        categoryId: event.categoryId,
        type: event.type,
        amount: event.amount,
        note: event.note,
        occurredAt: event.occurredAt,
      );
      result.fold(
        (error) => emit(TransactionError(error)),
        (transaction) => emit(TransactionLoaded([transaction, ...currentState.transactions])),
      );
    }
  }

  Future<void> _onUpdateTransaction(
    UpdateTransaction event,
    Emitter<TransactionState> emit,
  ) async {
    if (state is TransactionLoaded) {
      final currentState = state as TransactionLoaded;
      emit(TransactionLoading());
      final result = await _transactionRepository.updateTransaction(
        id: event.id,
        categoryId: event.categoryId,
        type: event.type,
        amount: event.amount,
        note: event.note,
        occurredAt: event.occurredAt,
      );
      result.fold(
        (error) => emit(TransactionError(error)),
        (updatedTransaction) {
          final updatedTransactions = currentState.transactions.map((t) {
            return t.id == updatedTransaction.id ? updatedTransaction : t;
          }).toList();
          emit(TransactionLoaded(updatedTransactions));
        },
      );
    }
  }

  Future<void> _onDeleteTransaction(
    DeleteTransaction event,
    Emitter<TransactionState> emit,
  ) async {
    if (state is TransactionLoaded) {
      final currentState = state as TransactionLoaded;
      emit(TransactionLoading());
      final result = await _transactionRepository.deleteTransaction(event.id);
      result.fold(
        (error) => emit(TransactionError(error)),
        (_) {
          final updatedTransactions = currentState.transactions
              .where((t) => t.id != event.id)
              .toList();
          emit(TransactionLoaded(updatedTransactions));
        },
      );
    }
  }

  Future<void> _onLoadStatistics(
    LoadStatistics event,
    Emitter<TransactionState> emit,
  ) async {
    final result = await _transactionRepository.getStatistics(
      dateFrom: event.dateFrom,
      dateTo: event.dateTo,
    );
    result.fold(
      (error) => emit(TransactionError(error)),
      (statistics) => emit(TransactionStatisticsLoaded(statistics)),
    );
  }

  Future<void> _onLoadStatisticsByCategory(
    LoadStatisticsByCategory event,
    Emitter<TransactionState> emit,
  ) async {
    final result = await _transactionRepository.getStatisticsByCategory(
      dateFrom: event.dateFrom,
      dateTo: event.dateTo,
    );
    result.fold(
      (error) => emit(TransactionError(error)),
      (categoryStats) => emit(TransactionCategoryStatisticsLoaded(categoryStats)),
    );
  }
}

