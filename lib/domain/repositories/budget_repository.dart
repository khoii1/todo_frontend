import 'package:dartz/dartz.dart';
import '../entities/budget.dart';

abstract class BudgetRepository {
  Future<Either<String, List<Budget>>> getAllBudgets({
    String? categoryId,
    bool? activeOnly,
  });

  Future<Either<String, List<Budget>>> getAllBudgetsWithStatus();

  Future<Either<String, Budget>> getBudgetById(String id);

  Future<Either<String, BudgetStatus>> getBudgetStatus(String id);

  Future<Either<String, Budget>> createBudget({
    required String categoryId,
    required DateTime periodStart,
    required DateTime periodEnd,
    required double limitAmount,
  });

  Future<Either<String, Budget>> updateBudget({
    required String id,
    DateTime? periodStart,
    DateTime? periodEnd,
    double? limitAmount,
  });

  Future<Either<String, void>> deleteBudget(String id);
}

