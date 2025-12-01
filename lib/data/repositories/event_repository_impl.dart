import 'package:dartz/dartz.dart';
import '../../domain/entities/event.dart';
import '../../domain/repositories/event_repository.dart';
import '../datasources/event_remote_datasource.dart';

class EventRepositoryImpl implements EventRepository {
  final EventRemoteDataSource _remoteDataSource;

  EventRepositoryImpl(this._remoteDataSource);

  @override
  Future<Either<String, List<Event>>> getAllEvents({
    bool? upcomingOnly,
    bool? pastOnly,
    String? repeatRule,
  }) async {
    try {
      final data = await _remoteDataSource.getAllEvents(
        upcomingOnly: upcomingOnly,
        pastOnly: pastOnly,
        repeatRule: repeatRule,
      );
      // Parse events - handle both UTC and local time formats
      final events = data.map((json) {
        final normalized = Map<String, dynamic>.from(json);
        if (normalized['target_at'] != null) {
          final dateString = normalized['target_at'] as String;
          if (dateString.endsWith('Z')) {
            // UTC time from backend - convert to local time for display
            // Parse as UTC, then convert to local timezone
            final utcDateTime = DateTime.parse(dateString);
            final localDateTime = utcDateTime.toLocal();
            // Convert to ISO string without timezone (local time)
            normalized['target_at'] = localDateTime.toIso8601String();
          }
          // If no Z, it's local time, parse directly (DateTime.parse handles it)
        }
        return Event.fromJson(normalized);
      }).toList();
      return Right(events);
    } catch (e) {
      return Left(e.toString());
    }
  }

  @override
  Future<Either<String, List<Event>>> getAllEventsWithCountdown({
    bool? upcomingOnly,
    bool? pastOnly,
    String? repeatRule,
  }) async {
    try {
      final data = await _remoteDataSource.getAllEventsWithCountdown(
        upcomingOnly: upcomingOnly,
        pastOnly: pastOnly,
        repeatRule: repeatRule,
      );
      // Parse events - handle both UTC and local time formats
      final events = data.map((json) {
        final normalized = Map<String, dynamic>.from(json);
        if (normalized['target_at'] != null) {
          final dateString = normalized['target_at'] as String;
          if (dateString.endsWith('Z')) {
            // UTC time from backend - convert to local time for display
            // Parse as UTC, then convert to local timezone
            final utcDateTime = DateTime.parse(dateString);
            final localDateTime = utcDateTime.toLocal();
            // Convert to ISO string without timezone (local time)
            normalized['target_at'] = localDateTime.toIso8601String();
          }
          // If no Z, it's local time, parse directly (DateTime.parse handles it)
        }
        return Event.fromJson(normalized);
      }).toList();
      return Right(events);
    } catch (e) {
      return Left(e.toString());
    }
  }

  @override
  Future<Either<String, Event>> getEventById(String id) async {
    try {
      final data = await _remoteDataSource.getEventById(id);
      // Fix date/time parsing - dates are stored as local time
      final normalized = Map<String, dynamic>.from(data);
      if (normalized['target_at'] != null) {
        final dateString = normalized['target_at'] as String;
        if (dateString.endsWith('Z')) {
          // UTC time from backend - parse as UTC then convert to local
          final utcDateTime = DateTime.parse(dateString).toUtc();
          final localDateTime = utcDateTime.toLocal();
          normalized['target_at'] = localDateTime.toIso8601String();
        }
        // If no Z, it's already local time, parse directly
      }
      return Right(Event.fromJson(normalized));
    } catch (e) {
      return Left(e.toString());
    }
  }

  @override
  Future<Either<String, EventCountdown>> getCountdown(String id) async {
    try {
      final data = await _remoteDataSource.getCountdown(id);
      return Right(EventCountdown.fromJson(data['countdown'] ?? data));
    } catch (e) {
      return Left(e.toString());
    }
  }

  @override
  Future<Either<String, Event>> createEvent({
    required String title,
    required DateTime targetAt,
    String? repeatRule,
    String? note,
    String? color,
    String? icon,
  }) async {
    try {
      final data = await _remoteDataSource.createEvent(
        title: title,
        targetAt: targetAt,
        repeatRule: repeatRule,
        note: note,
        color: color,
        icon: icon,
      );
      // Fix date/time parsing - dates are stored as local time
      final normalized = Map<String, dynamic>.from(data);
      if (normalized['target_at'] != null) {
        final dateString = normalized['target_at'] as String;
        if (dateString.endsWith('Z')) {
          // UTC time from backend - parse as UTC then convert to local
          final utcDateTime = DateTime.parse(dateString).toUtc();
          final localDateTime = utcDateTime.toLocal();
          normalized['target_at'] = localDateTime.toIso8601String();
        }
        // If no Z, it's already local time, parse directly
      }
      return Right(Event.fromJson(normalized));
    } catch (e) {
      return Left(e.toString());
    }
  }

  @override
  Future<Either<String, Event>> updateEvent({
    required String id,
    String? title,
    DateTime? targetAt,
    String? repeatRule,
    String? note,
    String? color,
    String? icon,
  }) async {
    try {
      final data = await _remoteDataSource.updateEvent(
        id: id,
        title: title,
        targetAt: targetAt,
        repeatRule: repeatRule,
        note: note,
        color: color,
        icon: icon,
      );
      // Fix date/time parsing - dates are stored as local time
      final normalized = Map<String, dynamic>.from(data);
      if (normalized['target_at'] != null) {
        final dateString = normalized['target_at'] as String;
        if (dateString.endsWith('Z')) {
          // UTC time from backend - parse as UTC then convert to local
          final utcDateTime = DateTime.parse(dateString).toUtc();
          final localDateTime = utcDateTime.toLocal();
          normalized['target_at'] = localDateTime.toIso8601String();
        }
        // If no Z, it's already local time, parse directly
      }
      return Right(Event.fromJson(normalized));
    } catch (e) {
      return Left(e.toString());
    }
  }

  @override
  Future<Either<String, void>> deleteEvent(String id) async {
    try {
      await _remoteDataSource.deleteEvent(id);
      return const Right(null);
    } catch (e) {
      return Left(e.toString());
    }
  }
}
