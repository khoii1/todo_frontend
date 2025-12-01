import 'package:dartz/dartz.dart';
import '../entities/transaction.dart';
import '../entities/transaction_statistics.dart';

abstract class TransactionRepository {
  Future<Either<String, List<Transaction>>> getAllTransactions({
    String? type,
    String? categoryId,
    DateTime? dateFrom,
    DateTime? dateTo,
  });

  Future<Either<String, Transaction>> getTransactionById(String id);

  Future<Either<String, Transaction>> createTransaction({
    String? categoryId,
    required String type,
    required double amount,
    String? note,
    DateTime? occurredAt,
  });

  Future<Either<String, Transaction>> updateTransaction({
    required String id,
    String? categoryId,
    String? type,
    double? amount,
    String? note,
    DateTime? occurredAt,
  });

  Future<Either<String, void>> deleteTransaction(String id);

  Future<Either<String, TransactionStatistics>> getStatistics({
    DateTime? dateFrom,
    DateTime? dateTo,
  });

  Future<Either<String, List<CategoryStatistics>>> getStatisticsByCategory({
    DateTime? dateFrom,
    DateTime? dateTo,
  });
}

