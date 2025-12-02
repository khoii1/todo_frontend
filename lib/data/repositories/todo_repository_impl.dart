import 'package:dartz/dartz.dart';
import '../../domain/entities/todo.dart';
import '../../domain/entities/tag.dart';
import '../../domain/repositories/todo_repository.dart';
import '../datasources/todo_remote_datasource.dart';
import '../datasources/local/todo_local_datasource.dart';
import '../../shared/utils/json_mapper.dart';

class TodoRepositoryImpl implements TodoRepository {
  final TodoRemoteDataSource _remoteDataSource;
  final TodoLocalDataSource _localDataSource;

  TodoRepositoryImpl(this._remoteDataSource, this._localDataSource);

  @override
  Future<Either<String, List<Todo>>> getAllTodos({
    bool? isCompleted,
    String? tagId,
    DateTime? dateFrom,
    DateTime? dateTo,
    int? priority,
  }) async {
    try {
      // Try remote first
      final remoteData = await _remoteDataSource.getAllTodos(
        isCompleted: isCompleted,
        tagId: tagId,
        dateFrom: dateFrom,
        dateTo: dateTo,
        priority: priority,
      );
      
      // Save to local database
      for (var json in remoteData) {
        final normalized = normalizeJson(json as Map<String, dynamic>);
        final todo = Todo.fromJson(normalized);
        await _saveTodoToLocal(todo);
      }
      
      final todos = remoteData
          .map(
            (json) =>
                Todo.fromJson(normalizeJson(json as Map<String, dynamic>)),
          )
          .toList();

      return Right(todos);
    } catch (e) {
      // If remote fails, try local
      try {
        final localData = await _localDataSource.getAllTodos(
          isCompleted: isCompleted,
          tagId: tagId,
          dateFrom: dateFrom,
          dateTo: dateTo,
          priority: priority,
        );
        
        final todos = localData
            .map((json) => _mapLocalDataToTodo(json))
            .toList();
        
        return Right(todos);
      } catch (localError) {
        return Left('Remote: ${e.toString()}, Local: ${localError.toString()}');
      }
    }
  }

  @override
  Future<Either<String, Todo>> getTodoById(String id) async {
    try {
      final data = await _remoteDataSource.getTodoById(id);
      final todo = Todo.fromJson(normalizeJson(data));
      await _saveTodoToLocal(todo);
      return Right(todo);
    } catch (e) {
      try {
        final localData = await _localDataSource.getTodoById(id);
        if (localData == null) {
          return Left('Todo not found');
        }
        final todo = _mapLocalDataToTodo(localData);
        return Right(todo);
      } catch (localError) {
        return Left(e.toString());
      }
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
      // Create on remote
      final remoteData = await _remoteDataSource.createTodo(
        title: title,
        note: note,
        priority: priority,
        dueDate: dueDate,
        tagIds: tagIds,
      );
      final todo = Todo.fromJson(normalizeJson(remoteData));
      
      // Save to local
      await _saveTodoToLocal(todo);
      
      return Right(todo);
    } catch (e) {
      // If remote fails, create locally with generated ID
      try {
        final id = DateTime.now().millisecondsSinceEpoch.toString();
        final localData = await _localDataSource.createTodo(
          id: id,
          title: title,
          note: note,
          priority: priority,
          dueDate: dueDate,
          tagIds: tagIds,
        );
        final todo = _mapLocalDataToTodo(localData);
        return Right(todo);
      } catch (localError) {
        return Left(e.toString());
      }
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
      final remoteData = await _remoteDataSource.updateTodo(
        id: id,
        title: title,
        note: note,
        priority: priority,
        dueDate: dueDate,
        isCompleted: isCompleted,
        tagIds: tagIds,
      );
      final todo = Todo.fromJson(normalizeJson(remoteData));
      await _saveTodoToLocal(todo);
      return Right(todo);
    } catch (e) {
      try {
        final localData = await _localDataSource.updateTodo(
          id: id,
          title: title,
          note: note,
          priority: priority,
          dueDate: dueDate,
          isCompleted: isCompleted,
          tagIds: tagIds,
        );
        final todo = _mapLocalDataToTodo(localData);
        return Right(todo);
      } catch (localError) {
        return Left(e.toString());
      }
    }
  }

  @override
  Future<Either<String, Todo>> toggleComplete(String id) async {
    try {
      final remoteData = await _remoteDataSource.toggleComplete(id);
      final todo = Todo.fromJson(normalizeJson(remoteData));
      await _saveTodoToLocal(todo);
      return Right(todo);
    } catch (e) {
      // Get current todo and toggle
      try {
        final current = await _localDataSource.getTodoById(id);
        if (current == null) {
          return Left('Todo not found');
        }
        final isCompleted = (current['is_completed'] as int) == 1;
        final localData = await _localDataSource.updateTodo(
          id: id,
          isCompleted: !isCompleted,
        );
        final todo = _mapLocalDataToTodo(localData);
        return Right(todo);
      } catch (localError) {
        return Left(e.toString());
      }
    }
  }

  @override
  Future<Either<String, void>> deleteTodo(String id) async {
    try {
      await _remoteDataSource.deleteTodo(id);
      await _localDataSource.deleteTodo(id);
      return const Right(null);
    } catch (e) {
      try {
        await _localDataSource.deleteTodo(id);
        return const Right(null);
      } catch (localError) {
        return Left(e.toString());
      }
    }
  }

  // Helper to save todo to local database
  Future<void> _saveTodoToLocal(Todo todo) async {
    try {
      // Check if exists
      final existing = await _localDataSource.getTodoById(todo.id);
      if (existing != null) {
        await _localDataSource.updateTodo(
          id: todo.id,
          title: todo.title,
          note: todo.note,
          priority: todo.priority,
          dueDate: todo.dueDate,
          isCompleted: todo.isCompleted,
          tagIds: todo.tags.map((t) => t.id).toList(),
        );
      } else {
        await _localDataSource.createTodo(
          id: todo.id,
          title: todo.title,
          note: todo.note,
          priority: todo.priority,
          dueDate: todo.dueDate,
          tagIds: todo.tags.map((t) => t.id).toList(),
          createdAt: todo.createdAt,
          updatedAt: todo.updatedAt,
        );
      }
    } catch (e) {
      // Silently fail - local storage is optional
    }
  }

  // Helper to map local database data to Todo entity
  Todo _mapLocalDataToTodo(Map<String, dynamic> json) {
    // Convert tags from List<Map> to List<Tag>
    List<Tag> tags = [];
    if (json['tags'] != null && json['tags'] is List) {
      tags = (json['tags'] as List)
          .map((tagJson) => Tag.fromJson(normalizeJson(tagJson as Map<String, dynamic>)))
          .toList();
    }
    
    // Convert is_completed from int to bool
    final isCompleted = (json['is_completed'] as int) == 1;
    
    // Parse dates
    DateTime? dueDate;
    if (json['due_date'] != null) {
      try {
        dueDate = DateTime.parse(json['due_date'] as String);
      } catch (e) {
        dueDate = null;
      }
    }
    
    DateTime? createdAt;
    if (json['created_at'] != null) {
      try {
        createdAt = DateTime.parse(json['created_at'] as String);
      } catch (e) {
        createdAt = null;
      }
    }
    
    DateTime? updatedAt;
    if (json['updated_at'] != null) {
      try {
        updatedAt = DateTime.parse(json['updated_at'] as String);
      } catch (e) {
        updatedAt = null;
      }
    }
    
    return Todo(
      id: json['id'] as String,
      title: json['title'] as String,
      note: json['note'] as String?,
      isCompleted: isCompleted,
      priority: json['priority'] as int? ?? 1,
      dueDate: dueDate,
      tags: tags,
      createdAt: createdAt,
      updatedAt: updatedAt,
    );
  }
}
