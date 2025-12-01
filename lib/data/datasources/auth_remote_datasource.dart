import 'api_client.dart';

class AuthRemoteDataSource {
  final ApiClient _apiClient;

  AuthRemoteDataSource(this._apiClient);

  Future<Map<String, dynamic>> register({
    required String email,
    required String password,
    String? fullName,
  }) async {
    final response = await _apiClient.post(
      '/auth/register',
      data: {
        'email': email,
        'password': password,
        if (fullName != null) 'full_name': fullName,
      },
    );

    if (response.data['data']?['token'] != null) {
      await _apiClient.setToken(response.data['data']['token']);
    }

    return response.data['data'];
  }

  Future<Map<String, dynamic>> login({
    required String email,
    required String password,
  }) async {
    final response = await _apiClient.post(
      '/auth/login',
      data: {'email': email, 'password': password},
    );

    if (response.data['data']?['token'] != null) {
      await _apiClient.setToken(response.data['data']['token']);
    }

    return response.data['data'];
  }

  Future<Map<String, dynamic>> getProfile() async {
    final response = await _apiClient.get('/auth/profile');
    return response.data['data'];
  }

  Future<void> logout() async {
    await _apiClient.setToken(null);
  }
}
