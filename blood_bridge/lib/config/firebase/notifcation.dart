import 'package:blood_bridge/config/data/models/notification_data.dart';
import 'package:blood_bridge/main.dart';
import 'package:blood_bridge/screens/donate/more_details.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:shared_preferences/shared_preferences.dart';

final FlutterLocalNotificationsPlugin flutterLocalNotificationsPlugin =
    FlutterLocalNotificationsPlugin();
const String _channelId = 'urgent_blood_request_channel';
const String _channelName = 'Urgent Blood Request';
const String _channelDesc = 'Channel for urgent blood donation requests';

@pragma('vm:entry-point')
Future<void> _firebaseMessagingBackgroundHandler(RemoteMessage message) async {
  await Firebase.initializeApp();
}

class FirebaseNotificationService {
  final _firebaseMessaging = FirebaseMessaging.instance;
  final _flutterLocalNotificationsPlugin = FlutterLocalNotificationsPlugin();

  Future<void> initialize() async {
    await _firebaseMessaging.requestPermission(
      providesAppNotificationSettings: true,
      criticalAlert: true,
      alert: true,
      badge: true,
      sound: true,
    );
    await _handleTerminatedStateNotification();
    String? token = await _firebaseMessaging.getToken();
    print('FCM Token: $token');

    if (token != null) {
      await updateFcmToken(token);
    }

    _firebaseMessaging.onTokenRefresh.listen((newToken) {
      updateFcmToken(newToken);
    });

    await _firebaseMessaging.setForegroundNotificationPresentationOptions(
      alert: false,
      badge: true,
      sound: false,
    );

    await _initializeLocalNotifications();

    FirebaseMessaging.onMessage.listen(_handleForegroundMessage);
    FirebaseMessaging.onBackgroundMessage(_firebaseMessagingBackgroundHandler);
    FirebaseMessaging.onMessageOpenedApp.listen(_handleNotificationOpened);
  }

  Future<void> _handleTerminatedStateNotification() async {
    RemoteMessage? initialMessage =
        await FirebaseMessaging.instance.getInitialMessage();

    if (initialMessage != null) {
      Future.delayed(const Duration(seconds: 2), () {
        _processNotificationData(initialMessage.data);
      });
    }
  }

  void _processNotificationData(Map<String, dynamic> messageData) {
    try {
      NotificationData nData = NotificationData.fromJson(messageData);
      _navigateToRequestDetails(nData);
    } catch (e) {
      print('Error processing notification data: $e');
    }
  }

  void _handleNotificationOpened(RemoteMessage message) {
    print('Notification opened from background');
    _processNotificationData(message.data);
  }

  Future<void> _initializeLocalNotifications() async {
    const AndroidInitializationSettings initializationSettingsAndroid =
        AndroidInitializationSettings('@mipmap/launcher_icon');

    const InitializationSettings initializationSettings =
        InitializationSettings(
      android: initializationSettingsAndroid,
    );

    await _flutterLocalNotificationsPlugin.initialize(
      initializationSettings,
      onDidReceiveNotificationResponse: _handleNotificationTap,
    );
  }

  void _handleForegroundMessage(RemoteMessage message) {
    print('Got a message in the foreground!');
    print('Message data: ${message.data}');

    if (message.data.isNotEmpty) {
      _showLocalNotificationFromData(message);
    }
  }

  void _showLocalNotificationFromData(RemoteMessage message) async {
    String title = '🚨 طلب دم طارئ!';
    String body =
        ' مريض بحاجة إلى فصيلة دم ${message.data["bloodType"]} في ${message.data["hospital"]}.الرجاء المساعدة🚑';

    await _flutterLocalNotificationsPlugin.show(
      message.hashCode,
      message.notification?.title ?? title,
      message.notification?.body ?? body,
      NotificationDetails(
        android: AndroidNotificationDetails(
          _channelId,
          _channelName,
          channelDescription: _channelDesc,
          importance: Importance.max,
          priority: Priority.high,
          color: Colors.red,
          enableLights: true,
          enableVibration: true,
          tag: 'urgent_blood_request_${message.messageId}',
        ),
      ),
      payload: jsonEncode(message.data),
    );
  }

  void _handleNotificationTap(NotificationResponse details) {
    if (details.payload != null) {
      try {
        Map<String, dynamic> data = jsonDecode(details.payload!);
        NotificationData nData = NotificationData.fromJson(data);
        _navigateToRequestDetails(nData);
      } catch (e) {
        print('Error parsing notification payload: $e');
      }
    }
  }

  void _navigateToRequestDetails(NotificationData nData) {
    navigatorKey.currentState?.push(MaterialPageRoute(
      builder: (context) {
        return MoreDetails(
          nData: nData,
        );
      },
    ));
  }

  Future<void> updateFcmToken(String token) async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final datatoken = prefs.getString('token');

      final response = await http.post(
        Uri.parse(
            'http://testpuplish.runasp.net/api/EmergencyRequest/update-fcm-token'),
        headers: {
          'Content-Type': 'application/json',
          'Authorization': 'Bearer $datatoken',
        },
        body: jsonEncode({
          'FcmToken': token,
        }),
      );

      if (response.statusCode == 200) {
        print('FCM token updated successfully');
      } else {
        print('Failed to update FCM token: ${response.body}');
      }
    } catch (e) {
      print('Error updating FCM token: $e');
    }
  }
}
