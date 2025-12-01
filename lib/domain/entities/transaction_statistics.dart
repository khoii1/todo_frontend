import 'package:freezed_annotation/freezed_annotation.dart';

part 'transaction_statistics.freezed.dart';
part 'transaction_statistics.g.dart';

@freezed
class TransactionStatistics with _$TransactionStatistics {
  const factory TransactionStatistics({
    required TransactionSummary income,
    required TransactionSummary expense,
    required double balance,
  }) = _TransactionStatistics;

  factory TransactionStatistics.fromJson(Map<String, dynamic> json) =>
      _$TransactionStatisticsFromJson(json);
}

@freezed
class TransactionSummary with _$TransactionSummary {
  const factory TransactionSummary({
    @Default(0.0) double total,
    @Default(0) int count,
  }) = _TransactionSummary;

  factory TransactionSummary.fromJson(Map<String, dynamic> json) =>
      _$TransactionSummaryFromJson(json);
}

@freezed
class CategoryStatistics with _$CategoryStatistics {
  const factory CategoryStatistics({
    @JsonKey(name: 'category_id') String? categoryId,
    @JsonKey(name: 'category_name') required String categoryName,
    @Default(0.0) double total,
    @Default(0) int count,
  }) = _CategoryStatistics;

  factory CategoryStatistics.fromJson(Map<String, dynamic> json) =>
      _$CategoryStatisticsFromJson(json);
}

