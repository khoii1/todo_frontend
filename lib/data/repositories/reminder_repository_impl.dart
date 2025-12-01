import 'package:dartz/dartz.dart';
import '../../domain/entities/reminder.dart';
import '../../domain/repositories/reminder_repository.dart';
import '../datasources/reminder_remote_datasource.dart';

class ReminderRepositoryImpl implements ReminderRepository {
  final ReminderRemoteDataSource _remoteDataSource;

  ReminderRepositoryImpl(this._remoteDataSource);

  @override
  Future<Either<String, List<Reminder>>> getAllReminders({
    String? entityType,
    bool? isActive,
  }) async {
    try {
      final data = await _remoteDataSource.getAllReminders(
        entityType: entityType,
        isActive: isActive,
      );
      return Right(data.map((json) => Reminder.fromJson(json)).toList());
    } catch (e) {
      return Left(e.toString());
    }
  }

  @override
  Future<Either<String, List<Reminder>>> getUpcomingReminders({
    int limit = 10,
  }) async {
    try {
      final data = await _remoteDataSource.getUpcomingReminders(limit: limit);
      return Right(data.map((json) => Reminder.fromJson(json)).toList());
    } catch (e) {
      return Left(e.toString());
    }
  }

  @override
  Future<Either<String, Reminder>> getReminderById(String id) async {
    try {
      final data = await _remoteDataSource.getReminderById(id);
      return Right(Reminder.fromJson(data));
    } catch (e) {
      return Left(e.toString());
    }
  }

  @override
  Future<Either<String, Reminder>> createReminder({
    required String entityType,
    required String entityId,
    required DateTime remindAt,
  }) async {
    try {
      final data = await _remoteDataSource.createReminder(
        entityType: entityType,
        entityId: entityId,
        remindAt: remindAt,
      );
      return Right(Reminder.fromJson(data));
    } catch (e) {
      return Left(e.toString());
    }
  }

  @override
  Future<Either<String, Reminder>> updateReminder({
    required String id,
    DateTime? remindAt,
    bool? isActive,
  }) async {
    try {
      final data = await _remoteDataSource.updateReminder(
        id: id,
        remindAt: remindAt,
        isActive: isActive,
      );
      return Right(Reminder.fromJson(data));
    } catch (e) {
      return Left(e.toString());
    }
  }

  @override
  Future<Either<String, void>> deleteReminder(String id) async {
    try {
      await _remoteDataSource.deleteReminder(id);
      return const Right(null);
    } catch (e) {
      return Left(e.toString());
    }
  }
}

