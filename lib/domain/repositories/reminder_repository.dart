import 'package:dartz/dartz.dart';
import '../entities/reminder.dart';

abstract class ReminderRepository {
  Future<Either<String, List<Reminder>>> getAllReminders({
    String? entityType,
    bool? isActive,
  });

  Future<Either<String, List<Reminder>>> getUpcomingReminders({
    int limit = 10,
  });

  Future<Either<String, Reminder>> getReminderById(String id);

  Future<Either<String, Reminder>> createReminder({
    required String entityType,
    required String entityId,
    required DateTime remindAt,
  });

  Future<Either<String, Reminder>> updateReminder({
    required String id,
    DateTime? remindAt,
    bool? isActive,
  });

  Future<Either<String, void>> deleteReminder(String id);
}

