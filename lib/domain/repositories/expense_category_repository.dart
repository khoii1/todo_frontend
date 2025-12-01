import 'package:dartz/dartz.dart';
import '../entities/expense_category.dart';

abstract class ExpenseCategoryRepository {
  Future<Either<String, List<ExpenseCategory>>> getAllCategories({
    String? type,
  });

  Future<Either<String, ExpenseCategory>> getCategoryById(String id);

  Future<Either<String, ExpenseCategory>> createCategory({
    required String name,
    required String type,
    String? icon,
    String? color,
  });

  Future<Either<String, ExpenseCategory>> updateCategory({
    required String id,
    String? name,
    String? icon,
    String? color,
  });

  Future<Either<String, void>> deleteCategory(String id);
}

