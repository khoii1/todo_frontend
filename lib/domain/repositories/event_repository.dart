import 'package:dartz/dartz.dart';
import '../entities/event.dart';

abstract class EventRepository {
  Future<Either<String, List<Event>>> getAllEvents({
    bool? upcomingOnly,
    bool? pastOnly,
    String? repeatRule,
  });

  Future<Either<String, List<Event>>> getAllEventsWithCountdown({
    bool? upcomingOnly,
    bool? pastOnly,
    String? repeatRule,
  });

  Future<Either<String, Event>> getEventById(String id);

  Future<Either<String, EventCountdown>> getCountdown(String id);

  Future<Either<String, Event>> createEvent({
    required String title,
    required DateTime targetAt,
    String? repeatRule,
    String? note,
    String? color,
    String? icon,
    String? imageUrl,
  });

  Future<Either<String, Event>> updateEvent({
    required String id,
    String? title,
    DateTime? targetAt,
    String? repeatRule,
    String? note,
    String? color,
    String? icon,
    String? imageUrl,
  });

  Future<Either<String, void>> deleteEvent(String id);
}

