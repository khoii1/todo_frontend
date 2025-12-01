part of 'budget_bloc.dart';

abstract class BudgetEvent extends Equatable {
  const BudgetEvent();

  @override
  List<Object?> get props => [];
}

class LoadBudgets extends BudgetEvent {
  final String? categoryId;
  final bool? activeOnly;

  const LoadBudgets({this.categoryId, this.activeOnly});

  @override
  List<Object?> get props => [categoryId, activeOnly];
}

class LoadBudgetsWithStatus extends BudgetEvent {
  const LoadBudgetsWithStatus();
}

class CreateBudget extends BudgetEvent {
  final String categoryId;
  final DateTime periodStart;
  final DateTime periodEnd;
  final double limitAmount;

  const CreateBudget({
    required this.categoryId,
    required this.periodStart,
    required this.periodEnd,
    required this.limitAmount,
  });

  @override
  List<Object?> get props => [categoryId, periodStart, periodEnd, limitAmount];
}

class UpdateBudget extends BudgetEvent {
  final String id;
  final DateTime? periodStart;
  final DateTime? periodEnd;
  final double? limitAmount;

  const UpdateBudget({
    required this.id,
    this.periodStart,
    this.periodEnd,
    this.limitAmount,
  });

  @override
  List<Object?> get props => [id, periodStart, periodEnd, limitAmount];
}

class DeleteBudget extends BudgetEvent {
  final String id;

  const DeleteBudget(this.id);

  @override
  List<Object?> get props => [id];
}

