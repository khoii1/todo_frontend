import 'package:freezed_annotation/freezed_annotation.dart';
import 'expense_category.dart';

part 'budget.freezed.dart';
part 'budget.g.dart';

@freezed
class Budget with _$Budget {
  const factory Budget({
    required String id,
    @JsonKey(name: 'category_id') required String categoryId,
    @JsonKey(name: 'period_start') required DateTime periodStart,
    @JsonKey(name: 'period_end') required DateTime periodEnd,
    @JsonKey(name: 'limit_amount') required double limitAmount,
    ExpenseCategory? category,
    BudgetStatus? status,
    @JsonKey(name: 'created_at') DateTime? createdAt,
    @JsonKey(name: 'updated_at') DateTime? updatedAt,
  }) = _Budget;

  factory Budget.fromJson(Map<String, dynamic> json) => _$BudgetFromJson(json);
}

@freezed
class BudgetStatus with _$BudgetStatus {
  const factory BudgetStatus({
    required double spent,
    required double remaining,
    required double percentage,
    @JsonKey(name: 'is_exceeded') @Default(false) bool isExceeded,
  }) = _BudgetStatus;

  factory BudgetStatus.fromJson(Map<String, dynamic> json) =>
      _$BudgetStatusFromJson(json);
}

