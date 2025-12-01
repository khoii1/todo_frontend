// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'budget.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$BudgetImpl _$$BudgetImplFromJson(Map<String, dynamic> json) => _$BudgetImpl(
      id: json['id'] as String,
      categoryId: json['category_id'] as String,
      periodStart: DateTime.parse(json['period_start'] as String),
      periodEnd: DateTime.parse(json['period_end'] as String),
      limitAmount: (json['limit_amount'] as num).toDouble(),
      category: json['category'] == null
          ? null
          : ExpenseCategory.fromJson(json['category'] as Map<String, dynamic>),
      status: json['status'] == null
          ? null
          : BudgetStatus.fromJson(json['status'] as Map<String, dynamic>),
      createdAt: json['created_at'] == null
          ? null
          : DateTime.parse(json['created_at'] as String),
      updatedAt: json['updated_at'] == null
          ? null
          : DateTime.parse(json['updated_at'] as String),
    );

Map<String, dynamic> _$$BudgetImplToJson(_$BudgetImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'category_id': instance.categoryId,
      'period_start': instance.periodStart.toIso8601String(),
      'period_end': instance.periodEnd.toIso8601String(),
      'limit_amount': instance.limitAmount,
      'category': instance.category,
      'status': instance.status,
      'created_at': instance.createdAt?.toIso8601String(),
      'updated_at': instance.updatedAt?.toIso8601String(),
    };

_$BudgetStatusImpl _$$BudgetStatusImplFromJson(Map<String, dynamic> json) =>
    _$BudgetStatusImpl(
      spent: (json['spent'] as num).toDouble(),
      remaining: (json['remaining'] as num).toDouble(),
      percentage: (json['percentage'] as num).toDouble(),
      isExceeded: json['is_exceeded'] as bool? ?? false,
    );

Map<String, dynamic> _$$BudgetStatusImplToJson(_$BudgetStatusImpl instance) =>
    <String, dynamic>{
      'spent': instance.spent,
      'remaining': instance.remaining,
      'percentage': instance.percentage,
      'is_exceeded': instance.isExceeded,
    };
