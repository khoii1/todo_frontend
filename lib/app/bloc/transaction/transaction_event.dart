part of 'transaction_bloc.dart';

abstract class TransactionEvent extends Equatable {
  const TransactionEvent();

  @override
  List<Object?> get props => [];
}

class LoadTransactions extends TransactionEvent {
  final String? type;
  final String? categoryId;
  final DateTime? dateFrom;
  final DateTime? dateTo;

  const LoadTransactions({
    this.type,
    this.categoryId,
    this.dateFrom,
    this.dateTo,
  });

  @override
  List<Object?> get props => [type, categoryId, dateFrom, dateTo];
}

class CreateTransaction extends TransactionEvent {
  final String? categoryId;
  final String type;
  final double amount;
  final String? note;
  final DateTime? occurredAt;

  const CreateTransaction({
    this.categoryId,
    required this.type,
    required this.amount,
    this.note,
    this.occurredAt,
  });

  @override
  List<Object?> get props => [categoryId, type, amount, note, occurredAt];
}

class UpdateTransaction extends TransactionEvent {
  final String id;
  final String? categoryId;
  final String? type;
  final double? amount;
  final String? note;
  final DateTime? occurredAt;

  const UpdateTransaction({
    required this.id,
    this.categoryId,
    this.type,
    this.amount,
    this.note,
    this.occurredAt,
  });

  @override
  List<Object?> get props => [id, categoryId, type, amount, note, occurredAt];
}

class DeleteTransaction extends TransactionEvent {
  final String id;

  const DeleteTransaction(this.id);

  @override
  List<Object?> get props => [id];
}

class LoadStatistics extends TransactionEvent {
  final DateTime? dateFrom;
  final DateTime? dateTo;

  const LoadStatistics({this.dateFrom, this.dateTo});

  @override
  List<Object?> get props => [dateFrom, dateTo];
}

class LoadStatisticsByCategory extends TransactionEvent {
  final DateTime? dateFrom;
  final DateTime? dateTo;

  const LoadStatisticsByCategory({this.dateFrom, this.dateTo});

  @override
  List<Object?> get props => [dateFrom, dateTo];
}

