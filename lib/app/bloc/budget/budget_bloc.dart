import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:equatable/equatable.dart';
import '../../../domain/entities/budget.dart';
import '../../../domain/repositories/budget_repository.dart';
import '../../../initializer/injection.dart';

part 'budget_event.dart';
part 'budget_state.dart';

class BudgetBloc extends Bloc<BudgetEvent, BudgetState> {
  final BudgetRepository _budgetRepository = getIt<BudgetRepository>();

  BudgetBloc() : super(BudgetInitial()) {
    on<LoadBudgets>(_onLoadBudgets);
    on<LoadBudgetsWithStatus>(_onLoadBudgetsWithStatus);
    on<CreateBudget>(_onCreateBudget);
    on<UpdateBudget>(_onUpdateBudget);
    on<DeleteBudget>(_onDeleteBudget);
  }

  Future<void> _onLoadBudgets(
    LoadBudgets event,
    Emitter<BudgetState> emit,
  ) async {
    emit(BudgetLoading());
    final result = await _budgetRepository.getAllBudgets(
      categoryId: event.categoryId,
      activeOnly: event.activeOnly,
    );
    result.fold(
      (error) => emit(BudgetError(error)),
      (budgets) => emit(BudgetLoaded(budgets)),
    );
  }

  Future<void> _onLoadBudgetsWithStatus(
    LoadBudgetsWithStatus event,
    Emitter<BudgetState> emit,
  ) async {
    emit(BudgetLoading());
    final result = await _budgetRepository.getAllBudgetsWithStatus();
    result.fold(
      (error) => emit(BudgetError(error)),
      (budgets) => emit(BudgetLoaded(budgets)),
    );
  }

  Future<void> _onCreateBudget(
    CreateBudget event,
    Emitter<BudgetState> emit,
  ) async {
    if (state is BudgetLoaded) {
      final currentState = state as BudgetLoaded;
      emit(BudgetLoading());
      final result = await _budgetRepository.createBudget(
        categoryId: event.categoryId,
        periodStart: event.periodStart,
        periodEnd: event.periodEnd,
        limitAmount: event.limitAmount,
      );
      result.fold(
        (error) => emit(BudgetError(error)),
        (budget) => emit(BudgetLoaded([...currentState.budgets, budget])),
      );
    }
  }

  Future<void> _onUpdateBudget(
    UpdateBudget event,
    Emitter<BudgetState> emit,
  ) async {
    if (state is BudgetLoaded) {
      final currentState = state as BudgetLoaded;
      emit(BudgetLoading());
      final result = await _budgetRepository.updateBudget(
        id: event.id,
        periodStart: event.periodStart,
        periodEnd: event.periodEnd,
        limitAmount: event.limitAmount,
      );
      result.fold(
        (error) => emit(BudgetError(error)),
        (updatedBudget) {
          final updatedBudgets = currentState.budgets.map((b) {
            return b.id == updatedBudget.id ? updatedBudget : b;
          }).toList();
          emit(BudgetLoaded(updatedBudgets));
        },
      );
    }
  }

  Future<void> _onDeleteBudget(
    DeleteBudget event,
    Emitter<BudgetState> emit,
  ) async {
    if (state is BudgetLoaded) {
      final currentState = state as BudgetLoaded;
      emit(BudgetLoading());
      final result = await _budgetRepository.deleteBudget(event.id);
      result.fold(
        (error) => emit(BudgetError(error)),
        (_) {
          final updatedBudgets = currentState.budgets
              .where((b) => b.id != event.id)
              .toList();
          emit(BudgetLoaded(updatedBudgets));
        },
      );
    }
  }
}

