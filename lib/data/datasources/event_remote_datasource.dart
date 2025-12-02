import 'api_client.dart';

class EventRemoteDataSource {
  final ApiClient _apiClient;

  EventRemoteDataSource(this._apiClient);

  Future<List<dynamic>> getAllEvents({
    bool? upcomingOnly,
    bool? pastOnly,
    String? repeatRule,
  }) async {
    final queryParams = <String, dynamic>{};
    if (upcomingOnly != null) queryParams['upcoming_only'] = upcomingOnly;
    if (pastOnly != null) queryParams['past_only'] = pastOnly;
    if (repeatRule != null) queryParams['repeat_rule'] = repeatRule;

    final response = await _apiClient.get(
      '/events',
      queryParameters: queryParams,
    );
    return response.data['data'] as List;
  }

  Future<List<dynamic>> getAllEventsWithCountdown({
    bool? upcomingOnly,
    bool? pastOnly,
    String? repeatRule,
  }) async {
    final queryParams = <String, dynamic>{};
    if (upcomingOnly != null) queryParams['upcoming_only'] = upcomingOnly;
    if (pastOnly != null) queryParams['past_only'] = pastOnly;
    if (repeatRule != null) queryParams['repeat_rule'] = repeatRule;

    final response = await _apiClient.get(
      '/events/with-countdown',
      queryParameters: queryParams,
    );
    return response.data['data'] as List;
  }

  Future<Map<String, dynamic>> getEventById(String id) async {
    final response = await _apiClient.get('/events/$id');
    return response.data['data'];
  }

  Future<Map<String, dynamic>> getCountdown(String id) async {
    final response = await _apiClient.get('/events/$id/countdown');
    return response.data['data'];
  }

  Future<Map<String, dynamic>> createEvent({
    required String title,
    required DateTime targetAt,
    String? repeatRule,
    String? note,
    String? color,
    String? icon,
    String? imageUrl,
  }) async {
    // Convert local time to UTC and send as ISO string with Z suffix
    // This ensures the exact moment in time is preserved regardless of timezone
    final utcTime = targetAt.toUtc();
    final utcIsoString = utcTime.toIso8601String(); // Already has Z suffix

    final response = await _apiClient.post(
      '/events',
      data: {
        'title': title,
        'target_at': utcIsoString,
        if (repeatRule != null) 'repeat_rule': repeatRule,
        if (note != null) 'note': note,
        if (color != null) 'color': color,
        if (icon != null) 'icon': icon,
        if (imageUrl != null) 'image_url': imageUrl,
      },
    );
    return response.data['data'];
  }

  Future<Map<String, dynamic>> updateEvent({
    required String id,
    String? title,
    DateTime? targetAt,
    String? repeatRule,
    String? note,
    String? color,
    String? icon,
    String? imageUrl,
  }) async {
    final data = <String, dynamic>{};
    if (title != null) data['title'] = title;
    if (targetAt != null) {
      // Convert local time to UTC and send as ISO string with Z suffix
      final utcTime = targetAt.toUtc();
      data['target_at'] = utcTime.toIso8601String();
    }
    if (repeatRule != null) data['repeat_rule'] = repeatRule;
    if (note != null) data['note'] = note;
    if (color != null) data['color'] = color;
    if (icon != null) data['icon'] = icon;
    if (imageUrl != null) data['image_url'] = imageUrl;

    final response = await _apiClient.put('/events/$id', data: data);
    return response.data['data'];
  }

  Future<String> uploadImage(String imagePath) async {
    final response = await _apiClient.uploadFile(
      '/events/upload-image',
      imagePath,
      fieldName: 'image',
    );
    return response.data['data']['image_url'] as String;
  }

  Future<void> deleteEvent(String id) async {
    await _apiClient.delete('/events/$id');
  }
}
