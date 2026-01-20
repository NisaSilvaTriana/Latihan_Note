import 'dart:io';
import 'package:flutter/foundation.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';

class NotifService {
  NotifService._();
  static final NotifService instance = NotifService._();

  final FlutterLocalNotificationsPlugin _plugin =
      FlutterLocalNotificationsPlugin();

  
  Future<void> init() async {
 
    if (kIsWeb || !Platform.isAndroid) return;

    const androidSettings =
        AndroidInitializationSettings('@mipmap/ic_launcher');

    const initSettings = InitializationSettings(
      android: androidSettings,
    );

    try {
      await _plugin.initialize(initSettings);
    } catch (e) {
      debugPrint('Notif init skipped: $e');
    }
  }

 
  Future<void> showNow({
    required String title,
    required String body,
  }) async {
    
    if (kIsWeb || !Platform.isAndroid) return;

    const androidDetails = AndroidNotificationDetails(
      'default_channel',
      'Default Notifications',
      importance: Importance.high,
      priority: Priority.high,
    );

    const notifDetails = NotificationDetails(
      android: androidDetails,
    );

    try {
      await _plugin.show(
        0,
        title,
        body,
        notifDetails,
      );
    } catch (e) {
      debugPrint('Notif show skipped: $e');
    }
  }
}
