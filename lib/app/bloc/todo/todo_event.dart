part of 'todo_bloc.dart';

abstract class TodoEvent extends Equatable {
  const TodoEvent();

  @override
  List<Object?> get props => [];
}

class LoadTodos extends TodoEvent {
  final bool? isCompleted;
  final String? tagId;
  final DateTime? dateFrom;
  final DateTime? dateTo;
  final int? priority;

  const LoadTodos({
    this.isCompleted,
    this.tagId,
    this.dateFrom,
    this.dateTo,
    this.priority,
  });

  @override
  List<Object?> get props => [isCompleted, tagId, dateFrom, dateTo, priority];
}

class CreateTodo extends TodoEvent {
  final String title;
  final String? note;
  final int? priority;
  final DateTime? dueDate;
  final List<String>? tagIds;

  const CreateTodo({
    required this.title,
    this.note,
    this.priority,
    this.dueDate,
    this.tagIds,
  });

  @override
  List<Object?> get props => [title, note, priority, dueDate, tagIds];
}

class UpdateTodo extends TodoEvent {
  final String id;
  final String? title;
  final String? note;
  final int? priority;
  final DateTime? dueDate;
  final bool? isCompleted;
  final List<String>? tagIds;

  const UpdateTodo({
    required this.id,
    this.title,
    this.note,
    this.priority,
    this.dueDate,
    this.isCompleted,
    this.tagIds,
  });

  @override
  List<Object?> get props => [id, title, note, priority, dueDate, isCompleted, tagIds];
}

class ToggleTodoComplete extends TodoEvent {
  final String id;

  const ToggleTodoComplete(this.id);

  @override
  List<Object?> get props => [id];
}

class DeleteTodo extends TodoEvent {
  final String id;

  const DeleteTodo(this.id);

  @override
  List<Object?> get props => [id];
}

