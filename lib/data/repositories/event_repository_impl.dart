import 'package:dartz/dartz.dart';
import '../../domain/entities/event.dart';
import '../../domain/repositories/event_repository.dart';
import '../datasources/event_remote_datasource.dart';
import '../datasources/local/event_local_datasource.dart';

class EventRepositoryImpl implements EventRepository {
  final EventRemoteDataSource _remoteDataSource;
  final EventLocalDataSource _localDataSource;

  EventRepositoryImpl(this._remoteDataSource, this._localDataSource);

  @override
  Future<Either<String, List<Event>>> getAllEvents({
    bool? upcomingOnly,
    bool? pastOnly,
    String? repeatRule,
  }) async {
    try {
      // Try remote first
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
      
      // Save all events to local database (after parsing, non-blocking)
      // Use catchError to ensure it doesn't block the main flow
      for (final event in events) {
        _saveEventToLocal(event).catchError((e) {
          // Silently ignore errors - local storage is optional
        });
      }
      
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
      
      // Save all events to local database (after parsing, non-blocking)
      // Use unawaited to ensure it doesn't block the main flow
      for (final event in events) {
        _saveEventToLocal(event).catchError((e) {
          // Silently ignore errors - local storage is optional
        });
      }
      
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
      final event = Event.fromJson(normalized);
      // Save to local database (non-blocking)
      _saveEventToLocal(event).catchError((e) {
        // Silently ignore errors - local storage is optional
      });
      return Right(event);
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
    String? imageUrl,
  }) async {
    try {
      // Create on remote
      final data = await _remoteDataSource.createEvent(
        title: title,
        targetAt: targetAt,
        repeatRule: repeatRule,
        note: note,
        color: color,
        icon: icon,
        imageUrl: imageUrl,
      );
      
      // Fix date/time parsing - dates are stored as local time
      final normalized = Map<String, dynamic>.from(data);
      try {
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
      } catch (e) {
        // If parsing fails, try to use the original value
      }
      
      Event event;
      try {
        event = Event.fromJson(normalized);
      } catch (e) {
        return Left('Lỗi khi parse dữ liệu sự kiện: $e');
      }
      
      // Save to local database (non-blocking)
      _saveEventToLocal(event).catchError((e) {
        // Silently ignore errors - local storage is optional
      });
      return Right(event);
    } catch (e, stackTrace) {
      return Left('Lỗi khi tạo sự kiện: $e');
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
    String? imageUrl,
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
        imageUrl: imageUrl,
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
      final event = Event.fromJson(normalized);
      // Save to local database (non-blocking)
      _saveEventToLocal(event).catchError((e) {
        // Silently ignore errors - local storage is optional
      });
      return Right(event);
    } catch (e) {
      return Left(e.toString());
    }
  }

  @override
  Future<Either<String, void>> deleteEvent(String id) async {
    try {
      await _remoteDataSource.deleteEvent(id);
      await _localDataSource.deleteEvent(id);
      return const Right(null);
    } catch (e) {
      return Left(e.toString());
    }
  }

  // Helper to save event to local database
  Future<void> _saveEventToLocal(Event event) async {
    try {
      // Convert targetAt back to UTC for storage (to match backend format)
      // Event.targetAt is in local time after parsing, but we need to store it as UTC
      DateTime targetAtUtc = event.targetAt.toUtc();
      
      // Check if exists
      final existing = await _localDataSource.getEventById(event.id);
      if (existing != null) {
        await _localDataSource.updateEvent(
          id: event.id,
          title: event.title,
          targetAt: targetAtUtc,
          repeatRule: event.repeatRule,
          note: event.note,
          color: event.color,
          icon: event.icon,
        );
      } else {
        await _localDataSource.createEvent(
          id: event.id,
          title: event.title,
          targetAt: targetAtUtc,
          repeatRule: event.repeatRule,
          note: event.note,
          color: event.color,
          icon: event.icon,
          createdAt: event.createdAt?.toUtc(),
          updatedAt: event.updatedAt?.toUtc(),
        );
      }
    } catch (e) {
      // Silently fail - local storage is optional
    }
  }

}
