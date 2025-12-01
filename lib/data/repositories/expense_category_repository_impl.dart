import 'package:dartz/dartz.dart';
import '../../domain/entities/expense_category.dart';
import '../../domain/repositories/expense_category_repository.dart';
import '../datasources/expense_category_remote_datasource.dart';
import '../../shared/utils/json_mapper.dart';

class ExpenseCategoryRepositoryImpl implements ExpenseCategoryRepository {
  final ExpenseCategoryRemoteDataSource _remoteDataSource;

  ExpenseCategoryRepositoryImpl(this._remoteDataSource);

  @override
  Future<Either<String, List<ExpenseCategory>>> getAllCategories({
    String? type,
  }) async {
    try {
      final data = await _remoteDataSource.getAllCategories(type: type);
      return Right(
        data
            .map(
              (json) => ExpenseCategory.fromJson(
                normalizeJson(json as Map<String, dynamic>),
              ),
            )
            .toList(),
      );
    } catch (e) {
      return Left(e.toString());
    }
  }

  @override
  Future<Either<String, ExpenseCategory>> getCategoryById(String id) async {
    try {
      final data = await _remoteDataSource.getCategoryById(id);
      return Right(ExpenseCategory.fromJson(normalizeJson(data)));
    } catch (e) {
      return Left(e.toString());
    }
  }

  @override
  Future<Either<String, ExpenseCategory>> createCategory({
    required String name,
    required String type,
    String? icon,
    String? color,
  }) async {
    try {
      final data = await _remoteDataSource.createCategory(
        name: name,
        type: type,
        icon: icon,
        color: color,
      );
      return Right(ExpenseCategory.fromJson(normalizeJson(data)));
    } catch (e) {
      return Left(e.toString());
    }
  }

  @override
  Future<Either<String, ExpenseCategory>> updateCategory({
    required String id,
    String? name,
    String? icon,
    String? color,
  }) async {
    try {
      final data = await _remoteDataSource.updateCategory(
        id: id,
        name: name,
        icon: icon,
        color: color,
      );
      return Right(ExpenseCategory.fromJson(normalizeJson(data)));
    } catch (e) {
      return Left(e.toString());
    }
  }

  @override
  Future<Either<String, void>> deleteCategory(String id) async {
    try {
      await _remoteDataSource.deleteCategory(id);
      return const Right(null);
    } catch (e) {
      return Left(e.toString());
    }
  }
}
