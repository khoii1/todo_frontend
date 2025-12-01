import 'dart:io' show Platform;
import 'package:flutter/material.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:flutter/foundation.dart' show kIsWeb, kDebugMode;
import '../../data/datasources/api_client.dart';
import '../../main.dart';
import '../../app/pages/home_page.dart';

class FCMService {
  static final FCMService _instance = FCMService._internal();
  factory FCMService() => _instance;
  FCMService._internal();

  FirebaseMessaging? _messaging;
  String? _fcmToken;
  ApiClient? _apiClient;
  FlutterLocalNotificationsPlugin? _localNotifications;

  Future<void> initialize({ApiClient? apiClient}) async {
    _apiClient = apiClient;

    final bool isWindows = !kIsWeb && Platform.isWindows;
    if (isWindows) {
      return;
    }

    try {
      _messaging = FirebaseMessaging.instance;

      await _initializeLocalNotifications();

      NotificationSettings settings = await _messaging!.requestPermission(
        alert: true,
        badge: true,
        sound: true,
        provisional: false,
      );

      if (settings.authorizationStatus != AuthorizationStatus.authorized &&
          settings.authorizationStatus != AuthorizationStatus.provisional) {
        return;
      }

      _fcmToken = await _messaging!.getToken();
      if (_fcmToken != null) {
        await _saveTokenToBackend(_fcmToken!);
      }

      _messaging!.onTokenRefresh.listen((newToken) {
        _fcmToken = newToken;
        _saveTokenToBackend(newToken);
      });

      FirebaseMessaging.onMessage.listen((message) {
        _handleForegroundMessage(message);
      });

      FirebaseMessaging.onMessageOpenedApp.listen(_handleBackgroundMessage);

      RemoteMessage? initialMessage = await _messaging!.getInitialMessage();
      if (initialMessage != null) {
        _handleBackgroundMessage(initialMessage);
      }
    } catch (e) {
      if (kDebugMode) {
        print('Error initializing FCM: $e');
      }
    }
  }

  Future<void> _saveTokenToBackend(String token) async {
    if (_apiClient == null) {
      return;
    }

    try {
      final prefs = await SharedPreferences.getInstance();
      final savedToken = prefs.getString('fcm_token');

      if (savedToken != token) {
        try {
          await _apiClient!.post(
            '/users/fcm-token',
            data: {'fcm_token': token},
          );
          await prefs.setString('fcm_token', token);
        } catch (e) {
          // Token save failed
        }
      }
    } catch (e) {
      // Error in save token
    }
  }

  Future<void> removeToken() async {
    if (_apiClient == null || _fcmToken == null) {
      return;
    }

    try {
      await _apiClient!.delete(
        '/users/fcm-token',
        data: {'fcm_token': _fcmToken},
      );
      final prefs = await SharedPreferences.getInstance();
      await prefs.remove('fcm_token');
      _fcmToken = null;
    } catch (e) {
      // Error removing token
    }
  }

  Future<void> _initializeLocalNotifications() async {
    if (kIsWeb) {
      return;
    }

    try {
      _localNotifications = FlutterLocalNotificationsPlugin();

      const androidSettings = AndroidInitializationSettings(
        '@mipmap/ic_launcher',
      );

      const iosSettings = DarwinInitializationSettings(
        requestAlertPermission: true,
        requestBadgePermission: true,
        requestSoundPermission: true,
      );

      const initSettings = InitializationSettings(
        android: androidSettings,
        iOS: iosSettings,
      );

      await _localNotifications!.initialize(
        initSettings,
        onDidReceiveNotificationResponse: (details) {
          _handleNotificationTap(details.payload);
        },
      );

      final androidImplementation = _localNotifications!
          .resolvePlatformSpecificImplementation<
            AndroidFlutterLocalNotificationsPlugin
          >();
      if (androidImplementation != null) {
        await androidImplementation.requestNotificationsPermission();

        const androidChannel = AndroidNotificationChannel(
          'event_channel',
          'Sự kiện',
          description: 'Thông báo cho các sự kiện',
          importance: Importance.high,
          playSound: true,
          enableVibration: true,
        );

        await androidImplementation.createNotificationChannel(androidChannel);
      }
    } catch (e) {
      // Error initializing local notifications
    }
  }

  Future<void> _handleForegroundMessage(RemoteMessage message) async {
    String title;
    String body;

    if (message.notification != null) {
      title = message.notification!.title ?? 'Thông báo mới';
      body = message.notification!.body ?? 'Bạn có thông báo mới';
    } else if (message.data['type'] == 'event') {
      title =
          message.data['event_title'] ?? message.data['title'] ?? 'Sự kiện mới';

      final targetAt = message.data['target_at'];
      if (targetAt != null) {
        try {
          final eventDate = DateTime.parse(targetAt);
          final timeString =
              '${eventDate.day.toString().padLeft(2, '0')}/${eventDate.month.toString().padLeft(2, '0')}/${eventDate.year} ${eventDate.hour.toString().padLeft(2, '0')}:${eventDate.minute.toString().padLeft(2, '0')}';
          body = 'Thời gian: $timeString';
          if (message.data['note'] != null &&
              message.data['note'].toString().isNotEmpty) {
            body += '\n${message.data['note']}';
          }
        } catch (e) {
          body =
              message.data['note'] ??
              message.data['body'] ??
              'Sự kiện của bạn đã đến thời gian';
        }
      } else {
        body =
            message.data['note'] ??
            message.data['body'] ??
            'Sự kiện của bạn đã đến thời gian';
      }
    } else {
      title = message.data['title'] ?? 'Thông báo mới';
      body =
          message.data['body'] ??
          message.data['message'] ??
          'Bạn có thông báo mới';
    }

    if (_localNotifications != null && !kIsWeb) {
      try {
        const androidDetails = AndroidNotificationDetails(
          'event_channel',
          'Sự kiện',
          channelDescription: 'Thông báo cho các sự kiện',
          importance: Importance.high,
          priority: Priority.high,
          showWhen: true,
          enableVibration: true,
          playSound: true,
        );

        const iosDetails = DarwinNotificationDetails(
          presentAlert: true,
          presentBadge: true,
          presentSound: true,
        );

        const notificationDetails = NotificationDetails(
          android: androidDetails,
          iOS: iosDetails,
        );

        final notificationId =
            message.messageId?.hashCode ??
            DateTime.now().millisecondsSinceEpoch.remainder(100000);

        final payload = message.data['type'] == 'event' && message.data['event_id'] != null
            ? 'event:${message.data['event_id']}'
            : message.data.toString();
        
        await _localNotifications!.show(
          notificationId,
          title,
          body,
          notificationDetails,
          payload: payload,
        );
      } catch (e) {
        // Error showing local notification
      }
    }
  }

  void _handleBackgroundMessage(RemoteMessage message) {
    if (message.data['type'] == 'event' && message.data['event_id'] != null) {
      _navigateToEvent(message.data['event_id']);
    }
  }

  void _handleNotificationTap(String? payload) {
    if (payload == null) return;
    
    if (payload.startsWith('event:')) {
      final eventId = payload.substring(6);
      _navigateToEvent(eventId);
    }
  }

  void _navigateToEvent(String eventId) {
    Future.delayed(const Duration(milliseconds: 500), () {
      if (navigatorKey.currentContext == null) {
        return;
      }

      final context = navigatorKey.currentContext!;
      
      try {
        Navigator.of(context).pushAndRemoveUntil(
          MaterialPageRoute(
            builder: (_) => const HomePage(initialIndex: 3),
          ),
          (route) => false,
        );
      } catch (e) {
        // Error navigating
      }
    });
  }

  String? get token => _fcmToken;
}

@pragma('vm:entry-point')
Future<void> firebaseMessagingBackgroundHandler(RemoteMessage message) async {
  // Handle background message
}
