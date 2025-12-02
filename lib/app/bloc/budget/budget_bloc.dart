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
    emit(BudgetLoading());
    final result = await _budgetRepository.createBudget(
      categoryId: event.categoryId,
      periodStart: event.periodStart,
      periodEnd: event.periodEnd,
      limitAmount: event.limitAmount,
    );

    String? errorMessage;
    result.fold((error) => errorMessage = error, (budget) => null);

    if (errorMessage != null) {
      emit(BudgetError(errorMessage!));
      return;
    }

    // Reload all budgets with status to ensure data is fresh
    final reloadResult = await _budgetRepository.getAllBudgetsWithStatus();
    reloadResult.fold(
      (error) => emit(BudgetError(error)),
      (budgets) => emit(BudgetLoaded(budgets)),
    );
  }

  Future<void> _onUpdateBudget(
    UpdateBudget event,
    Emitter<BudgetState> emit,
  ) async {
    emit(BudgetLoading());
    final result = await _budgetRepository.updateBudget(
      id: event.id,
      periodStart: event.periodStart,
      periodEnd: event.periodEnd,
      limitAmount: event.limitAmount,
    );

    String? errorMessage;
    result.fold((error) => errorMessage = error, (budget) => null);

    if (errorMessage != null) {
      emit(BudgetError(errorMessage!));
      return;
    }

    // Reload all budgets with status to ensure data is fresh
    final reloadResult = await _budgetRepository.getAllBudgetsWithStatus();
    reloadResult.fold(
      (error) => emit(BudgetError(error)),
      (budgets) => emit(BudgetLoaded(budgets)),
    );
  }

  Future<void> _onDeleteBudget(
    DeleteBudget event,
    Emitter<BudgetState> emit,
  ) async {
    emit(BudgetLoading());
    final result = await _budgetRepository.deleteBudget(event.id);

    String? errorMessage;
    result.fold((error) => errorMessage = error, (_) => null);

    if (errorMessage != null) {
      emit(BudgetError(errorMessage!));
      return;
    }

    // Reload all budgets with status to ensure data is fresh
    final reloadResult = await _budgetRepository.getAllBudgetsWithStatus();
    reloadResult.fold(
      (error) => emit(BudgetError(error)),
      (budgets) => emit(BudgetLoaded(budgets)),
    );
  }
}
