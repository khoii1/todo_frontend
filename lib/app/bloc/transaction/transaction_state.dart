part of 'transaction_bloc.dart';

abstract class TransactionState extends Equatable {
  const TransactionState();

  @override
  List<Object?> get props => [];
}

class TransactionInitial extends TransactionState {}

class TransactionLoading extends TransactionState {}

class TransactionLoaded extends TransactionState {
  final List<Transaction> transactions;

  const TransactionLoaded(this.transactions);

  @override
  List<Object?> get props => [transactions];
}

class TransactionError extends TransactionState {
  final String message;

  const TransactionError(this.message);

  @override
  List<Object?> get props => [message];
}

class TransactionStatisticsLoaded extends TransactionState {
  final TransactionStatistics statistics;

  const TransactionStatisticsLoaded(this.statistics);

  @override
  List<Object?> get props => [statistics];
}

class TransactionCategoryStatisticsLoaded extends TransactionState {
  final List<CategoryStatistics> categoryStatistics;

  const TransactionCategoryStatisticsLoaded(this.categoryStatistics);

  @override
  List<Object?> get props => [categoryStatistics];
}

