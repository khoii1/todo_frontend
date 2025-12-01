import 'package:dartz/dartz.dart';
import '../../domain/entities/todo.dart';
import '../../domain/repositories/todo_repository.dart';
import '../datasources/todo_remote_datasource.dart';
import '../../shared/utils/json_mapper.dart';

class TodoRepositoryImpl implements TodoRepository {
  final TodoRemoteDataSource _remoteDataSource;

  TodoRepositoryImpl(this._remoteDataSource);

  @override
  Future<Either<String, List<Todo>>> getAllTodos({
    bool? isCompleted,
    String? tagId,
    DateTime? dateFrom,
    DateTime? dateTo,
    int? priority,
  }) async {
    try {
      final data = await _remoteDataSource.getAllTodos(
        isCompleted: isCompleted,
        tagId: tagId,
        dateFrom: dateFrom,
        dateTo: dateTo,
        priority: priority,
      );
      return Right(data.map((json) => Todo.fromJson(normalizeJson(json as Map<String, dynamic>))).toList());
    } catch (e) {
      return Left(e.toString());
    }
  }

  @override
  Future<Either<String, Todo>> getTodoById(String id) async {
    try {
      final data = await _remoteDataSource.getTodoById(id);
      return Right(Todo.fromJson(normalizeJson(data)));
    } catch (e) {
      return Left(e.toString());
    }
  }

  @override
  Future<Either<String, Todo>> createTodo({
    required String title,
    String? note,
    int? priority,
    DateTime? dueDate,
    List<String>? tagIds,
  }) async {
    try {
      final data = await _remoteDataSource.createTodo(
        title: title,
        note: note,
        priority: priority,
        dueDate: dueDate,
        tagIds: tagIds,
      );
      return Right(Todo.fromJson(normalizeJson(data)));
    } catch (e) {
      return Left(e.toString());
    }
  }

  @override
  Future<Either<String, Todo>> updateTodo({
    required String id,
    String? title,
    String? note,
    int? priority,
    DateTime? dueDate,
    bool? isCompleted,
    List<String>? tagIds,
  }) async {
    try {
      final data = await _remoteDataSource.updateTodo(
        id: id,
        title: title,
        note: note,
        priority: priority,
        dueDate: dueDate,
        isCompleted: isCompleted,
        tagIds: tagIds,
      );
      return Right(Todo.fromJson(normalizeJson(data)));
    } catch (e) {
      return Left(e.toString());
    }
  }

  @override
  Future<Either<String, Todo>> toggleComplete(String id) async {
    try {
      final data = await _remoteDataSource.toggleComplete(id);
      return Right(Todo.fromJson(normalizeJson(data)));
    } catch (e) {
      return Left(e.toString());
    }
  }

  @override
  Future<Either<String, void>> deleteTodo(String id) async {
    try {
      await _remoteDataSource.deleteTodo(id);
      return const Right(null);
    } catch (e) {
      return Left(e.toString());
    }
  }
}

