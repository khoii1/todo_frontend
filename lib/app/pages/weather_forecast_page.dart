import 'package:flutter/material.dart';
import 'package:flutter/foundation.dart' show kDebugMode;
import 'package:intl/intl.dart';
import '../../data/datasources/weather_remote_datasource.dart';
import '../../initializer/injection.dart';
import '../../shared/services/location_service.dart';

class WeatherForecastPage extends StatefulWidget {
  const WeatherForecastPage({super.key});

  @override
  State<WeatherForecastPage> createState() => _WeatherForecastPageState();
}

class _WeatherForecastPageState extends State<WeatherForecastPage> {
  final WeatherRemoteDataSource _weatherDataSource =
      getIt<WeatherRemoteDataSource>();
  final TextEditingController _cityController = TextEditingController(
    text: 'Hanoi',
  );

  Map<String, dynamic>? _currentWeather;
  Map<String, dynamic>? _forecast;
  bool _isLoading = false;
  String? _error;
  String _selectedCity = 'Hanoi';
  bool _useGPS = false;
  double? _currentLatitude;
  double? _currentLongitude;

  @override
  void initState() {
    super.initState();
    _loadWeather();
  }

  @override
  void dispose() {
    _cityController.dispose();
    super.dispose();
  }

  Future<void> _loadWeather() async {
    if (!mounted) return;

    setState(() {
      _isLoading = true;
      _error = null;
    });

    try {
      String? city = _useGPS ? null : _selectedCity;
      double? lat = _useGPS ? _currentLatitude : null;
      double? lon = _useGPS ? _currentLongitude : null;

      // Load current weather và forecast song song để tăng tốc độ
      final results = await Future.wait([
        _weatherDataSource
            .getCurrentWeather(city, latitude: lat, longitude: lon)
            .timeout(
              const Duration(seconds: 10),
              onTimeout: () {
                return <String, dynamic>{
                  'error': 'Timeout khi tải thời tiết hiện tại',
                };
              },
            )
            .catchError((e) {
              return <String, dynamic>{
                'error': 'Không thể tải thời tiết hiện tại',
              };
            }),
        _weatherDataSource
            .getWeatherForecast(city, days: 5, latitude: lat, longitude: lon)
            .timeout(
              const Duration(seconds: 15),
              onTimeout: () {
                return <String, dynamic>{
                  'error': 'Timeout khi tải dự báo thời tiết',
                };
              },
            )
            .catchError((e) {
              return <String, dynamic>{
                'error': 'Không thể tải dự báo thời tiết',
              };
            }),
      ], eagerError: false);

      final current = results[0];
      final forecast = results[1];

      if (!mounted) return;

      setState(() {
        // Xử lý current weather
        try {
          final currentMap = Map<String, dynamic>.from(current as Map);
          if (currentMap.containsKey('error')) {
            // Không set _error nếu chỉ current weather fail, vì forecast có thể vẫn OK
          } else if (currentMap.isNotEmpty) {
            _currentWeather = currentMap;
          }
        } catch (e) {
          // Silently handle parsing errors
        }

        // Xử lý forecast
        try {
          final forecastMap = Map<String, dynamic>.from(forecast as Map);
          if (forecastMap.containsKey('error')) {
            final errorValue = forecastMap['error'];
            _error = errorValue is String ? errorValue : errorValue.toString();
          } else {
            // Đảm bảo forecasts là List
            final forecastsValue = forecastMap['forecasts'];
            if (forecastsValue != null && forecastsValue is List) {
              _forecast = forecastMap;
              // Nếu forecast thành công, clear error
              if (_error != null && _error!.contains('thời tiết hiện tại')) {
                _error = null;
              }
            } else {
              _forecast = <String, dynamic>{
                'city': forecastMap['city'] is String
                    ? forecastMap['city']
                    : _selectedCity,
                'forecasts': <Map<String, dynamic>>[],
              };
            }
          }
        } catch (e) {
          _error = 'Dữ liệu dự báo không hợp lệ: ${e.toString()}';
        }

        _isLoading = false;
      });
    } catch (e) {
      if (!mounted) return;

      setState(() {
        _error = 'Không thể tải thông tin thời tiết: ${e.toString()}';
        _isLoading = false;
      });
    }
  }

  Future<void> _toggleLocationMode() async {
    if (_useGPS) {
      // Chuyển về chế độ nhập thành phố
      setState(() {
        _useGPS = false;
        _currentLatitude = null;
        _currentLongitude = null;
      });
      _loadWeather();
    } else {
      // Chuyển sang chế độ GPS
      setState(() {
        _isLoading = true;
        _error = null;
      });

      try {
        final locationService = LocationService();
        final position = await locationService.getCurrentPosition();

        if (position != null) {
          // Lấy tên địa điểm từ tọa độ
          final locationName = await locationService.getLocationName(
            position.latitude,
            position.longitude,
          );

          if (mounted) {
            setState(() {
              _useGPS = true;
              _currentLatitude = position.latitude;
              _currentLongitude = position.longitude;
              if (locationName != null) {
                _selectedCity = locationName;
              }
            });
            _loadWeather();
          }
        } else {
          if (mounted) {
            setState(() {
              _error =
                  'Không thể lấy vị trí GPS. Vui lòng kiểm tra quyền truy cập vị trí.';
              _isLoading = false;
            });
          }
        }
      } catch (e) {
        if (mounted) {
          setState(() {
            _error = 'Lỗi khi lấy vị trí: ${e.toString()}';
            _isLoading = false;
          });
        }
      }
    }
  }

  void _changeCity() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Chọn thành phố'),
        content: TextField(
          controller: _cityController,
          decoration: const InputDecoration(
            labelText: 'Tên thành phố',
            hintText: 'Ví dụ: Hanoi, Ho Chi Minh City',
            border: OutlineInputBorder(),
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: const Text('Hủy'),
          ),
          ElevatedButton(
            onPressed: () {
              if (_cityController.text.trim().isNotEmpty) {
                if (mounted) {
                  setState(() {
                    _selectedCity = _cityController.text.trim();
                  });
                }
                Navigator.of(context).pop();
                _loadWeather();
              }
            },
            child: const Text('Xác nhận'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Dự báo thời tiết',
          style: TextStyle(fontWeight: FontWeight.bold, fontSize: 20),
        ),
        elevation: 0,
        flexibleSpace: Container(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: [Colors.blue.shade600, Colors.blue.shade700],
            ),
          ),
        ),
        iconTheme: const IconThemeData(color: Colors.white),
        titleTextStyle: const TextStyle(color: Colors.white),
        actions: [
          if (_useGPS)
            IconButton(
              icon: const Icon(Icons.my_location),
              tooltip: 'Tắt GPS, chọn thành phố',
              onPressed: () {
                setState(() {
                  _useGPS = false;
                  _currentLatitude = null;
                  _currentLongitude = null;
                });
                _loadWeather();
              },
            )
          else
            IconButton(
              icon: const Icon(Icons.location_city),
              tooltip: 'Đổi thành phố',
              onPressed: _changeCity,
            ),
          IconButton(
            icon: const Icon(Icons.gps_fixed),
            tooltip: 'Sử dụng vị trí GPS',
            onPressed: _toggleLocationMode,
          ),
          IconButton(
            icon: const Icon(Icons.refresh),
            tooltip: 'Làm mới',
            onPressed: _loadWeather,
          ),
        ],
      ),
      body: _isLoading
          ? const Center(child: CircularProgressIndicator())
          : _error != null
          ? Center(
              child: Padding(
                padding: const EdgeInsets.all(24.0),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(Icons.error_outline, size: 64, color: Colors.red[300]),
                    const SizedBox(height: 16),
                    Text(
                      'Lỗi',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.w600,
                        color: Colors.grey[800],
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      _error!,
                      textAlign: TextAlign.center,
                      style: TextStyle(color: Colors.grey[600]),
                    ),
                    const SizedBox(height: 24),
                    ElevatedButton.icon(
                      onPressed: _loadWeather,
                      icon: const Icon(Icons.refresh),
                      label: const Text('Thử lại'),
                    ),
                  ],
                ),
              ),
            )
          : RefreshIndicator(
              onRefresh: _loadWeather,
              child: SingleChildScrollView(
                physics: const AlwaysScrollableScrollPhysics(),
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Current Weather Card
                    if (_currentWeather != null) ...[
                      Container(
                        width: double.infinity,
                        padding: const EdgeInsets.all(24),
                        decoration: BoxDecoration(
                          gradient: LinearGradient(
                            colors: [
                              Colors.blue.shade400,
                              Colors.blue.shade600,
                            ],
                            begin: Alignment.topLeft,
                            end: Alignment.bottomRight,
                          ),
                          borderRadius: BorderRadius.circular(20),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.blue.withOpacity(0.3),
                              blurRadius: 15,
                              offset: const Offset(0, 8),
                            ),
                          ],
                        ),
                        child: Column(
                          children: [
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Row(
                                        children: [
                                          if (_useGPS)
                                            const Icon(
                                              Icons.my_location,
                                              size: 20,
                                              color: Colors.white70,
                                            ),
                                          if (_useGPS) const SizedBox(width: 4),
                                          Flexible(
                                            child: Text(
                                              _selectedCity,
                                              style: const TextStyle(
                                                fontSize: 24,
                                                fontWeight: FontWeight.bold,
                                                color: Colors.white,
                                              ),
                                              overflow: TextOverflow.ellipsis,
                                            ),
                                          ),
                                        ],
                                      ),
                                      const SizedBox(height: 4),
                                      const Text(
                                        'Hôm nay',
                                        style: TextStyle(
                                          fontSize: 14,
                                          color: Colors.white70,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                                if (_currentWeather!['icon'] != null) ...[
                                  Builder(
                                    builder: (context) {
                                      final iconValue =
                                          _currentWeather!['icon'];
                                      final icon = iconValue is String
                                          ? iconValue
                                          : null;
                                      if (icon != null) {
                                        return Image.network(
                                          'https://openweathermap.org/img/wn/$icon@2x.png',
                                          width: 80,
                                          height: 80,
                                          errorBuilder:
                                              (context, error, stackTrace) {
                                                return const Icon(
                                                  Icons.wb_cloudy,
                                                  size: 80,
                                                  color: Colors.white,
                                                );
                                              },
                                        );
                                      }
                                      return const Icon(
                                        Icons.wb_cloudy,
                                        size: 80,
                                        color: Colors.white,
                                      );
                                    },
                                  ),
                                ],
                              ],
                            ),
                            const SizedBox(height: 16),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Builder(
                                      builder: (context) {
                                        final tempValue =
                                            _currentWeather!['temperature'];
                                        final temperature = tempValue is num
                                            ? tempValue.toInt()
                                            : (tempValue is String
                                                  ? int.tryParse(tempValue)
                                                  : null);
                                        return Text(
                                          temperature != null
                                              ? '$temperature°C'
                                              : 'N/A',
                                          style: const TextStyle(
                                            fontSize: 48,
                                            fontWeight: FontWeight.bold,
                                            color: Colors.white,
                                          ),
                                        );
                                      },
                                    ),
                                    const SizedBox(height: 4),
                                    Text(
                                      _currentWeather!['description'] is String
                                          ? _currentWeather!['description']
                                                as String
                                          : 'N/A',
                                      style: const TextStyle(
                                        fontSize: 16,
                                        color: Colors.white70,
                                      ),
                                    ),
                                  ],
                                ),
                                Column(
                                  crossAxisAlignment: CrossAxisAlignment.end,
                                  children: [
                                    Builder(
                                      builder: (context) {
                                        final humidityValue =
                                            _currentWeather!['humidity'];
                                        if (humidityValue != null) {
                                          final humidity = humidityValue is num
                                              ? humidityValue.toInt()
                                              : (humidityValue is String
                                                    ? int.tryParse(
                                                        humidityValue,
                                                      )
                                                    : null);
                                          if (humidity != null) {
                                            return _buildWeatherInfo(
                                              Icons.water_drop,
                                              '$humidity%',
                                              'Độ ẩm',
                                            );
                                          }
                                        }
                                        return const SizedBox.shrink();
                                      },
                                    ),
                                    const SizedBox(height: 12),
                                    Builder(
                                      builder: (context) {
                                        final windSpeedValue =
                                            _currentWeather!['windSpeed'];
                                        if (windSpeedValue != null) {
                                          final windSpeed =
                                              windSpeedValue is num
                                              ? windSpeedValue.toDouble()
                                              : (windSpeedValue is String
                                                    ? double.tryParse(
                                                        windSpeedValue,
                                                      )
                                                    : null);
                                          if (windSpeed != null) {
                                            return _buildWeatherInfo(
                                              Icons.air,
                                              '${(windSpeed * 3.6).toStringAsFixed(1)} km/h',
                                              'Gió',
                                            );
                                          }
                                        }
                                        return const SizedBox.shrink();
                                      },
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 24),
                    ],

                    // Forecast Section
                    if (_forecast != null &&
                        _forecast is Map<String, dynamic>) ...[
                      Builder(
                        builder: (context) {
                          final forecastsValue = _forecast!['forecasts'];
                          if (forecastsValue != null &&
                              forecastsValue is List &&
                              forecastsValue.isNotEmpty) {
                            return Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                const Text(
                                  'Dự báo 5 ngày tới',
                                  style: TextStyle(
                                    fontSize: 20,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                                const SizedBox(height: 16),
                                ...forecastsValue.asMap().entries.map((entry) {
                                  try {
                                    final forecastItem = entry.value;

                                    if (forecastItem == null ||
                                        forecastItem is! Map) {
                                      return const SizedBox.shrink();
                                    }

                                    final forecast = Map<String, dynamic>.from(
                                      forecastItem,
                                    );
                                    final dateValue = forecast['date'];

                                    if (dateValue == null ||
                                        dateValue is! String) {
                                      return const SizedBox.shrink();
                                    }

                                    final date = DateTime.parse(dateValue);
                                    return _buildForecastCard(forecast, date);
                                  } catch (e) {
                                    // Bỏ qua item lỗi và tiếp tục với item tiếp theo
                                    return const SizedBox.shrink();
                                  }
                                }).toList(),
                              ],
                            );
                          }
                          return const SizedBox.shrink();
                        },
                      ),
                    ],
                  ],
                ),
              ),
            ),
    );
  }

  Widget _buildWeatherInfo(IconData icon, String value, String label) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(icon, size: 20, color: Colors.white70),
        const SizedBox(width: 8),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              value,
              style: const TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
            ),
            Text(
              label,
              style: const TextStyle(fontSize: 12, color: Colors.white70),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildForecastCard(Map<String, dynamic> forecast, DateTime date) {
    // Safe getters với type checking
    final dayValue = forecast['day'];
    final day = dayValue is String
        ? dayValue
        : DateFormat('dd/MM').format(date);

    final iconValue = forecast['icon'];
    final icon = iconValue is String ? iconValue : null;

    final tempValue = forecast['temperature'];
    final temperature = tempValue is num
        ? tempValue.toInt()
        : (tempValue is String ? int.tryParse(tempValue) : null);
    final tempText = temperature != null ? '$temperature°C' : 'N/A';

    final descValue = forecast['description'];
    final description = descValue is String ? descValue : 'N/A';

    final humidityValue = forecast['humidity'];
    final humidity = humidityValue is num
        ? humidityValue.toInt()
        : (humidityValue is String ? int.tryParse(humidityValue) : null);

    final windSpeedValue = forecast['windSpeed'];
    final windSpeed = windSpeedValue is num
        ? windSpeedValue.toDouble()
        : (windSpeedValue is String ? double.tryParse(windSpeedValue) : null);

    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      elevation: 2,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Row(
          children: [
            // Date
            Expanded(
              flex: 2,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    day,
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    DateFormat('EEEE', 'vi').format(date),
                    style: TextStyle(fontSize: 12, color: Colors.grey[600]),
                  ),
                ],
              ),
            ),

            // Weather Icon
            if (icon != null)
              Image.network(
                'https://openweathermap.org/img/wn/$icon@2x.png',
                width: 50,
                height: 50,
                errorBuilder: (context, error, stackTrace) {
                  return const Icon(
                    Icons.wb_cloudy,
                    size: 50,
                    color: Colors.blue,
                  );
                },
              ),

            const SizedBox(width: 16),

            // Temperature and Description
            Expanded(
              flex: 3,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    tempText,
                    style: const TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                      color: Colors.blue,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    description,
                    style: TextStyle(fontSize: 12, color: Colors.grey[600]),
                  ),
                ],
              ),
            ),

            // Additional Info
            Expanded(
              flex: 2,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  if (humidity != null)
                    Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(
                          Icons.water_drop,
                          size: 14,
                          color: Colors.blue[300],
                        ),
                        const SizedBox(width: 4),
                        Text(
                          '$humidity%',
                          style: TextStyle(
                            fontSize: 12,
                            color: Colors.grey[600],
                          ),
                        ),
                      ],
                    ),
                  if (windSpeed != null) ...[
                    const SizedBox(height: 4),
                    Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(Icons.air, size: 14, color: Colors.grey[600]),
                        const SizedBox(width: 4),
                        Text(
                          '${(windSpeed * 3.6).toStringAsFixed(1)} km/h',
                          style: TextStyle(
                            fontSize: 12,
                            color: Colors.grey[600],
                          ),
                        ),
                      ],
                    ),
                  ],
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
