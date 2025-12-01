import 'api_client.dart';

class ExpenseCategoryRemoteDataSource {
  final ApiClient _apiClient;

  ExpenseCategoryRemoteDataSource(this._apiClient);

  Future<List<dynamic>> getAllCategories({String? type}) async {
    final queryParams = <String, dynamic>{};
    if (type != null) queryParams['type'] = type;

    final response = await _apiClient.get(
      '/expense-categories',
      queryParameters: queryParams,
    );
    return response.data['data'] as List;
  }

  Future<Map<String, dynamic>> getCategoryById(String id) async {
    final response = await _apiClient.get('/expense-categories/$id');
    return response.data['data'];
  }

  Future<Map<String, dynamic>> createCategory({
    required String name,
    required String type,
    String? icon,
    String? color,
  }) async {
    final response = await _apiClient.post('/expense-categories', data: {
      'name': name,
      'type': type,
      if (icon != null) 'icon': icon,
      if (color != null) 'color': color,
    });
    return response.data['data'];
  }

  Future<Map<String, dynamic>> updateCategory({
    required String id,
    String? name,
    String? icon,
    String? color,
  }) async {
    final data = <String, dynamic>{};
    if (name != null) data['name'] = name;
    if (icon != null) data['icon'] = icon;
    if (color != null) data['color'] = color;

    final response = await _apiClient.put('/expense-categories/$id', data: data);
    return response.data['data'];
  }

  Future<void> deleteCategory(String id) async {
    await _apiClient.delete('/expense-categories/$id');
  }
}

