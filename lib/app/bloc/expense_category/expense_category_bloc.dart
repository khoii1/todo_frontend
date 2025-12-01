import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:equatable/equatable.dart';
import '../../../domain/entities/expense_category.dart';
import '../../../domain/repositories/expense_category_repository.dart';
import '../../../initializer/injection.dart';

part 'expense_category_event.dart';
part 'expense_category_state.dart';

class ExpenseCategoryBloc extends Bloc<ExpenseCategoryEvent, ExpenseCategoryState> {
  final ExpenseCategoryRepository _categoryRepository = getIt<ExpenseCategoryRepository>();

  ExpenseCategoryBloc() : super(ExpenseCategoryInitial()) {
    on<LoadCategories>(_onLoadCategories);
    on<CreateCategory>(_onCreateCategory);
    on<UpdateCategory>(_onUpdateCategory);
    on<DeleteCategory>(_onDeleteCategory);
  }

  Future<void> _onLoadCategories(
    LoadCategories event,
    Emitter<ExpenseCategoryState> emit,
  ) async {
    emit(ExpenseCategoryLoading());
    final result = await _categoryRepository.getAllCategories(type: event.type);
    result.fold(
      (error) => emit(ExpenseCategoryError(error)),
      (categories) => emit(ExpenseCategoryLoaded(categories)),
    );
  }

  Future<void> _onCreateCategory(
    CreateCategory event,
    Emitter<ExpenseCategoryState> emit,
  ) async {
    if (state is ExpenseCategoryLoaded) {
      final currentState = state as ExpenseCategoryLoaded;
      emit(ExpenseCategoryLoading());
      final result = await _categoryRepository.createCategory(
        name: event.name,
        type: event.type,
        icon: event.icon,
        color: event.color,
      );
      result.fold(
        (error) => emit(ExpenseCategoryError(error)),
        (category) => emit(ExpenseCategoryLoaded([...currentState.categories, category])),
      );
    }
  }

  Future<void> _onUpdateCategory(
    UpdateCategory event,
    Emitter<ExpenseCategoryState> emit,
  ) async {
    if (state is ExpenseCategoryLoaded) {
      final currentState = state as ExpenseCategoryLoaded;
      emit(ExpenseCategoryLoading());
      final result = await _categoryRepository.updateCategory(
        id: event.id,
        name: event.name,
        icon: event.icon,
        color: event.color,
      );
      result.fold(
        (error) => emit(ExpenseCategoryError(error)),
        (updatedCategory) {
          final updatedCategories = currentState.categories.map((c) {
            return c.id == updatedCategory.id ? updatedCategory : c;
          }).toList();
          emit(ExpenseCategoryLoaded(updatedCategories));
        },
      );
    }
  }

  Future<void> _onDeleteCategory(
    DeleteCategory event,
    Emitter<ExpenseCategoryState> emit,
  ) async {
    if (state is ExpenseCategoryLoaded) {
      final currentState = state as ExpenseCategoryLoaded;
      emit(ExpenseCategoryLoading());
      final result = await _categoryRepository.deleteCategory(event.id);
      result.fold(
        (error) => emit(ExpenseCategoryError(error)),
        (_) {
          final updatedCategories = currentState.categories
              .where((c) => c.id != event.id)
              .toList();
          emit(ExpenseCategoryLoaded(updatedCategories));
        },
      );
    }
  }
}

