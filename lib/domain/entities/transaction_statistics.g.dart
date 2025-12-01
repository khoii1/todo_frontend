// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'transaction_statistics.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$TransactionStatisticsImpl _$$TransactionStatisticsImplFromJson(
        Map<String, dynamic> json) =>
    _$TransactionStatisticsImpl(
      income:
          TransactionSummary.fromJson(json['income'] as Map<String, dynamic>),
      expense:
          TransactionSummary.fromJson(json['expense'] as Map<String, dynamic>),
      balance: (json['balance'] as num).toDouble(),
    );

Map<String, dynamic> _$$TransactionStatisticsImplToJson(
        _$TransactionStatisticsImpl instance) =>
    <String, dynamic>{
      'income': instance.income,
      'expense': instance.expense,
      'balance': instance.balance,
    };

_$TransactionSummaryImpl _$$TransactionSummaryImplFromJson(
        Map<String, dynamic> json) =>
    _$TransactionSummaryImpl(
      total: (json['total'] as num?)?.toDouble() ?? 0.0,
      count: (json['count'] as num?)?.toInt() ?? 0,
    );

Map<String, dynamic> _$$TransactionSummaryImplToJson(
        _$TransactionSummaryImpl instance) =>
    <String, dynamic>{
      'total': instance.total,
      'count': instance.count,
    };

_$CategoryStatisticsImpl _$$CategoryStatisticsImplFromJson(
        Map<String, dynamic> json) =>
    _$CategoryStatisticsImpl(
      categoryId: json['category_id'] as String?,
      categoryName: json['category_name'] as String,
      total: (json['total'] as num?)?.toDouble() ?? 0.0,
      count: (json['count'] as num?)?.toInt() ?? 0,
    );

Map<String, dynamic> _$$CategoryStatisticsImplToJson(
        _$CategoryStatisticsImpl instance) =>
    <String, dynamic>{
      'category_id': instance.categoryId,
      'category_name': instance.categoryName,
      'total': instance.total,
      'count': instance.count,
    };
