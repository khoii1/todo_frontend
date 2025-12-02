part of 'event_bloc.dart';

abstract class EventEvent extends Equatable {
  const EventEvent();

  @override
  List<Object?> get props => [];
}

class LoadEvents extends EventEvent {
  final bool? upcomingOnly;
  final bool? pastOnly;
  final String? repeatRule;

  const LoadEvents({
    this.upcomingOnly,
    this.pastOnly,
    this.repeatRule,
  });

  @override
  List<Object?> get props => [upcomingOnly, pastOnly, repeatRule];
}

class LoadEventsWithCountdown extends EventEvent {
  final bool? upcomingOnly;
  final bool? pastOnly;
  final String? repeatRule;

  const LoadEventsWithCountdown({
    this.upcomingOnly,
    this.pastOnly,
    this.repeatRule,
  });

  @override
  List<Object?> get props => [upcomingOnly, pastOnly, repeatRule];
}

class CreateEvent extends EventEvent {
  final String title;
  final DateTime targetAt;
  final String? repeatRule;
  final String? note;
  final String? color;
  final String? icon;
  final String? imageUrl;

  const CreateEvent({
    required this.title,
    required this.targetAt,
    this.repeatRule,
    this.note,
    this.color,
    this.icon,
    this.imageUrl,
  });

  @override
  List<Object?> get props => [title, targetAt, repeatRule, note, color, icon, imageUrl];
}

class UpdateEvent extends EventEvent {
  final String id;
  final String? title;
  final DateTime? targetAt;
  final String? repeatRule;
  final String? note;
  final String? color;
  final String? icon;
  final String? imageUrl;

  const UpdateEvent({
    required this.id,
    this.title,
    this.targetAt,
    this.repeatRule,
    this.note,
    this.color,
    this.icon,
    this.imageUrl,
  });

  @override
  List<Object?> get props => [id, title, targetAt, repeatRule, note, color, icon, imageUrl];
}

class DeleteEvent extends EventEvent {
  final String id;

  const DeleteEvent(this.id);

  @override
  List<Object?> get props => [id];
}

