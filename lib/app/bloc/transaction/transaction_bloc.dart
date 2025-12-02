import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:equatable/equatable.dart';
import '../../../domain/entities/transaction.dart';
import '../../../domain/entities/transaction_statistics.dart';
import '../../../domain/repositories/transaction_repository.dart';
import '../../../initializer/injection.dart';

part 'transaction_event.dart';
part 'transaction_state.dart';

class TransactionBloc extends Bloc<TransactionEvent, TransactionState> {
  final TransactionRepository _transactionRepository =
      getIt<TransactionRepository>();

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
    emit(TransactionLoading());
    final result = await _transactionRepository.createTransaction(
      categoryId: event.categoryId,
      type: event.type,
      amount: event.amount,
      note: event.note,
      occurredAt: event.occurredAt,
    );

    String? errorMessage;
    result.fold((error) => errorMessage = error, (transaction) => null);

    if (errorMessage != null) {
      if (!emit.isDone) {
        emit(TransactionError(errorMessage!));
      }
      return;
    }

    // Reload all transactions to get the latest data
    final loadResult = await _transactionRepository.getAllTransactions();
    if (!emit.isDone) {
      loadResult.fold(
        (error) => emit(TransactionError(error)),
        (transactions) => emit(TransactionLoaded(transactions)),
      );
    }
  }

  Future<void> _onUpdateTransaction(
    UpdateTransaction event,
    Emitter<TransactionState> emit,
  ) async {
    emit(TransactionLoading());
    final result = await _transactionRepository.updateTransaction(
      id: event.id,
      categoryId: event.categoryId,
      type: event.type,
      amount: event.amount,
      note: event.note,
      occurredAt: event.occurredAt,
    );

    String? errorMessage;
    result.fold((error) => errorMessage = error, (transaction) => null);

    if (errorMessage != null) {
      if (!emit.isDone) {
        emit(TransactionError(errorMessage!));
      }
      return;
    }

    // Reload all transactions to get the latest data
    final loadResult = await _transactionRepository.getAllTransactions();
    if (!emit.isDone) {
      loadResult.fold(
        (error) => emit(TransactionError(error)),
        (transactions) => emit(TransactionLoaded(transactions)),
      );
    }
  }

  Future<void> _onDeleteTransaction(
    DeleteTransaction event,
    Emitter<TransactionState> emit,
  ) async {
    emit(TransactionLoading());
    final result = await _transactionRepository.deleteTransaction(event.id);

    String? errorMessage;
    result.fold((error) => errorMessage = error, (_) => null);

    if (errorMessage != null) {
      if (!emit.isDone) {
        emit(TransactionError(errorMessage!));
      }
      return;
    }

    // Reload all transactions to get the latest data
    final loadResult = await _transactionRepository.getAllTransactions();
    if (!emit.isDone) {
      loadResult.fold(
        (error) => emit(TransactionError(error)),
        (transactions) => emit(TransactionLoaded(transactions)),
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
    emit(TransactionCategoryStatisticsLoading());

    // Load cả statistics và category statistics
    final categoryResult = await _transactionRepository.getStatisticsByCategory(
      dateFrom: event.dateFrom,
      dateTo: event.dateTo,
    );

    final statsResult = await _transactionRepository.getStatistics(
      dateFrom: event.dateFrom,
      dateTo: event.dateTo,
    );

    categoryResult.fold((error) => emit(TransactionError(error)), (
      categoryStats,
    ) {
      statsResult.fold(
        (error) => emit(TransactionError(error)),
        (statistics) => emit(
          TransactionCategoryStatisticsLoaded(categoryStats, statistics),
        ),
      );
    });
  }
}
