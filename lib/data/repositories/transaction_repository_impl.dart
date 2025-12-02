import 'package:dartz/dartz.dart';
import '../../domain/entities/transaction.dart';
import '../../domain/entities/transaction_statistics.dart';
import '../../domain/repositories/transaction_repository.dart';
import '../datasources/transaction_remote_datasource.dart';
import '../datasources/local/transaction_local_datasource.dart';
import '../../shared/utils/json_mapper.dart';

class TransactionRepositoryImpl implements TransactionRepository {
  final TransactionRemoteDataSource _remoteDataSource;
  final TransactionLocalDataSource _localDataSource;

  TransactionRepositoryImpl(this._remoteDataSource, this._localDataSource);

  @override
  Future<Either<String, List<Transaction>>> getAllTransactions({
    String? type,
    String? categoryId,
    DateTime? dateFrom,
    DateTime? dateTo,
  }) async {
    try {
      // Try remote first
      final data = await _remoteDataSource.getAllTransactions(
        type: type,
        categoryId: categoryId,
        dateFrom: dateFrom,
        dateTo: dateTo,
      );

      // Validate and filter out invalid transactions
      final validTransactions = <Transaction>[];
      for (final json in data) {
        try {
          final normalized = normalizeJson(json as Map<String, dynamic>);

          // Validate required fields
          if (normalized['id'] == null || normalized['id'].toString().isEmpty) {
            continue;
          }
          if (normalized['type'] == null ||
              normalized['type'].toString().isEmpty) {
            continue;
          }
          if (normalized['occurred_at'] == null ||
              normalized['occurred_at'].toString().isEmpty) {
            continue;
          }
          if (normalized['amount'] == null) {
            continue;
          }

          // Ensure id and type are strings
          normalized['id'] = normalized['id'].toString();
          normalized['type'] = normalized['type'].toString();

          // Validate category if present
          if (normalized['category'] != null) {
            final category = normalized['category'] as Map<String, dynamic>?;
            if (category != null) {
              // Validate category required fields
              if (category['id'] == null ||
                  category['id'].toString().isEmpty ||
                  category['name'] == null ||
                  category['name'].toString().isEmpty ||
                  category['type'] == null ||
                  category['type'].toString().isEmpty) {
                normalized['category'] = null;
              } else {
                // Ensure category fields are strings
                category['id'] = category['id'].toString();
                category['name'] = category['name'].toString();
                category['type'] = category['type'].toString();
              }
            }
          }

          final transaction = Transaction.fromJson(normalized);
          validTransactions.add(transaction);
          
          // Save to local database
          await _saveTransactionToLocal(transaction);
        } catch (e) {
          continue;
        }
      }

      return Right(validTransactions);
    } catch (e) {
      return Left(e.toString());
    }
  }

  @override
  Future<Either<String, Transaction>> getTransactionById(String id) async {
    try {
      final data = await _remoteDataSource.getTransactionById(id);
      final normalized = normalizeJson(data);

      // Validate required fields
      if (normalized['id'] == null || normalized['id'].toString().isEmpty) {
        return Left('Transaction missing id');
      }
      if (normalized['type'] == null || normalized['type'].toString().isEmpty) {
        return Left('Transaction missing type');
      }
      if (normalized['occurred_at'] == null ||
          normalized['occurred_at'].toString().isEmpty) {
        return Left('Transaction missing occurred_at');
      }
      if (normalized['amount'] == null) {
        return Left('Transaction missing amount');
      }

      // Ensure id and type are strings
      normalized['id'] = normalized['id'].toString();
      normalized['type'] = normalized['type'].toString();

      // Validate category if present
      if (normalized['category'] != null) {
        final category = normalized['category'] as Map<String, dynamic>?;
        if (category != null) {
          // Validate category required fields
          if (category['id'] == null ||
              category['id'].toString().isEmpty ||
              category['name'] == null ||
              category['name'].toString().isEmpty ||
              category['type'] == null ||
              category['type'].toString().isEmpty) {
            normalized['category'] = null;
          } else {
            // Ensure category fields are strings
            category['id'] = category['id'].toString();
            category['name'] = category['name'].toString();
            category['type'] = category['type'].toString();
          }
        }
      }

      final transaction = Transaction.fromJson(normalized);
      await _saveTransactionToLocal(transaction);
      return Right(transaction);
    } catch (e) {
      return Left(e.toString());
    }
  }

  @override
  Future<Either<String, Transaction>> createTransaction({
    String? categoryId,
    required String type,
    required double amount,
    String? note,
    DateTime? occurredAt,
  }) async {
    try {
      // Create on remote
      final data = await _remoteDataSource.createTransaction(
        categoryId: categoryId,
        type: type,
        amount: amount,
        note: note,
        occurredAt: occurredAt,
      );
      final normalized = normalizeJson(data);

      // Validate required fields
      if (normalized['id'] == null || normalized['id'].toString().isEmpty) {
        return Left('Transaction missing id');
      }
      if (normalized['type'] == null || normalized['type'].toString().isEmpty) {
        return Left('Transaction missing type');
      }
      if (normalized['occurred_at'] == null ||
          normalized['occurred_at'].toString().isEmpty) {
        return Left('Transaction missing occurred_at');
      }
      if (normalized['amount'] == null) {
        return Left('Transaction missing amount');
      }

      // Ensure id and type are strings
      normalized['id'] = normalized['id'].toString();
      normalized['type'] = normalized['type'].toString();

      // Validate category if present
      if (normalized['category'] != null) {
        final category = normalized['category'] as Map<String, dynamic>?;
        if (category != null) {
          // Validate category required fields
          if (category['id'] == null ||
              category['id'].toString().isEmpty ||
              category['name'] == null ||
              category['name'].toString().isEmpty ||
              category['type'] == null ||
              category['type'].toString().isEmpty) {
            normalized['category'] = null;
          } else {
            // Ensure category fields are strings
            category['id'] = category['id'].toString();
            category['name'] = category['name'].toString();
            category['type'] = category['type'].toString();
          }
        }
      }

      final transaction = Transaction.fromJson(normalized);
      await _saveTransactionToLocal(transaction);
      return Right(transaction);
    } catch (e) {
      return Left(e.toString());
    }
  }

  @override
  Future<Either<String, Transaction>> updateTransaction({
    required String id,
    String? categoryId,
    String? type,
    double? amount,
    String? note,
    DateTime? occurredAt,
  }) async {
    try {
      final data = await _remoteDataSource.updateTransaction(
        id: id,
        categoryId: categoryId,
        type: type,
        amount: amount,
        note: note,
        occurredAt: occurredAt,
      );
      final normalized = normalizeJson(data);

      // Validate required fields
      if (normalized['id'] == null || normalized['id'].toString().isEmpty) {
        return Left('Transaction missing id');
      }
      if (normalized['type'] == null || normalized['type'].toString().isEmpty) {
        return Left('Transaction missing type');
      }
      if (normalized['occurred_at'] == null ||
          normalized['occurred_at'].toString().isEmpty) {
        return Left('Transaction missing occurred_at');
      }
      if (normalized['amount'] == null) {
        return Left('Transaction missing amount');
      }

      // Ensure id and type are strings
      normalized['id'] = normalized['id'].toString();
      normalized['type'] = normalized['type'].toString();

      // Validate category if present
      if (normalized['category'] != null) {
        final category = normalized['category'] as Map<String, dynamic>?;
        if (category != null) {
          // Validate category required fields
          if (category['id'] == null ||
              category['id'].toString().isEmpty ||
              category['name'] == null ||
              category['name'].toString().isEmpty ||
              category['type'] == null ||
              category['type'].toString().isEmpty) {
            normalized['category'] = null;
          } else {
            // Ensure category fields are strings
            category['id'] = category['id'].toString();
            category['name'] = category['name'].toString();
            category['type'] = category['type'].toString();
          }
        }
      }

      final transaction = Transaction.fromJson(normalized);
      await _saveTransactionToLocal(transaction);
      return Right(transaction);
    } catch (e) {
      return Left(e.toString());
    }
  }

  @override
  Future<Either<String, void>> deleteTransaction(String id) async {
    try {
      await _remoteDataSource.deleteTransaction(id);
      await _localDataSource.deleteTransaction(id);
      return const Right(null);
    } catch (e) {
      return Left(e.toString());
    }
  }

  @override
  Future<Either<String, TransactionStatistics>> getStatistics({
    DateTime? dateFrom,
    DateTime? dateTo,
  }) async {
    try {
      final data = await _remoteDataSource.getStatistics(
        dateFrom: dateFrom,
        dateTo: dateTo,
      );
      return Right(TransactionStatistics.fromJson(data));
    } catch (e) {
      return Left(e.toString());
    }
  }

  @override
  Future<Either<String, List<CategoryStatistics>>> getStatisticsByCategory({
    DateTime? dateFrom,
    DateTime? dateTo,
  }) async {
    try {
      final data = await _remoteDataSource.getStatisticsByCategory(
        dateFrom: dateFrom,
        dateTo: dateTo,
      );
      return Right(
        data.map((json) => CategoryStatistics.fromJson(json)).toList(),
      );
    } catch (e) {
      return Left(e.toString());
    }
  }

  // Helper to save transaction to local database
  Future<void> _saveTransactionToLocal(Transaction transaction) async {
    try {
      // Check if exists
      final existing = await _localDataSource.getTransactionById(transaction.id);
      if (existing != null) {
        await _localDataSource.updateTransaction(
          id: transaction.id,
          type: transaction.type,
          amount: transaction.amount,
          note: transaction.note,
          occurredAt: transaction.occurredAt,
          categoryId: transaction.category?.id,
        );
      } else {
        await _localDataSource.createTransaction(
          id: transaction.id,
          type: transaction.type,
          amount: transaction.amount,
          note: transaction.note,
          occurredAt: transaction.occurredAt,
          categoryId: transaction.category?.id,
          createdAt: transaction.createdAt,
          updatedAt: transaction.updatedAt,
        );
      }
    } catch (e) {
      // Silently fail - local storage is optional
    }
  }

}
