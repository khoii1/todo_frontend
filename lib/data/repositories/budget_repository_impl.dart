import 'package:dartz/dartz.dart';
import '../../domain/entities/budget.dart';
import '../../domain/repositories/budget_repository.dart';
import '../datasources/budget_remote_datasource.dart';
import '../../shared/utils/json_mapper.dart';

class BudgetRepositoryImpl implements BudgetRepository {
  final BudgetRemoteDataSource _remoteDataSource;

  BudgetRepositoryImpl(this._remoteDataSource);

  @override
  Future<Either<String, List<Budget>>> getAllBudgets({
    String? categoryId,
    bool? activeOnly,
  }) async {
    try {
      final data = await _remoteDataSource.getAllBudgets(
        categoryId: categoryId,
        activeOnly: activeOnly,
      );
      // Validate and parse budgets
      final validBudgets = <Budget>[];
      for (final json in data) {
        try {
          final normalized = normalizeJson(json as Map<String, dynamic>);

          // Validate required fields
          if (normalized['id'] == null || normalized['id'].toString().isEmpty) {
            continue;
          }
          if (normalized['category_id'] == null ||
              normalized['category_id'].toString().isEmpty) {
            continue;
          }
          if (normalized['period_start'] == null ||
              normalized['period_start'].toString().isEmpty) {
            continue;
          }
          if (normalized['period_end'] == null ||
              normalized['period_end'].toString().isEmpty) {
            continue;
          }
          if (normalized['limit_amount'] == null) {
            continue;
          }

          // Ensure required fields are correct types
          normalized['id'] = normalized['id'].toString();
          normalized['category_id'] = normalized['category_id'].toString();

          // Validate category if present
          if (normalized['category'] != null) {
            final category = normalized['category'] as Map<String, dynamic>?;
            if (category != null) {
              if (category['id'] == null ||
                  category['id'].toString().isEmpty ||
                  category['name'] == null ||
                  category['name'].toString().isEmpty ||
                  category['type'] == null ||
                  category['type'].toString().isEmpty) {
                normalized['category'] = null;
              } else {
                category['id'] = category['id'].toString();
                category['name'] = category['name'].toString();
                category['type'] = category['type'].toString();
              }
            }
          }

          validBudgets.add(Budget.fromJson(normalized));
        } catch (e) {
          continue;
        }
      }

      return Right(validBudgets);
    } catch (e) {
      return Left(e.toString());
    }
  }

  @override
  Future<Either<String, List<Budget>>> getAllBudgetsWithStatus() async {
    try {
      final data = await _remoteDataSource.getAllBudgetsWithStatus();
      // Validate and parse budgets
      final validBudgets = <Budget>[];
      for (final json in data) {
        try {
          final normalized = normalizeJson(json as Map<String, dynamic>);

          // Validate required fields
          if (normalized['id'] == null || normalized['id'].toString().isEmpty) {
            continue;
          }
          if (normalized['category_id'] == null ||
              normalized['category_id'].toString().isEmpty) {
            continue;
          }
          if (normalized['period_start'] == null ||
              normalized['period_start'].toString().isEmpty) {
            continue;
          }
          if (normalized['period_end'] == null ||
              normalized['period_end'].toString().isEmpty) {
            continue;
          }
          if (normalized['limit_amount'] == null) {
            continue;
          }

          // Ensure required fields are correct types
          normalized['id'] = normalized['id'].toString();
          normalized['category_id'] = normalized['category_id'].toString();

          // Validate category if present
          if (normalized['category'] != null) {
            final category = normalized['category'] as Map<String, dynamic>?;
            if (category != null) {
              if (category['id'] == null ||
                  category['id'].toString().isEmpty ||
                  category['name'] == null ||
                  category['name'].toString().isEmpty ||
                  category['type'] == null ||
                  category['type'].toString().isEmpty) {
                normalized['category'] = null;
              } else {
                category['id'] = category['id'].toString();
                category['name'] = category['name'].toString();
                category['type'] = category['type'].toString();
              }
            }
          }

          validBudgets.add(Budget.fromJson(normalized));
        } catch (e) {
          continue;
        }
      }

      return Right(validBudgets);
    } catch (e) {
      return Left(e.toString());
    }
  }

  @override
  Future<Either<String, Budget>> getBudgetById(String id) async {
    try {
      final data = await _remoteDataSource.getBudgetById(id);
      final normalized = normalizeJson(data);

      // Validate required fields
      if (normalized['id'] == null || normalized['id'].toString().isEmpty) {
        return Left('Budget missing id');
      }
      if (normalized['category_id'] == null ||
          normalized['category_id'].toString().isEmpty) {
        return Left('Budget missing category_id');
      }
      if (normalized['period_start'] == null ||
          normalized['period_start'].toString().isEmpty) {
        return Left('Budget missing period_start');
      }
      if (normalized['period_end'] == null ||
          normalized['period_end'].toString().isEmpty) {
        return Left('Budget missing period_end');
      }
      if (normalized['limit_amount'] == null) {
        return Left('Budget missing limit_amount');
      }

      // Ensure required fields are correct types
      normalized['id'] = normalized['id'].toString();
      normalized['category_id'] = normalized['category_id'].toString();

      // Validate category if present
      if (normalized['category'] != null) {
        final category = normalized['category'] as Map<String, dynamic>?;
        if (category != null) {
          if (category['id'] == null ||
              category['id'].toString().isEmpty ||
              category['name'] == null ||
              category['name'].toString().isEmpty ||
              category['type'] == null ||
              category['type'].toString().isEmpty) {
            normalized['category'] = null;
          } else {
            category['id'] = category['id'].toString();
            category['name'] = category['name'].toString();
            category['type'] = category['type'].toString();
          }
        }
      }

      return Right(Budget.fromJson(normalized));
    } catch (e) {
      return Left(e.toString());
    }
  }

  @override
  Future<Either<String, BudgetStatus>> getBudgetStatus(String id) async {
    try {
      final data = await _remoteDataSource.getBudgetStatus(id);
      return Right(BudgetStatus.fromJson(data));
    } catch (e) {
      return Left(e.toString());
    }
  }

  @override
  Future<Either<String, Budget>> createBudget({
    required String categoryId,
    required DateTime periodStart,
    required DateTime periodEnd,
    required double limitAmount,
  }) async {
    try {
      final data = await _remoteDataSource.createBudget(
        categoryId: categoryId,
        periodStart: periodStart,
        periodEnd: periodEnd,
        limitAmount: limitAmount,
      );
      final normalized = normalizeJson(data);

      // Validate required fields
      if (normalized['id'] == null || normalized['id'].toString().isEmpty) {
        return Left('Budget missing id');
      }
      if (normalized['category_id'] == null ||
          normalized['category_id'].toString().isEmpty) {
        return Left('Budget missing category_id');
      }
      if (normalized['period_start'] == null ||
          normalized['period_start'].toString().isEmpty) {
        return Left('Budget missing period_start');
      }
      if (normalized['period_end'] == null ||
          normalized['period_end'].toString().isEmpty) {
        return Left('Budget missing period_end');
      }
      if (normalized['limit_amount'] == null) {
        return Left('Budget missing limit_amount');
      }

      // Ensure required fields are correct types
      normalized['id'] = normalized['id'].toString();
      normalized['category_id'] = normalized['category_id'].toString();

      // Validate category if present
      if (normalized['category'] != null) {
        final category = normalized['category'] as Map<String, dynamic>?;
        if (category != null) {
          if (category['id'] == null ||
              category['id'].toString().isEmpty ||
              category['name'] == null ||
              category['name'].toString().isEmpty ||
              category['type'] == null ||
              category['type'].toString().isEmpty) {
            normalized['category'] = null;
          } else {
            category['id'] = category['id'].toString();
            category['name'] = category['name'].toString();
            category['type'] = category['type'].toString();
          }
        }
      }

      return Right(Budget.fromJson(normalized));
    } catch (e) {
      return Left(e.toString());
    }
  }

  @override
  Future<Either<String, Budget>> updateBudget({
    required String id,
    DateTime? periodStart,
    DateTime? periodEnd,
    double? limitAmount,
  }) async {
    try {
      final data = await _remoteDataSource.updateBudget(
        id: id,
        periodStart: periodStart,
        periodEnd: periodEnd,
        limitAmount: limitAmount,
      );
      final normalized = normalizeJson(data);

      // Validate required fields
      if (normalized['id'] == null || normalized['id'].toString().isEmpty) {
        return Left('Budget missing id');
      }
      if (normalized['category_id'] == null ||
          normalized['category_id'].toString().isEmpty) {
        return Left('Budget missing category_id');
      }
      if (normalized['period_start'] == null ||
          normalized['period_start'].toString().isEmpty) {
        return Left('Budget missing period_start');
      }
      if (normalized['period_end'] == null ||
          normalized['period_end'].toString().isEmpty) {
        return Left('Budget missing period_end');
      }
      if (normalized['limit_amount'] == null) {
        return Left('Budget missing limit_amount');
      }

      // Ensure required fields are correct types
      normalized['id'] = normalized['id'].toString();
      normalized['category_id'] = normalized['category_id'].toString();

      // Validate category if present
      if (normalized['category'] != null) {
        final category = normalized['category'] as Map<String, dynamic>?;
        if (category != null) {
          if (category['id'] == null ||
              category['id'].toString().isEmpty ||
              category['name'] == null ||
              category['name'].toString().isEmpty ||
              category['type'] == null ||
              category['type'].toString().isEmpty) {
            normalized['category'] = null;
          } else {
            category['id'] = category['id'].toString();
            category['name'] = category['name'].toString();
            category['type'] = category['type'].toString();
          }
        }
      }

      return Right(Budget.fromJson(normalized));
    } catch (e) {
      return Left(e.toString());
    }
  }

  @override
  Future<Either<String, void>> deleteBudget(String id) async {
    try {
      await _remoteDataSource.deleteBudget(id);
      return const Right(null);
    } catch (e) {
      return Left(e.toString());
    }
  }
}
