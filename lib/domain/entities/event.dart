import 'package:freezed_annotation/freezed_annotation.dart';

part 'event.freezed.dart';
part 'event.g.dart';

@freezed
class Event with _$Event {
  const factory Event({
    required String id,
    required String title,
    @JsonKey(name: 'target_at') required DateTime targetAt,
    @JsonKey(name: 'repeat_rule') @Default('none') String repeatRule, // "none", "yearly", "monthly", "weekly", "daily"
    String? note,
    String? color,
    String? icon,
    @JsonKey(name: 'image_url') String? imageUrl,
    EventCountdown? countdown,
    @JsonKey(name: 'created_at') DateTime? createdAt,
    @JsonKey(name: 'updated_at') DateTime? updatedAt,
  }) = _Event;

  factory Event.fromJson(Map<String, dynamic> json) => _$EventFromJson(json);
}

@freezed
class EventCountdown with _$EventCountdown {
  const factory EventCountdown({
    @JsonKey(name: 'is_passed') @Default(false) bool isPassed,
    @Default(0) int days,
    @Default(0) int hours,
    @Default(0) int minutes,
    @Default(0) int seconds,
    @JsonKey(name: 'total_seconds') @Default(0) int totalSeconds,
  }) = _EventCountdown;

  factory EventCountdown.fromJson(Map<String, dynamic> json) =>
      _$EventCountdownFromJson(json);
}

