import 'api_client.dart';

class UserRemoteDataSource {
  final ApiClient _apiClient;

  UserRemoteDataSource(this._apiClient);

  Future<void> saveFCMToken(String fcmToken) async {
    await _apiClient.post('/users/fcm-token', data: {'fcm_token': fcmToken});
  }

  Future<void> removeFCMToken(String fcmToken) async {
    await _apiClient.delete('/users/fcm-token', data: {'fcm_token': fcmToken});
  }
}
