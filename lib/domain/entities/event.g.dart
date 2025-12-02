// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'event.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$EventImpl _$$EventImplFromJson(Map<String, dynamic> json) => _$EventImpl(
      id: json['id'] as String,
      title: json['title'] as String,
      targetAt: DateTime.parse(json['target_at'] as String),
      repeatRule: json['repeat_rule'] as String? ?? 'none',
      note: json['note'] as String?,
      color: json['color'] as String?,
      icon: json['icon'] as String?,
      imageUrl: json['image_url'] as String?,
      countdown: json['countdown'] == null
          ? null
          : EventCountdown.fromJson(json['countdown'] as Map<String, dynamic>),
      createdAt: json['created_at'] == null
          ? null
          : DateTime.parse(json['created_at'] as String),
      updatedAt: json['updated_at'] == null
          ? null
          : DateTime.parse(json['updated_at'] as String),
    );

Map<String, dynamic> _$$EventImplToJson(_$EventImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'title': instance.title,
      'target_at': instance.targetAt.toIso8601String(),
      'repeat_rule': instance.repeatRule,
      'note': instance.note,
      'color': instance.color,
      'icon': instance.icon,
      'image_url': instance.imageUrl,
      'countdown': instance.countdown,
      'created_at': instance.createdAt?.toIso8601String(),
      'updated_at': instance.updatedAt?.toIso8601String(),
    };

_$EventCountdownImpl _$$EventCountdownImplFromJson(Map<String, dynamic> json) =>
    _$EventCountdownImpl(
      isPassed: json['is_passed'] as bool? ?? false,
      days: (json['days'] as num?)?.toInt() ?? 0,
      hours: (json['hours'] as num?)?.toInt() ?? 0,
      minutes: (json['minutes'] as num?)?.toInt() ?? 0,
      seconds: (json['seconds'] as num?)?.toInt() ?? 0,
      totalSeconds: (json['total_seconds'] as num?)?.toInt() ?? 0,
    );

Map<String, dynamic> _$$EventCountdownImplToJson(
        _$EventCountdownImpl instance) =>
    <String, dynamic>{
      'is_passed': instance.isPassed,
      'days': instance.days,
      'hours': instance.hours,
      'minutes': instance.minutes,
      'seconds': instance.seconds,
      'total_seconds': instance.totalSeconds,
    };
