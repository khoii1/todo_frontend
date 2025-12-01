import 'api_client.dart';

class TransactionRemoteDataSource {
  final ApiClient _apiClient;

  TransactionRemoteDataSource(this._apiClient);

  Future<List<dynamic>> getAllTransactions({
    String? type,
    String? categoryId,
    DateTime? dateFrom,
    DateTime? dateTo,
  }) async {
    final queryParams = <String, dynamic>{};
    if (type != null) queryParams['type'] = type;
    if (categoryId != null) queryParams['category_id'] = categoryId;
    if (dateFrom != null) queryParams['date_from'] = dateFrom.toIso8601String();
    if (dateTo != null) queryParams['date_to'] = dateTo.toIso8601String();

    final response = await _apiClient.get(
      '/transactions',
      queryParameters: queryParams,
    );
    return response.data['data'] as List;
  }

  Future<Map<String, dynamic>> getTransactionById(String id) async {
    final response = await _apiClient.get('/transactions/$id');
    return response.data['data'];
  }

  Future<Map<String, dynamic>> createTransaction({
    String? categoryId,
    required String type,
    required double amount,
    String? note,
    DateTime? occurredAt,
  }) async {
    final data = <String, dynamic>{
      'type': type,
      'amount': amount,
    };
    if (categoryId != null) data['category_id'] = categoryId;
    if (note != null) data['note'] = note;
    if (occurredAt != null) {
      // Normalize to UTC midnight to avoid timezone issues
      final utcDate = DateTime.utc(occurredAt.year, occurredAt.month, occurredAt.day);
      data['occurred_at'] = utcDate.toIso8601String();
    }
    
    final response = await _apiClient.post('/transactions', data: data);
    return response.data['data'];
  }

  Future<Map<String, dynamic>> updateTransaction({
    required String id,
    String? categoryId,
    String? type,
    double? amount,
    String? note,
    DateTime? occurredAt,
  }) async {
    final data = <String, dynamic>{};
    if (categoryId != null) data['category_id'] = categoryId;
    if (type != null) data['type'] = type;
    if (amount != null) data['amount'] = amount;
    if (note != null) data['note'] = note;
    if (occurredAt != null) {
      // Normalize to UTC midnight to avoid timezone issues
      final utcDate = DateTime.utc(occurredAt.year, occurredAt.month, occurredAt.day);
      data['occurred_at'] = utcDate.toIso8601String();
    }

    final response = await _apiClient.put('/transactions/$id', data: data);
    return response.data['data'];
  }

  Future<void> deleteTransaction(String id) async {
    await _apiClient.delete('/transactions/$id');
  }

  Future<Map<String, dynamic>> getStatistics({
    DateTime? dateFrom,
    DateTime? dateTo,
  }) async {
    final queryParams = <String, dynamic>{};
    if (dateFrom != null) queryParams['date_from'] = dateFrom.toIso8601String();
    if (dateTo != null) queryParams['date_to'] = dateTo.toIso8601String();

    final response = await _apiClient.get(
      '/transactions/statistics',
      queryParameters: queryParams,
    );
    return response.data['data'];
  }

  Future<List<dynamic>> getStatisticsByCategory({
    DateTime? dateFrom,
    DateTime? dateTo,
  }) async {
    final queryParams = <String, dynamic>{};
    if (dateFrom != null) queryParams['date_from'] = dateFrom.toIso8601String();
    if (dateTo != null) queryParams['date_to'] = dateTo.toIso8601String();

    final response = await _apiClient.get(
      '/transactions/statistics/by-category',
      queryParameters: queryParams,
    );
    return response.data['data'] as List;
  }
}

