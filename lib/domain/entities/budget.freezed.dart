// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'budget.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

Budget _$BudgetFromJson(Map<String, dynamic> json) {
  return _Budget.fromJson(json);
}

/// @nodoc
mixin _$Budget {
  String get id => throw _privateConstructorUsedError;
  @JsonKey(name: 'category_id')
  String get categoryId => throw _privateConstructorUsedError;
  @JsonKey(name: 'period_start')
  DateTime get periodStart => throw _privateConstructorUsedError;
  @JsonKey(name: 'period_end')
  DateTime get periodEnd => throw _privateConstructorUsedError;
  @JsonKey(name: 'limit_amount')
  double get limitAmount => throw _privateConstructorUsedError;
  ExpenseCategory? get category => throw _privateConstructorUsedError;
  BudgetStatus? get status => throw _privateConstructorUsedError;
  @JsonKey(name: 'created_at')
  DateTime? get createdAt => throw _privateConstructorUsedError;
  @JsonKey(name: 'updated_at')
  DateTime? get updatedAt => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $BudgetCopyWith<Budget> get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $BudgetCopyWith<$Res> {
  factory $BudgetCopyWith(Budget value, $Res Function(Budget) then) =
      _$BudgetCopyWithImpl<$Res, Budget>;
  @useResult
  $Res call(
      {String id,
      @JsonKey(name: 'category_id') String categoryId,
      @JsonKey(name: 'period_start') DateTime periodStart,
      @JsonKey(name: 'period_end') DateTime periodEnd,
      @JsonKey(name: 'limit_amount') double limitAmount,
      ExpenseCategory? category,
      BudgetStatus? status,
      @JsonKey(name: 'created_at') DateTime? createdAt,
      @JsonKey(name: 'updated_at') DateTime? updatedAt});

  $ExpenseCategoryCopyWith<$Res>? get category;
  $BudgetStatusCopyWith<$Res>? get status;
}

/// @nodoc
class _$BudgetCopyWithImpl<$Res, $Val extends Budget>
    implements $BudgetCopyWith<$Res> {
  _$BudgetCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? categoryId = null,
    Object? periodStart = null,
    Object? periodEnd = null,
    Object? limitAmount = null,
    Object? category = freezed,
    Object? status = freezed,
    Object? createdAt = freezed,
    Object? updatedAt = freezed,
  }) {
    return _then(_value.copyWith(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      categoryId: null == categoryId
          ? _value.categoryId
          : categoryId // ignore: cast_nullable_to_non_nullable
              as String,
      periodStart: null == periodStart
          ? _value.periodStart
          : periodStart // ignore: cast_nullable_to_non_nullable
              as DateTime,
      periodEnd: null == periodEnd
          ? _value.periodEnd
          : periodEnd // ignore: cast_nullable_to_non_nullable
              as DateTime,
      limitAmount: null == limitAmount
          ? _value.limitAmount
          : limitAmount // ignore: cast_nullable_to_non_nullable
              as double,
      category: freezed == category
          ? _value.category
          : category // ignore: cast_nullable_to_non_nullable
              as ExpenseCategory?,
      status: freezed == status
          ? _value.status
          : status // ignore: cast_nullable_to_non_nullable
              as BudgetStatus?,
      createdAt: freezed == createdAt
          ? _value.createdAt
          : createdAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      updatedAt: freezed == updatedAt
          ? _value.updatedAt
          : updatedAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
    ) as $Val);
  }

  @override
  @pragma('vm:prefer-inline')
  $ExpenseCategoryCopyWith<$Res>? get category {
    if (_value.category == null) {
      return null;
    }

    return $ExpenseCategoryCopyWith<$Res>(_value.category!, (value) {
      return _then(_value.copyWith(category: value) as $Val);
    });
  }

  @override
  @pragma('vm:prefer-inline')
  $BudgetStatusCopyWith<$Res>? get status {
    if (_value.status == null) {
      return null;
    }

    return $BudgetStatusCopyWith<$Res>(_value.status!, (value) {
      return _then(_value.copyWith(status: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$BudgetImplCopyWith<$Res> implements $BudgetCopyWith<$Res> {
  factory _$$BudgetImplCopyWith(
          _$BudgetImpl value, $Res Function(_$BudgetImpl) then) =
      __$$BudgetImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {String id,
      @JsonKey(name: 'category_id') String categoryId,
      @JsonKey(name: 'period_start') DateTime periodStart,
      @JsonKey(name: 'period_end') DateTime periodEnd,
      @JsonKey(name: 'limit_amount') double limitAmount,
      ExpenseCategory? category,
      BudgetStatus? status,
      @JsonKey(name: 'created_at') DateTime? createdAt,
      @JsonKey(name: 'updated_at') DateTime? updatedAt});

  @override
  $ExpenseCategoryCopyWith<$Res>? get category;
  @override
  $BudgetStatusCopyWith<$Res>? get status;
}

/// @nodoc
class __$$BudgetImplCopyWithImpl<$Res>
    extends _$BudgetCopyWithImpl<$Res, _$BudgetImpl>
    implements _$$BudgetImplCopyWith<$Res> {
  __$$BudgetImplCopyWithImpl(
      _$BudgetImpl _value, $Res Function(_$BudgetImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? categoryId = null,
    Object? periodStart = null,
    Object? periodEnd = null,
    Object? limitAmount = null,
    Object? category = freezed,
    Object? status = freezed,
    Object? createdAt = freezed,
    Object? updatedAt = freezed,
  }) {
    return _then(_$BudgetImpl(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      categoryId: null == categoryId
          ? _value.categoryId
          : categoryId // ignore: cast_nullable_to_non_nullable
              as String,
      periodStart: null == periodStart
          ? _value.periodStart
          : periodStart // ignore: cast_nullable_to_non_nullable
              as DateTime,
      periodEnd: null == periodEnd
          ? _value.periodEnd
          : periodEnd // ignore: cast_nullable_to_non_nullable
              as DateTime,
      limitAmount: null == limitAmount
          ? _value.limitAmount
          : limitAmount // ignore: cast_nullable_to_non_nullable
              as double,
      category: freezed == category
          ? _value.category
          : category // ignore: cast_nullable_to_non_nullable
              as ExpenseCategory?,
      status: freezed == status
          ? _value.status
          : status // ignore: cast_nullable_to_non_nullable
              as BudgetStatus?,
      createdAt: freezed == createdAt
          ? _value.createdAt
          : createdAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      updatedAt: freezed == updatedAt
          ? _value.updatedAt
          : updatedAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$BudgetImpl implements _Budget {
  const _$BudgetImpl(
      {required this.id,
      @JsonKey(name: 'category_id') required this.categoryId,
      @JsonKey(name: 'period_start') required this.periodStart,
      @JsonKey(name: 'period_end') required this.periodEnd,
      @JsonKey(name: 'limit_amount') required this.limitAmount,
      this.category,
      this.status,
      @JsonKey(name: 'created_at') this.createdAt,
      @JsonKey(name: 'updated_at') this.updatedAt});

  factory _$BudgetImpl.fromJson(Map<String, dynamic> json) =>
      _$$BudgetImplFromJson(json);

  @override
  final String id;
  @override
  @JsonKey(name: 'category_id')
  final String categoryId;
  @override
  @JsonKey(name: 'period_start')
  final DateTime periodStart;
  @override
  @JsonKey(name: 'period_end')
  final DateTime periodEnd;
  @override
  @JsonKey(name: 'limit_amount')
  final double limitAmount;
  @override
  final ExpenseCategory? category;
  @override
  final BudgetStatus? status;
  @override
  @JsonKey(name: 'created_at')
  final DateTime? createdAt;
  @override
  @JsonKey(name: 'updated_at')
  final DateTime? updatedAt;

  @override
  String toString() {
    return 'Budget(id: $id, categoryId: $categoryId, periodStart: $periodStart, periodEnd: $periodEnd, limitAmount: $limitAmount, category: $category, status: $status, createdAt: $createdAt, updatedAt: $updatedAt)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$BudgetImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.categoryId, categoryId) ||
                other.categoryId == categoryId) &&
            (identical(other.periodStart, periodStart) ||
                other.periodStart == periodStart) &&
            (identical(other.periodEnd, periodEnd) ||
                other.periodEnd == periodEnd) &&
            (identical(other.limitAmount, limitAmount) ||
                other.limitAmount == limitAmount) &&
            (identical(other.category, category) ||
                other.category == category) &&
            (identical(other.status, status) || other.status == status) &&
            (identical(other.createdAt, createdAt) ||
                other.createdAt == createdAt) &&
            (identical(other.updatedAt, updatedAt) ||
                other.updatedAt == updatedAt));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(runtimeType, id, categoryId, periodStart,
      periodEnd, limitAmount, category, status, createdAt, updatedAt);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$BudgetImplCopyWith<_$BudgetImpl> get copyWith =>
      __$$BudgetImplCopyWithImpl<_$BudgetImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$BudgetImplToJson(
      this,
    );
  }
}

abstract class _Budget implements Budget {
  const factory _Budget(
      {required final String id,
      @JsonKey(name: 'category_id') required final String categoryId,
      @JsonKey(name: 'period_start') required final DateTime periodStart,
      @JsonKey(name: 'period_end') required final DateTime periodEnd,
      @JsonKey(name: 'limit_amount') required final double limitAmount,
      final ExpenseCategory? category,
      final BudgetStatus? status,
      @JsonKey(name: 'created_at') final DateTime? createdAt,
      @JsonKey(name: 'updated_at') final DateTime? updatedAt}) = _$BudgetImpl;

  factory _Budget.fromJson(Map<String, dynamic> json) = _$BudgetImpl.fromJson;

  @override
  String get id;
  @override
  @JsonKey(name: 'category_id')
  String get categoryId;
  @override
  @JsonKey(name: 'period_start')
  DateTime get periodStart;
  @override
  @JsonKey(name: 'period_end')
  DateTime get periodEnd;
  @override
  @JsonKey(name: 'limit_amount')
  double get limitAmount;
  @override
  ExpenseCategory? get category;
  @override
  BudgetStatus? get status;
  @override
  @JsonKey(name: 'created_at')
  DateTime? get createdAt;
  @override
  @JsonKey(name: 'updated_at')
  DateTime? get updatedAt;
  @override
  @JsonKey(ignore: true)
  _$$BudgetImplCopyWith<_$BudgetImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

BudgetStatus _$BudgetStatusFromJson(Map<String, dynamic> json) {
  return _BudgetStatus.fromJson(json);
}

/// @nodoc
mixin _$BudgetStatus {
  double get spent => throw _privateConstructorUsedError;
  double get remaining => throw _privateConstructorUsedError;
  double get percentage => throw _privateConstructorUsedError;
  @JsonKey(name: 'is_exceeded')
  bool get isExceeded => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $BudgetStatusCopyWith<BudgetStatus> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $BudgetStatusCopyWith<$Res> {
  factory $BudgetStatusCopyWith(
          BudgetStatus value, $Res Function(BudgetStatus) then) =
      _$BudgetStatusCopyWithImpl<$Res, BudgetStatus>;
  @useResult
  $Res call(
      {double spent,
      double remaining,
      double percentage,
      @JsonKey(name: 'is_exceeded') bool isExceeded});
}

/// @nodoc
class _$BudgetStatusCopyWithImpl<$Res, $Val extends BudgetStatus>
    implements $BudgetStatusCopyWith<$Res> {
  _$BudgetStatusCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? spent = null,
    Object? remaining = null,
    Object? percentage = null,
    Object? isExceeded = null,
  }) {
    return _then(_value.copyWith(
      spent: null == spent
          ? _value.spent
          : spent // ignore: cast_nullable_to_non_nullable
              as double,
      remaining: null == remaining
          ? _value.remaining
          : remaining // ignore: cast_nullable_to_non_nullable
              as double,
      percentage: null == percentage
          ? _value.percentage
          : percentage // ignore: cast_nullable_to_non_nullable
              as double,
      isExceeded: null == isExceeded
          ? _value.isExceeded
          : isExceeded // ignore: cast_nullable_to_non_nullable
              as bool,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$BudgetStatusImplCopyWith<$Res>
    implements $BudgetStatusCopyWith<$Res> {
  factory _$$BudgetStatusImplCopyWith(
          _$BudgetStatusImpl value, $Res Function(_$BudgetStatusImpl) then) =
      __$$BudgetStatusImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {double spent,
      double remaining,
      double percentage,
      @JsonKey(name: 'is_exceeded') bool isExceeded});
}

/// @nodoc
class __$$BudgetStatusImplCopyWithImpl<$Res>
    extends _$BudgetStatusCopyWithImpl<$Res, _$BudgetStatusImpl>
    implements _$$BudgetStatusImplCopyWith<$Res> {
  __$$BudgetStatusImplCopyWithImpl(
      _$BudgetStatusImpl _value, $Res Function(_$BudgetStatusImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? spent = null,
    Object? remaining = null,
    Object? percentage = null,
    Object? isExceeded = null,
  }) {
    return _then(_$BudgetStatusImpl(
      spent: null == spent
          ? _value.spent
          : spent // ignore: cast_nullable_to_non_nullable
              as double,
      remaining: null == remaining
          ? _value.remaining
          : remaining // ignore: cast_nullable_to_non_nullable
              as double,
      percentage: null == percentage
          ? _value.percentage
          : percentage // ignore: cast_nullable_to_non_nullable
              as double,
      isExceeded: null == isExceeded
          ? _value.isExceeded
          : isExceeded // ignore: cast_nullable_to_non_nullable
              as bool,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$BudgetStatusImpl implements _BudgetStatus {
  const _$BudgetStatusImpl(
      {required this.spent,
      required this.remaining,
      required this.percentage,
      @JsonKey(name: 'is_exceeded') this.isExceeded = false});

  factory _$BudgetStatusImpl.fromJson(Map<String, dynamic> json) =>
      _$$BudgetStatusImplFromJson(json);

  @override
  final double spent;
  @override
  final double remaining;
  @override
  final double percentage;
  @override
  @JsonKey(name: 'is_exceeded')
  final bool isExceeded;

  @override
  String toString() {
    return 'BudgetStatus(spent: $spent, remaining: $remaining, percentage: $percentage, isExceeded: $isExceeded)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$BudgetStatusImpl &&
            (identical(other.spent, spent) || other.spent == spent) &&
            (identical(other.remaining, remaining) ||
                other.remaining == remaining) &&
            (identical(other.percentage, percentage) ||
                other.percentage == percentage) &&
            (identical(other.isExceeded, isExceeded) ||
                other.isExceeded == isExceeded));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode =>
      Object.hash(runtimeType, spent, remaining, percentage, isExceeded);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$BudgetStatusImplCopyWith<_$BudgetStatusImpl> get copyWith =>
      __$$BudgetStatusImplCopyWithImpl<_$BudgetStatusImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$BudgetStatusImplToJson(
      this,
    );
  }
}

abstract class _BudgetStatus implements BudgetStatus {
  const factory _BudgetStatus(
          {required final double spent,
          required final double remaining,
          required final double percentage,
          @JsonKey(name: 'is_exceeded') final bool isExceeded}) =
      _$BudgetStatusImpl;

  factory _BudgetStatus.fromJson(Map<String, dynamic> json) =
      _$BudgetStatusImpl.fromJson;

  @override
  double get spent;
  @override
  double get remaining;
  @override
  double get percentage;
  @override
  @JsonKey(name: 'is_exceeded')
  bool get isExceeded;
  @override
  @JsonKey(ignore: true)
  _$$BudgetStatusImplCopyWith<_$BudgetStatusImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
