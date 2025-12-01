import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:equatable/equatable.dart';
import '../../../domain/entities/todo.dart';
import '../../../domain/repositories/todo_repository.dart';
import '../../../initializer/injection.dart';

part 'todo_event.dart';
part 'todo_state.dart';

class TodoBloc extends Bloc<TodoEvent, TodoState> {
  final TodoRepository _todoRepository = getIt<TodoRepository>();

  TodoBloc() : super(TodoInitial()) {
    on<LoadTodos>(_onLoadTodos);
    on<CreateTodo>(_onCreateTodo);
    on<UpdateTodo>(_onUpdateTodo);
    on<ToggleTodoComplete>(_onToggleTodoComplete);
    on<DeleteTodo>(_onDeleteTodo);
  }

  Future<void> _onLoadTodos(
    LoadTodos event,
    Emitter<TodoState> emit,
  ) async {
    emit(TodoLoading());
    final result = await _todoRepository.getAllTodos(
      isCompleted: event.isCompleted,
      tagId: event.tagId,
      dateFrom: event.dateFrom,
      dateTo: event.dateTo,
      priority: event.priority,
    );
    result.fold(
      (error) => emit(TodoError(error)),
      (todos) => emit(TodoLoaded(todos)),
    );
  }

  Future<void> _onCreateTodo(
    CreateTodo event,
    Emitter<TodoState> emit,
  ) async {
    if (state is TodoLoaded) {
      final currentState = state as TodoLoaded;
      emit(TodoLoading());
      final result = await _todoRepository.createTodo(
        title: event.title,
        note: event.note,
        priority: event.priority,
        dueDate: event.dueDate,
        tagIds: event.tagIds,
      );
      result.fold(
        (error) => emit(TodoError(error)),
        (todo) => emit(TodoLoaded([...currentState.todos, todo])),
      );
    }
  }

  Future<void> _onUpdateTodo(
    UpdateTodo event,
    Emitter<TodoState> emit,
  ) async {
    if (state is TodoLoaded) {
      final currentState = state as TodoLoaded;
      emit(TodoLoading());
      final result = await _todoRepository.updateTodo(
        id: event.id,
        title: event.title,
        note: event.note,
        priority: event.priority,
        dueDate: event.dueDate,
        isCompleted: event.isCompleted,
        tagIds: event.tagIds,
      );
      result.fold(
        (error) => emit(TodoError(error)),
        (updatedTodo) {
          final updatedTodos = currentState.todos.map((todo) {
            return todo.id == updatedTodo.id ? updatedTodo : todo;
          }).toList();
          emit(TodoLoaded(updatedTodos));
        },
      );
    }
  }

  Future<void> _onToggleTodoComplete(
    ToggleTodoComplete event,
    Emitter<TodoState> emit,
  ) async {
    if (state is TodoLoaded) {
      final currentState = state as TodoLoaded;
      emit(TodoLoading());
      final result = await _todoRepository.toggleComplete(event.id);
      result.fold(
        (error) => emit(TodoError(error)),
        (updatedTodo) {
          final updatedTodos = currentState.todos.map((todo) {
            return todo.id == updatedTodo.id ? updatedTodo : todo;
          }).toList();
          emit(TodoLoaded(updatedTodos));
        },
      );
    }
  }

  Future<void> _onDeleteTodo(
    DeleteTodo event,
    Emitter<TodoState> emit,
  ) async {
    if (state is TodoLoaded) {
      final currentState = state as TodoLoaded;
      emit(TodoLoading());
      final result = await _todoRepository.deleteTodo(event.id);
      result.fold(
        (error) => emit(TodoError(error)),
        (_) {
          final updatedTodos = currentState.todos
              .where((todo) => todo.id != event.id)
              .toList();
          emit(TodoLoaded(updatedTodos));
        },
      );
    }
  }
}

