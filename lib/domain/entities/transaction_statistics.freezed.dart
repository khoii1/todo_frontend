// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'transaction_statistics.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

TransactionStatistics _$TransactionStatisticsFromJson(
    Map<String, dynamic> json) {
  return _TransactionStatistics.fromJson(json);
}

/// @nodoc
mixin _$TransactionStatistics {
  TransactionSummary get income => throw _privateConstructorUsedError;
  TransactionSummary get expense => throw _privateConstructorUsedError;
  double get balance => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $TransactionStatisticsCopyWith<TransactionStatistics> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $TransactionStatisticsCopyWith<$Res> {
  factory $TransactionStatisticsCopyWith(TransactionStatistics value,
          $Res Function(TransactionStatistics) then) =
      _$TransactionStatisticsCopyWithImpl<$Res, TransactionStatistics>;
  @useResult
  $Res call(
      {TransactionSummary income, TransactionSummary expense, double balance});

  $TransactionSummaryCopyWith<$Res> get income;
  $TransactionSummaryCopyWith<$Res> get expense;
}

/// @nodoc
class _$TransactionStatisticsCopyWithImpl<$Res,
        $Val extends TransactionStatistics>
    implements $TransactionStatisticsCopyWith<$Res> {
  _$TransactionStatisticsCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? income = null,
    Object? expense = null,
    Object? balance = null,
  }) {
    return _then(_value.copyWith(
      income: null == income
          ? _value.income
          : income // ignore: cast_nullable_to_non_nullable
              as TransactionSummary,
      expense: null == expense
          ? _value.expense
          : expense // ignore: cast_nullable_to_non_nullable
              as TransactionSummary,
      balance: null == balance
          ? _value.balance
          : balance // ignore: cast_nullable_to_non_nullable
              as double,
    ) as $Val);
  }

  @override
  @pragma('vm:prefer-inline')
  $TransactionSummaryCopyWith<$Res> get income {
    return $TransactionSummaryCopyWith<$Res>(_value.income, (value) {
      return _then(_value.copyWith(income: value) as $Val);
    });
  }

  @override
  @pragma('vm:prefer-inline')
  $TransactionSummaryCopyWith<$Res> get expense {
    return $TransactionSummaryCopyWith<$Res>(_value.expense, (value) {
      return _then(_value.copyWith(expense: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$TransactionStatisticsImplCopyWith<$Res>
    implements $TransactionStatisticsCopyWith<$Res> {
  factory _$$TransactionStatisticsImplCopyWith(
          _$TransactionStatisticsImpl value,
          $Res Function(_$TransactionStatisticsImpl) then) =
      __$$TransactionStatisticsImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {TransactionSummary income, TransactionSummary expense, double balance});

  @override
  $TransactionSummaryCopyWith<$Res> get income;
  @override
  $TransactionSummaryCopyWith<$Res> get expense;
}

/// @nodoc
class __$$TransactionStatisticsImplCopyWithImpl<$Res>
    extends _$TransactionStatisticsCopyWithImpl<$Res,
        _$TransactionStatisticsImpl>
    implements _$$TransactionStatisticsImplCopyWith<$Res> {
  __$$TransactionStatisticsImplCopyWithImpl(_$TransactionStatisticsImpl _value,
      $Res Function(_$TransactionStatisticsImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? income = null,
    Object? expense = null,
    Object? balance = null,
  }) {
    return _then(_$TransactionStatisticsImpl(
      income: null == income
          ? _value.income
          : income // ignore: cast_nullable_to_non_nullable
              as TransactionSummary,
      expense: null == expense
          ? _value.expense
          : expense // ignore: cast_nullable_to_non_nullable
              as TransactionSummary,
      balance: null == balance
          ? _value.balance
          : balance // ignore: cast_nullable_to_non_nullable
              as double,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$TransactionStatisticsImpl implements _TransactionStatistics {
  const _$TransactionStatisticsImpl(
      {required this.income, required this.expense, required this.balance});

  factory _$TransactionStatisticsImpl.fromJson(Map<String, dynamic> json) =>
      _$$TransactionStatisticsImplFromJson(json);

  @override
  final TransactionSummary income;
  @override
  final TransactionSummary expense;
  @override
  final double balance;

  @override
  String toString() {
    return 'TransactionStatistics(income: $income, expense: $expense, balance: $balance)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$TransactionStatisticsImpl &&
            (identical(other.income, income) || other.income == income) &&
            (identical(other.expense, expense) || other.expense == expense) &&
            (identical(other.balance, balance) || other.balance == balance));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(runtimeType, income, expense, balance);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$TransactionStatisticsImplCopyWith<_$TransactionStatisticsImpl>
      get copyWith => __$$TransactionStatisticsImplCopyWithImpl<
          _$TransactionStatisticsImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$TransactionStatisticsImplToJson(
      this,
    );
  }
}

abstract class _TransactionStatistics implements TransactionStatistics {
  const factory _TransactionStatistics(
      {required final TransactionSummary income,
      required final TransactionSummary expense,
      required final double balance}) = _$TransactionStatisticsImpl;

  factory _TransactionStatistics.fromJson(Map<String, dynamic> json) =
      _$TransactionStatisticsImpl.fromJson;

  @override
  TransactionSummary get income;
  @override
  TransactionSummary get expense;
  @override
  double get balance;
  @override
  @JsonKey(ignore: true)
  _$$TransactionStatisticsImplCopyWith<_$TransactionStatisticsImpl>
      get copyWith => throw _privateConstructorUsedError;
}

TransactionSummary _$TransactionSummaryFromJson(Map<String, dynamic> json) {
  return _TransactionSummary.fromJson(json);
}

/// @nodoc
mixin _$TransactionSummary {
  double get total => throw _privateConstructorUsedError;
  int get count => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $TransactionSummaryCopyWith<TransactionSummary> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $TransactionSummaryCopyWith<$Res> {
  factory $TransactionSummaryCopyWith(
          TransactionSummary value, $Res Function(TransactionSummary) then) =
      _$TransactionSummaryCopyWithImpl<$Res, TransactionSummary>;
  @useResult
  $Res call({double total, int count});
}

/// @nodoc
class _$TransactionSummaryCopyWithImpl<$Res, $Val extends TransactionSummary>
    implements $TransactionSummaryCopyWith<$Res> {
  _$TransactionSummaryCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? total = null,
    Object? count = null,
  }) {
    return _then(_value.copyWith(
      total: null == total
          ? _value.total
          : total // ignore: cast_nullable_to_non_nullable
              as double,
      count: null == count
          ? _value.count
          : count // ignore: cast_nullable_to_non_nullable
              as int,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$TransactionSummaryImplCopyWith<$Res>
    implements $TransactionSummaryCopyWith<$Res> {
  factory _$$TransactionSummaryImplCopyWith(_$TransactionSummaryImpl value,
          $Res Function(_$TransactionSummaryImpl) then) =
      __$$TransactionSummaryImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({double total, int count});
}

/// @nodoc
class __$$TransactionSummaryImplCopyWithImpl<$Res>
    extends _$TransactionSummaryCopyWithImpl<$Res, _$TransactionSummaryImpl>
    implements _$$TransactionSummaryImplCopyWith<$Res> {
  __$$TransactionSummaryImplCopyWithImpl(_$TransactionSummaryImpl _value,
      $Res Function(_$TransactionSummaryImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? total = null,
    Object? count = null,
  }) {
    return _then(_$TransactionSummaryImpl(
      total: null == total
          ? _value.total
          : total // ignore: cast_nullable_to_non_nullable
              as double,
      count: null == count
          ? _value.count
          : count // ignore: cast_nullable_to_non_nullable
              as int,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$TransactionSummaryImpl implements _TransactionSummary {
  const _$TransactionSummaryImpl({this.total = 0.0, this.count = 0});

  factory _$TransactionSummaryImpl.fromJson(Map<String, dynamic> json) =>
      _$$TransactionSummaryImplFromJson(json);

  @override
  @JsonKey()
  final double total;
  @override
  @JsonKey()
  final int count;

  @override
  String toString() {
    return 'TransactionSummary(total: $total, count: $count)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$TransactionSummaryImpl &&
            (identical(other.total, total) || other.total == total) &&
            (identical(other.count, count) || other.count == count));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(runtimeType, total, count);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$TransactionSummaryImplCopyWith<_$TransactionSummaryImpl> get copyWith =>
      __$$TransactionSummaryImplCopyWithImpl<_$TransactionSummaryImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$TransactionSummaryImplToJson(
      this,
    );
  }
}

abstract class _TransactionSummary implements TransactionSummary {
  const factory _TransactionSummary({final double total, final int count}) =
      _$TransactionSummaryImpl;

  factory _TransactionSummary.fromJson(Map<String, dynamic> json) =
      _$TransactionSummaryImpl.fromJson;

  @override
  double get total;
  @override
  int get count;
  @override
  @JsonKey(ignore: true)
  _$$TransactionSummaryImplCopyWith<_$TransactionSummaryImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

CategoryStatistics _$CategoryStatisticsFromJson(Map<String, dynamic> json) {
  return _CategoryStatistics.fromJson(json);
}

/// @nodoc
mixin _$CategoryStatistics {
  @JsonKey(name: 'category_id')
  String? get categoryId => throw _privateConstructorUsedError;
  @JsonKey(name: 'category_name')
  String get categoryName => throw _privateConstructorUsedError;
  double get total => throw _privateConstructorUsedError;
  int get count => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $CategoryStatisticsCopyWith<CategoryStatistics> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $CategoryStatisticsCopyWith<$Res> {
  factory $CategoryStatisticsCopyWith(
          CategoryStatistics value, $Res Function(CategoryStatistics) then) =
      _$CategoryStatisticsCopyWithImpl<$Res, CategoryStatistics>;
  @useResult
  $Res call(
      {@JsonKey(name: 'category_id') String? categoryId,
      @JsonKey(name: 'category_name') String categoryName,
      double total,
      int count});
}

/// @nodoc
class _$CategoryStatisticsCopyWithImpl<$Res, $Val extends CategoryStatistics>
    implements $CategoryStatisticsCopyWith<$Res> {
  _$CategoryStatisticsCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? categoryId = freezed,
    Object? categoryName = null,
    Object? total = null,
    Object? count = null,
  }) {
    return _then(_value.copyWith(
      categoryId: freezed == categoryId
          ? _value.categoryId
          : categoryId // ignore: cast_nullable_to_non_nullable
              as String?,
      categoryName: null == categoryName
          ? _value.categoryName
          : categoryName // ignore: cast_nullable_to_non_nullable
              as String,
      total: null == total
          ? _value.total
          : total // ignore: cast_nullable_to_non_nullable
              as double,
      count: null == count
          ? _value.count
          : count // ignore: cast_nullable_to_non_nullable
              as int,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$CategoryStatisticsImplCopyWith<$Res>
    implements $CategoryStatisticsCopyWith<$Res> {
  factory _$$CategoryStatisticsImplCopyWith(_$CategoryStatisticsImpl value,
          $Res Function(_$CategoryStatisticsImpl) then) =
      __$$CategoryStatisticsImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {@JsonKey(name: 'category_id') String? categoryId,
      @JsonKey(name: 'category_name') String categoryName,
      double total,
      int count});
}

/// @nodoc
class __$$CategoryStatisticsImplCopyWithImpl<$Res>
    extends _$CategoryStatisticsCopyWithImpl<$Res, _$CategoryStatisticsImpl>
    implements _$$CategoryStatisticsImplCopyWith<$Res> {
  __$$CategoryStatisticsImplCopyWithImpl(_$CategoryStatisticsImpl _value,
      $Res Function(_$CategoryStatisticsImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? categoryId = freezed,
    Object? categoryName = null,
    Object? total = null,
    Object? count = null,
  }) {
    return _then(_$CategoryStatisticsImpl(
      categoryId: freezed == categoryId
          ? _value.categoryId
          : categoryId // ignore: cast_nullable_to_non_nullable
              as String?,
      categoryName: null == categoryName
          ? _value.categoryName
          : categoryName // ignore: cast_nullable_to_non_nullable
              as String,
      total: null == total
          ? _value.total
          : total // ignore: cast_nullable_to_non_nullable
              as double,
      count: null == count
          ? _value.count
          : count // ignore: cast_nullable_to_non_nullable
              as int,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$CategoryStatisticsImpl implements _CategoryStatistics {
  const _$CategoryStatisticsImpl(
      {@JsonKey(name: 'category_id') this.categoryId,
      @JsonKey(name: 'category_name') required this.categoryName,
      this.total = 0.0,
      this.count = 0});

  factory _$CategoryStatisticsImpl.fromJson(Map<String, dynamic> json) =>
      _$$CategoryStatisticsImplFromJson(json);

  @override
  @JsonKey(name: 'category_id')
  final String? categoryId;
  @override
  @JsonKey(name: 'category_name')
  final String categoryName;
  @override
  @JsonKey()
  final double total;
  @override
  @JsonKey()
  final int count;

  @override
  String toString() {
    return 'CategoryStatistics(categoryId: $categoryId, categoryName: $categoryName, total: $total, count: $count)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$CategoryStatisticsImpl &&
            (identical(other.categoryId, categoryId) ||
                other.categoryId == categoryId) &&
            (identical(other.categoryName, categoryName) ||
                other.categoryName == categoryName) &&
            (identical(other.total, total) || other.total == total) &&
            (identical(other.count, count) || other.count == count));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode =>
      Object.hash(runtimeType, categoryId, categoryName, total, count);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$CategoryStatisticsImplCopyWith<_$CategoryStatisticsImpl> get copyWith =>
      __$$CategoryStatisticsImplCopyWithImpl<_$CategoryStatisticsImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$CategoryStatisticsImplToJson(
      this,
    );
  }
}

abstract class _CategoryStatistics implements CategoryStatistics {
  const factory _CategoryStatistics(
      {@JsonKey(name: 'category_id') final String? categoryId,
      @JsonKey(name: 'category_name') required final String categoryName,
      final double total,
      final int count}) = _$CategoryStatisticsImpl;

  factory _CategoryStatistics.fromJson(Map<String, dynamic> json) =
      _$CategoryStatisticsImpl.fromJson;

  @override
  @JsonKey(name: 'category_id')
  String? get categoryId;
  @override
  @JsonKey(name: 'category_name')
  String get categoryName;
  @override
  double get total;
  @override
  int get count;
  @override
  @JsonKey(ignore: true)
  _$$CategoryStatisticsImplCopyWith<_$CategoryStatisticsImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
