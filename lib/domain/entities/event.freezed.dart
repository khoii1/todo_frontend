// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'event.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

Event _$EventFromJson(Map<String, dynamic> json) {
  return _Event.fromJson(json);
}

/// @nodoc
mixin _$Event {
  String get id => throw _privateConstructorUsedError;
  String get title => throw _privateConstructorUsedError;
  @JsonKey(name: 'target_at')
  DateTime get targetAt => throw _privateConstructorUsedError;
  @JsonKey(name: 'repeat_rule')
  String get repeatRule =>
      throw _privateConstructorUsedError; // "none", "yearly", "monthly", "weekly", "daily"
  String? get note => throw _privateConstructorUsedError;
  String? get color => throw _privateConstructorUsedError;
  String? get icon => throw _privateConstructorUsedError;
  @JsonKey(name: 'image_url')
  String? get imageUrl => throw _privateConstructorUsedError;
  EventCountdown? get countdown => throw _privateConstructorUsedError;
  @JsonKey(name: 'created_at')
  DateTime? get createdAt => throw _privateConstructorUsedError;
  @JsonKey(name: 'updated_at')
  DateTime? get updatedAt => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $EventCopyWith<Event> get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $EventCopyWith<$Res> {
  factory $EventCopyWith(Event value, $Res Function(Event) then) =
      _$EventCopyWithImpl<$Res, Event>;
  @useResult
  $Res call(
      {String id,
      String title,
      @JsonKey(name: 'target_at') DateTime targetAt,
      @JsonKey(name: 'repeat_rule') String repeatRule,
      String? note,
      String? color,
      String? icon,
      @JsonKey(name: 'image_url') String? imageUrl,
      EventCountdown? countdown,
      @JsonKey(name: 'created_at') DateTime? createdAt,
      @JsonKey(name: 'updated_at') DateTime? updatedAt});

  $EventCountdownCopyWith<$Res>? get countdown;
}

/// @nodoc
class _$EventCopyWithImpl<$Res, $Val extends Event>
    implements $EventCopyWith<$Res> {
  _$EventCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? title = null,
    Object? targetAt = null,
    Object? repeatRule = null,
    Object? note = freezed,
    Object? color = freezed,
    Object? icon = freezed,
    Object? imageUrl = freezed,
    Object? countdown = freezed,
    Object? createdAt = freezed,
    Object? updatedAt = freezed,
  }) {
    return _then(_value.copyWith(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      title: null == title
          ? _value.title
          : title // ignore: cast_nullable_to_non_nullable
              as String,
      targetAt: null == targetAt
          ? _value.targetAt
          : targetAt // ignore: cast_nullable_to_non_nullable
              as DateTime,
      repeatRule: null == repeatRule
          ? _value.repeatRule
          : repeatRule // ignore: cast_nullable_to_non_nullable
              as String,
      note: freezed == note
          ? _value.note
          : note // ignore: cast_nullable_to_non_nullable
              as String?,
      color: freezed == color
          ? _value.color
          : color // ignore: cast_nullable_to_non_nullable
              as String?,
      icon: freezed == icon
          ? _value.icon
          : icon // ignore: cast_nullable_to_non_nullable
              as String?,
      imageUrl: freezed == imageUrl
          ? _value.imageUrl
          : imageUrl // ignore: cast_nullable_to_non_nullable
              as String?,
      countdown: freezed == countdown
          ? _value.countdown
          : countdown // ignore: cast_nullable_to_non_nullable
              as EventCountdown?,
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
  $EventCountdownCopyWith<$Res>? get countdown {
    if (_value.countdown == null) {
      return null;
    }

    return $EventCountdownCopyWith<$Res>(_value.countdown!, (value) {
      return _then(_value.copyWith(countdown: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$EventImplCopyWith<$Res> implements $EventCopyWith<$Res> {
  factory _$$EventImplCopyWith(
          _$EventImpl value, $Res Function(_$EventImpl) then) =
      __$$EventImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {String id,
      String title,
      @JsonKey(name: 'target_at') DateTime targetAt,
      @JsonKey(name: 'repeat_rule') String repeatRule,
      String? note,
      String? color,
      String? icon,
      @JsonKey(name: 'image_url') String? imageUrl,
      EventCountdown? countdown,
      @JsonKey(name: 'created_at') DateTime? createdAt,
      @JsonKey(name: 'updated_at') DateTime? updatedAt});

  @override
  $EventCountdownCopyWith<$Res>? get countdown;
}

/// @nodoc
class __$$EventImplCopyWithImpl<$Res>
    extends _$EventCopyWithImpl<$Res, _$EventImpl>
    implements _$$EventImplCopyWith<$Res> {
  __$$EventImplCopyWithImpl(
      _$EventImpl _value, $Res Function(_$EventImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? title = null,
    Object? targetAt = null,
    Object? repeatRule = null,
    Object? note = freezed,
    Object? color = freezed,
    Object? icon = freezed,
    Object? imageUrl = freezed,
    Object? countdown = freezed,
    Object? createdAt = freezed,
    Object? updatedAt = freezed,
  }) {
    return _then(_$EventImpl(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      title: null == title
          ? _value.title
          : title // ignore: cast_nullable_to_non_nullable
              as String,
      targetAt: null == targetAt
          ? _value.targetAt
          : targetAt // ignore: cast_nullable_to_non_nullable
              as DateTime,
      repeatRule: null == repeatRule
          ? _value.repeatRule
          : repeatRule // ignore: cast_nullable_to_non_nullable
              as String,
      note: freezed == note
          ? _value.note
          : note // ignore: cast_nullable_to_non_nullable
              as String?,
      color: freezed == color
          ? _value.color
          : color // ignore: cast_nullable_to_non_nullable
              as String?,
      icon: freezed == icon
          ? _value.icon
          : icon // ignore: cast_nullable_to_non_nullable
              as String?,
      imageUrl: freezed == imageUrl
          ? _value.imageUrl
          : imageUrl // ignore: cast_nullable_to_non_nullable
              as String?,
      countdown: freezed == countdown
          ? _value.countdown
          : countdown // ignore: cast_nullable_to_non_nullable
              as EventCountdown?,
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
class _$EventImpl implements _Event {
  const _$EventImpl(
      {required this.id,
      required this.title,
      @JsonKey(name: 'target_at') required this.targetAt,
      @JsonKey(name: 'repeat_rule') this.repeatRule = 'none',
      this.note,
      this.color,
      this.icon,
      @JsonKey(name: 'image_url') this.imageUrl,
      this.countdown,
      @JsonKey(name: 'created_at') this.createdAt,
      @JsonKey(name: 'updated_at') this.updatedAt});

  factory _$EventImpl.fromJson(Map<String, dynamic> json) =>
      _$$EventImplFromJson(json);

  @override
  final String id;
  @override
  final String title;
  @override
  @JsonKey(name: 'target_at')
  final DateTime targetAt;
  @override
  @JsonKey(name: 'repeat_rule')
  final String repeatRule;
// "none", "yearly", "monthly", "weekly", "daily"
  @override
  final String? note;
  @override
  final String? color;
  @override
  final String? icon;
  @override
  @JsonKey(name: 'image_url')
  final String? imageUrl;
  @override
  final EventCountdown? countdown;
  @override
  @JsonKey(name: 'created_at')
  final DateTime? createdAt;
  @override
  @JsonKey(name: 'updated_at')
  final DateTime? updatedAt;

  @override
  String toString() {
    return 'Event(id: $id, title: $title, targetAt: $targetAt, repeatRule: $repeatRule, note: $note, color: $color, icon: $icon, imageUrl: $imageUrl, countdown: $countdown, createdAt: $createdAt, updatedAt: $updatedAt)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$EventImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.title, title) || other.title == title) &&
            (identical(other.targetAt, targetAt) ||
                other.targetAt == targetAt) &&
            (identical(other.repeatRule, repeatRule) ||
                other.repeatRule == repeatRule) &&
            (identical(other.note, note) || other.note == note) &&
            (identical(other.color, color) || other.color == color) &&
            (identical(other.icon, icon) || other.icon == icon) &&
            (identical(other.imageUrl, imageUrl) ||
                other.imageUrl == imageUrl) &&
            (identical(other.countdown, countdown) ||
                other.countdown == countdown) &&
            (identical(other.createdAt, createdAt) ||
                other.createdAt == createdAt) &&
            (identical(other.updatedAt, updatedAt) ||
                other.updatedAt == updatedAt));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(runtimeType, id, title, targetAt, repeatRule,
      note, color, icon, imageUrl, countdown, createdAt, updatedAt);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$EventImplCopyWith<_$EventImpl> get copyWith =>
      __$$EventImplCopyWithImpl<_$EventImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$EventImplToJson(
      this,
    );
  }
}

abstract class _Event implements Event {
  const factory _Event(
      {required final String id,
      required final String title,
      @JsonKey(name: 'target_at') required final DateTime targetAt,
      @JsonKey(name: 'repeat_rule') final String repeatRule,
      final String? note,
      final String? color,
      final String? icon,
      @JsonKey(name: 'image_url') final String? imageUrl,
      final EventCountdown? countdown,
      @JsonKey(name: 'created_at') final DateTime? createdAt,
      @JsonKey(name: 'updated_at') final DateTime? updatedAt}) = _$EventImpl;

  factory _Event.fromJson(Map<String, dynamic> json) = _$EventImpl.fromJson;

  @override
  String get id;
  @override
  String get title;
  @override
  @JsonKey(name: 'target_at')
  DateTime get targetAt;
  @override
  @JsonKey(name: 'repeat_rule')
  String get repeatRule;
  @override // "none", "yearly", "monthly", "weekly", "daily"
  String? get note;
  @override
  String? get color;
  @override
  String? get icon;
  @override
  @JsonKey(name: 'image_url')
  String? get imageUrl;
  @override
  EventCountdown? get countdown;
  @override
  @JsonKey(name: 'created_at')
  DateTime? get createdAt;
  @override
  @JsonKey(name: 'updated_at')
  DateTime? get updatedAt;
  @override
  @JsonKey(ignore: true)
  _$$EventImplCopyWith<_$EventImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

EventCountdown _$EventCountdownFromJson(Map<String, dynamic> json) {
  return _EventCountdown.fromJson(json);
}

/// @nodoc
mixin _$EventCountdown {
  @JsonKey(name: 'is_passed')
  bool get isPassed => throw _privateConstructorUsedError;
  int get days => throw _privateConstructorUsedError;
  int get hours => throw _privateConstructorUsedError;
  int get minutes => throw _privateConstructorUsedError;
  int get seconds => throw _privateConstructorUsedError;
  @JsonKey(name: 'total_seconds')
  int get totalSeconds => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $EventCountdownCopyWith<EventCountdown> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $EventCountdownCopyWith<$Res> {
  factory $EventCountdownCopyWith(
          EventCountdown value, $Res Function(EventCountdown) then) =
      _$EventCountdownCopyWithImpl<$Res, EventCountdown>;
  @useResult
  $Res call(
      {@JsonKey(name: 'is_passed') bool isPassed,
      int days,
      int hours,
      int minutes,
      int seconds,
      @JsonKey(name: 'total_seconds') int totalSeconds});
}

/// @nodoc
class _$EventCountdownCopyWithImpl<$Res, $Val extends EventCountdown>
    implements $EventCountdownCopyWith<$Res> {
  _$EventCountdownCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? isPassed = null,
    Object? days = null,
    Object? hours = null,
    Object? minutes = null,
    Object? seconds = null,
    Object? totalSeconds = null,
  }) {
    return _then(_value.copyWith(
      isPassed: null == isPassed
          ? _value.isPassed
          : isPassed // ignore: cast_nullable_to_non_nullable
              as bool,
      days: null == days
          ? _value.days
          : days // ignore: cast_nullable_to_non_nullable
              as int,
      hours: null == hours
          ? _value.hours
          : hours // ignore: cast_nullable_to_non_nullable
              as int,
      minutes: null == minutes
          ? _value.minutes
          : minutes // ignore: cast_nullable_to_non_nullable
              as int,
      seconds: null == seconds
          ? _value.seconds
          : seconds // ignore: cast_nullable_to_non_nullable
              as int,
      totalSeconds: null == totalSeconds
          ? _value.totalSeconds
          : totalSeconds // ignore: cast_nullable_to_non_nullable
              as int,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$EventCountdownImplCopyWith<$Res>
    implements $EventCountdownCopyWith<$Res> {
  factory _$$EventCountdownImplCopyWith(_$EventCountdownImpl value,
          $Res Function(_$EventCountdownImpl) then) =
      __$$EventCountdownImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {@JsonKey(name: 'is_passed') bool isPassed,
      int days,
      int hours,
      int minutes,
      int seconds,
      @JsonKey(name: 'total_seconds') int totalSeconds});
}

/// @nodoc
class __$$EventCountdownImplCopyWithImpl<$Res>
    extends _$EventCountdownCopyWithImpl<$Res, _$EventCountdownImpl>
    implements _$$EventCountdownImplCopyWith<$Res> {
  __$$EventCountdownImplCopyWithImpl(
      _$EventCountdownImpl _value, $Res Function(_$EventCountdownImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? isPassed = null,
    Object? days = null,
    Object? hours = null,
    Object? minutes = null,
    Object? seconds = null,
    Object? totalSeconds = null,
  }) {
    return _then(_$EventCountdownImpl(
      isPassed: null == isPassed
          ? _value.isPassed
          : isPassed // ignore: cast_nullable_to_non_nullable
              as bool,
      days: null == days
          ? _value.days
          : days // ignore: cast_nullable_to_non_nullable
              as int,
      hours: null == hours
          ? _value.hours
          : hours // ignore: cast_nullable_to_non_nullable
              as int,
      minutes: null == minutes
          ? _value.minutes
          : minutes // ignore: cast_nullable_to_non_nullable
              as int,
      seconds: null == seconds
          ? _value.seconds
          : seconds // ignore: cast_nullable_to_non_nullable
              as int,
      totalSeconds: null == totalSeconds
          ? _value.totalSeconds
          : totalSeconds // ignore: cast_nullable_to_non_nullable
              as int,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$EventCountdownImpl implements _EventCountdown {
  const _$EventCountdownImpl(
      {@JsonKey(name: 'is_passed') this.isPassed = false,
      this.days = 0,
      this.hours = 0,
      this.minutes = 0,
      this.seconds = 0,
      @JsonKey(name: 'total_seconds') this.totalSeconds = 0});

  factory _$EventCountdownImpl.fromJson(Map<String, dynamic> json) =>
      _$$EventCountdownImplFromJson(json);

  @override
  @JsonKey(name: 'is_passed')
  final bool isPassed;
  @override
  @JsonKey()
  final int days;
  @override
  @JsonKey()
  final int hours;
  @override
  @JsonKey()
  final int minutes;
  @override
  @JsonKey()
  final int seconds;
  @override
  @JsonKey(name: 'total_seconds')
  final int totalSeconds;

  @override
  String toString() {
    return 'EventCountdown(isPassed: $isPassed, days: $days, hours: $hours, minutes: $minutes, seconds: $seconds, totalSeconds: $totalSeconds)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$EventCountdownImpl &&
            (identical(other.isPassed, isPassed) ||
                other.isPassed == isPassed) &&
            (identical(other.days, days) || other.days == days) &&
            (identical(other.hours, hours) || other.hours == hours) &&
            (identical(other.minutes, minutes) || other.minutes == minutes) &&
            (identical(other.seconds, seconds) || other.seconds == seconds) &&
            (identical(other.totalSeconds, totalSeconds) ||
                other.totalSeconds == totalSeconds));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(
      runtimeType, isPassed, days, hours, minutes, seconds, totalSeconds);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$EventCountdownImplCopyWith<_$EventCountdownImpl> get copyWith =>
      __$$EventCountdownImplCopyWithImpl<_$EventCountdownImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$EventCountdownImplToJson(
      this,
    );
  }
}

abstract class _EventCountdown implements EventCountdown {
  const factory _EventCountdown(
          {@JsonKey(name: 'is_passed') final bool isPassed,
          final int days,
          final int hours,
          final int minutes,
          final int seconds,
          @JsonKey(name: 'total_seconds') final int totalSeconds}) =
      _$EventCountdownImpl;

  factory _EventCountdown.fromJson(Map<String, dynamic> json) =
      _$EventCountdownImpl.fromJson;

  @override
  @JsonKey(name: 'is_passed')
  bool get isPassed;
  @override
  int get days;
  @override
  int get hours;
  @override
  int get minutes;
  @override
  int get seconds;
  @override
  @JsonKey(name: 'total_seconds')
  int get totalSeconds;
  @override
  @JsonKey(ignore: true)
  _$$EventCountdownImplCopyWith<_$EventCountdownImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
