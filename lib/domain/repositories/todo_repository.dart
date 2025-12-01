import 'package:dartz/dartz.dart';
import '../entities/todo.dart';

abstract class TodoRepository {
  Future<Either<String, List<Todo>>> getAllTodos({
    bool? isCompleted,
    String? tagId,
    DateTime? dateFrom,
    DateTime? dateTo,
    int? priority,
  });

  Future<Either<String, Todo>> getTodoById(String id);

  Future<Either<String, Todo>> createTodo({
    required String title,
    String? note,
    int? priority,
    DateTime? dueDate,
    List<String>? tagIds,
  });

  Future<Either<String, Todo>> updateTodo({
    required String id,
    String? title,
    String? note,
    int? priority,
    DateTime? dueDate,
    bool? isCompleted,
    List<String>? tagIds,
  });

  Future<Either<String, Todo>> toggleComplete(String id);

  Future<Either<String, void>> deleteTodo(String id);
}

