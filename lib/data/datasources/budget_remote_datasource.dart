import 'api_client.dart';

class BudgetRemoteDataSource {
  final ApiClient _apiClient;

  BudgetRemoteDataSource(this._apiClient);

  Future<List<dynamic>> getAllBudgets({
    String? categoryId,
    bool? activeOnly,
  }) async {
    final queryParams = <String, dynamic>{};
    if (categoryId != null) queryParams['category_id'] = categoryId;
    if (activeOnly != null) queryParams['active_only'] = activeOnly;

    final response = await _apiClient.get(
      '/budgets',
      queryParameters: queryParams,
    );
    return response.data['data'] as List;
  }

  Future<List<dynamic>> getAllBudgetsWithStatus() async {
    final response = await _apiClient.get('/budgets/with-status');
    return response.data['data'] as List;
  }

  Future<Map<String, dynamic>> getBudgetById(String id) async {
    final response = await _apiClient.get('/budgets/$id');
    return response.data['data'];
  }

  Future<Map<String, dynamic>> getBudgetStatus(String id) async {
    final response = await _apiClient.get('/budgets/$id/status');
    return response.data['data'];
  }

  Future<Map<String, dynamic>> createBudget({
    required String categoryId,
    required DateTime periodStart,
    required DateTime periodEnd,
    required double limitAmount,
  }) async {
    final response = await _apiClient.post('/budgets', data: {
      'category_id': categoryId,
      'period_start': periodStart.toIso8601String(),
      'period_end': periodEnd.toIso8601String(),
      'limit_amount': limitAmount,
    });
    return response.data['data'];
  }

  Future<Map<String, dynamic>> updateBudget({
    required String id,
    DateTime? periodStart,
    DateTime? periodEnd,
    double? limitAmount,
  }) async {
    final data = <String, dynamic>{};
    if (periodStart != null) data['period_start'] = periodStart.toIso8601String();
    if (periodEnd != null) data['period_end'] = periodEnd.toIso8601String();
    if (limitAmount != null) data['limit_amount'] = limitAmount;

    final response = await _apiClient.put('/budgets/$id', data: data);
    return response.data['data'];
  }

  Future<void> deleteBudget(String id) async {
    await _apiClient.delete('/budgets/$id');
  }
}

