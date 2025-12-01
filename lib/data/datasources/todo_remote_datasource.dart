import 'api_client.dart';

class TodoRemoteDataSource {
  final ApiClient _apiClient;

  TodoRemoteDataSource(this._apiClient);

  Future<List<dynamic>> getAllTodos({
    bool? isCompleted,
    String? tagId,
    DateTime? dateFrom,
    DateTime? dateTo,
    int? priority,
  }) async {
    final queryParams = <String, dynamic>{};
    if (isCompleted != null) queryParams['is_completed'] = isCompleted;
    if (tagId != null) queryParams['tag_id'] = tagId;
    if (dateFrom != null) queryParams['date_from'] = dateFrom.toIso8601String();
    if (dateTo != null) queryParams['date_to'] = dateTo.toIso8601String();
    if (priority != null) queryParams['priority'] = priority;

    final response = await _apiClient.get('/todos', queryParameters: queryParams);
    return response.data['data'] as List;
  }

  Future<Map<String, dynamic>> getTodoById(String id) async {
    final response = await _apiClient.get('/todos/$id');
    return response.data['data'];
  }

  Future<Map<String, dynamic>> createTodo({
    required String title,
    String? note,
    int? priority,
    DateTime? dueDate,
    List<String>? tagIds,
  }) async {
    final response = await _apiClient.post('/todos', data: {
      'title': title,
      if (note != null) 'note': note,
      if (priority != null) 'priority': priority,
      if (dueDate != null) 'due_date': dueDate.toIso8601String(),
      if (tagIds != null) 'tag_ids': tagIds,
    });
    return response.data['data'];
  }

  Future<Map<String, dynamic>> updateTodo({
    required String id,
    String? title,
    String? note,
    int? priority,
    DateTime? dueDate,
    bool? isCompleted,
    List<String>? tagIds,
  }) async {
    final data = <String, dynamic>{};
    if (title != null) data['title'] = title;
    if (note != null) data['note'] = note;
    if (priority != null) data['priority'] = priority;
    // Always send dueDate (even if null) to allow clearing the date
    if (dueDate != null) {
      // Normalize to UTC midnight to avoid timezone issues
      // Extract year, month, day and create UTC DateTime at midnight
      final utcDate = DateTime.utc(dueDate.year, dueDate.month, dueDate.day);
      data['due_date'] = utcDate.toIso8601String();
    } else {
      // Send null explicitly to allow clearing the date
      data['due_date'] = null;
    }
    if (isCompleted != null) data['is_completed'] = isCompleted;
    if (tagIds != null) data['tag_ids'] = tagIds;

    final response = await _apiClient.put('/todos/$id', data: data);
    return response.data['data'];
  }

  Future<Map<String, dynamic>> toggleComplete(String id) async {
    final response = await _apiClient.patch('/todos/$id/toggle');
    return response.data['data'];
  }

  Future<void> deleteTodo(String id) async {
    await _apiClient.delete('/todos/$id');
  }
}

