import 'package:freezed_annotation/freezed_annotation.dart';
import 'expense_category.dart';

part 'transaction.freezed.dart';
part 'transaction.g.dart';

@freezed
class Transaction with _$Transaction {
  const factory Transaction({
    required String id,
    required String type, // "income" or "expense"
    required double amount,
    String? note,
    @JsonKey(name: 'occurred_at') required DateTime occurredAt,
    ExpenseCategory? category,
    @JsonKey(name: 'created_at') DateTime? createdAt,
    @JsonKey(name: 'updated_at') DateTime? updatedAt,
  }) = _Transaction;

  factory Transaction.fromJson(Map<String, dynamic> json) =>
      _$TransactionFromJson(json);
}

