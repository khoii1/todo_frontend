import 'api_client.dart';

class ReminderRemoteDataSource {
  final ApiClient _apiClient;

  ReminderRemoteDataSource(this._apiClient);

  Future<List<dynamic>> getAllReminders({
    String? entityType,
    bool? isActive,
  }) async {
    final queryParams = <String, dynamic>{};
    if (entityType != null) queryParams['entity_type'] = entityType;
    if (isActive != null) queryParams['is_active'] = isActive;

    final response = await _apiClient.get(
      '/reminders',
      queryParameters: queryParams,
    );
    return response.data['data'] as List;
  }

  Future<List<dynamic>> getUpcomingReminders({int limit = 10}) async {
    final response = await _apiClient.get(
      '/reminders/upcoming',
      queryParameters: {'limit': limit},
    );
    return response.data['data'] as List;
  }

  Future<Map<String, dynamic>> getReminderById(String id) async {
    final response = await _apiClient.get('/reminders/$id');
    return response.data['data'];
  }

  Future<Map<String, dynamic>> createReminder({
    required String entityType,
    required String entityId,
    required DateTime remindAt,
  }) async {
    final response = await _apiClient.post('/reminders', data: {
      'entity_type': entityType,
      'entity_id': entityId,
      'remind_at': remindAt.toIso8601String(),
    });
    return response.data['data'];
  }

  Future<Map<String, dynamic>> updateReminder({
    required String id,
    DateTime? remindAt,
    bool? isActive,
  }) async {
    final data = <String, dynamic>{};
    if (remindAt != null) data['remind_at'] = remindAt.toIso8601String();
    if (isActive != null) data['is_active'] = isActive;

    final response = await _apiClient.put('/reminders/$id', data: data);
    return response.data['data'];
  }

  Future<void> deleteReminder(String id) async {
    await _apiClient.delete('/reminders/$id');
  }
}

