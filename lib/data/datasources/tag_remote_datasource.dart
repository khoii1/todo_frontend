import 'api_client.dart';

class TagRemoteDataSource {
  final ApiClient _apiClient;

  TagRemoteDataSource(this._apiClient);

  Future<List<dynamic>> getAllTags() async {
    final response = await _apiClient.get('/tags');
    return response.data['data'] as List;
  }

  Future<Map<String, dynamic>> getTagById(String id) async {
    final response = await _apiClient.get('/tags/$id');
    return response.data['data'];
  }

  Future<Map<String, dynamic>> createTag({required String name}) async {
    final response = await _apiClient.post('/tags', data: {'name': name});
    return response.data['data'];
  }

  Future<Map<String, dynamic>> updateTag({
    required String id,
    required String name,
  }) async {
    final response = await _apiClient.put('/tags/$id', data: {'name': name});
    return response.data['data'];
  }

  Future<void> deleteTag(String id) async {
    await _apiClient.delete('/tags/$id');
  }
}

