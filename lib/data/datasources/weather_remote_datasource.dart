import 'api_client.dart';
import 'package:dio/dio.dart';

class WeatherRemoteDataSource {
  final ApiClient _apiClient;

  WeatherRemoteDataSource(this._apiClient);

  /// Lấy thời tiết hiện tại theo thành phố hoặc tọa độ
  Future<Map<String, dynamic>> getCurrentWeather(
    String? city, {
    double? latitude,
    double? longitude,
  }) async {
    try {
      final queryParams = <String, dynamic>{};
      if (city != null && city.isNotEmpty) {
        queryParams['city'] = city;
      }
      if (latitude != null && longitude != null) {
        queryParams['lat'] = latitude.toString();
        queryParams['lon'] = longitude.toString();
      }

      final response = await _apiClient.get(
        '/weather/current',
        queryParameters: queryParams,
      );
      
      // Kiểm tra response.data có phải là Map không (không phải String/HTML)
      if (response.data == null) {
        return <String, dynamic>{};
      }
      
      // Nếu response.data là String (HTML error page), trả về error
      if (response.data is String) {
        return <String, dynamic>{'error': 'Không thể kết nối đến server. Vui lòng kiểm tra lại.'};
      }
      
      // Nếu response.data là Map, lấy data từ trong
      if (response.data is Map) {
        final data = response.data as Map;
        if (data.containsKey('data') && data['data'] is Map) {
          final innerData = data['data'];
          if (innerData is Map) {
            return Map<String, dynamic>.from(innerData);
          }
        }
        // Nếu không có 'data', trả về toàn bộ response.data
        try {
          return Map<String, dynamic>.from(data);
        } catch (e) {
          return <String, dynamic>{'error': 'Dữ liệu không hợp lệ: ${e.toString()}'};
        }
      }
      
      return <String, dynamic>{};
    } catch (e) {
      // Xử lý lỗi an toàn, không throw exception
      String errorMessage = 'Không thể tải thời tiết';
      if (e is DioException) {
        try {
          if (e.response?.statusCode == 404) {
            errorMessage = 'API endpoint không tồn tại. Vui lòng kiểm tra server.';
          } else if (e.response?.statusCode != null) {
            errorMessage = 'Lỗi server: ${e.response?.statusCode}';
          } else {
            errorMessage = 'Không thể kết nối đến server';
          }
        } catch (parseError) {
          // Nếu có lỗi khi parse response, chỉ trả về thông báo chung
          errorMessage = 'Lỗi khi xử lý phản hồi từ server';
        }
      } else {
        errorMessage = e.toString();
      }
      return <String, dynamic>{'error': errorMessage};
    }
  }

  /// Lấy dự báo thời tiết 5 ngày tới theo thành phố hoặc tọa độ
  Future<Map<String, dynamic>> getWeatherForecast(
    String? city, {
    int days = 5,
    double? latitude,
    double? longitude,
  }) async {
    try {
      final queryParams = <String, dynamic>{
        'days': days,
      };
      if (city != null && city.isNotEmpty) {
        queryParams['city'] = city;
      }
      if (latitude != null && longitude != null) {
        queryParams['lat'] = latitude.toString();
        queryParams['lon'] = longitude.toString();
      }

      final response = await _apiClient.get(
        '/weather/forecast',
        queryParameters: queryParams,
      );
      
      // Kiểm tra response.data có phải là Map không (không phải String/HTML)
      if (response.data == null) {
        return <String, dynamic>{'forecasts': <Map<String, dynamic>>[]};
      }
      
      // Nếu response.data là String (HTML error page), trả về error
      if (response.data is String) {
        return <String, dynamic>{'error': 'Không thể kết nối đến server. Vui lòng kiểm tra lại.'};
      }
      
      // Nếu response.data là Map, lấy data từ trong
      if (response.data is Map) {
        final data = response.data as Map;
        Map<String, dynamic> forecastData;
        
        if (data.containsKey('data') && data['data'] is Map) {
          forecastData = Map<String, dynamic>.from(data['data'] as Map);
        } else {
          forecastData = Map<String, dynamic>.from(data);
        }
        
        // Đảm bảo forecasts là List
        if (forecastData.containsKey('forecasts')) {
          final forecasts = forecastData['forecasts'];
          if (forecasts is List) {
            // Convert List thành List<Map<String, dynamic>> an toàn
            try {
              final forecastsList = forecasts
                  .where((item) => item != null)
                  .map((item) {
                    try {
                      return item is Map ? Map<String, dynamic>.from(item) : <String, dynamic>{};
                    } catch (e) {
                      return <String, dynamic>{};
                    }
                  })
                  .toList();
              forecastData['forecasts'] = forecastsList;
            } catch (e) {
              forecastData['forecasts'] = <Map<String, dynamic>>[];
            }
          } else {
            forecastData['forecasts'] = <Map<String, dynamic>>[];
          }
        } else {
          forecastData['forecasts'] = <Map<String, dynamic>>[];
        }
        
        return forecastData;
      }
      
      return <String, dynamic>{'forecasts': <Map<String, dynamic>>[]};
    } catch (e) {
      // Xử lý lỗi an toàn, không throw exception
      String errorMessage = 'Không thể tải dự báo thời tiết';
      if (e is DioException) {
        try {
          if (e.response?.statusCode == 404) {
            errorMessage = 'API endpoint không tồn tại. Vui lòng kiểm tra server.';
          } else if (e.response?.statusCode != null) {
            errorMessage = 'Lỗi server: ${e.response?.statusCode}';
          } else {
            errorMessage = 'Không thể kết nối đến server';
          }
        } catch (parseError) {
          // Nếu có lỗi khi parse response, chỉ trả về thông báo chung
          errorMessage = 'Lỗi khi xử lý phản hồi từ server';
        }
      } else {
        errorMessage = e.toString();
      }
      return <String, dynamic>{'error': errorMessage};
    }
  }
}

