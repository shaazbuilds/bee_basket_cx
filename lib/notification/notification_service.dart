import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

// Handle background messages
@pragma('vm:entry-point')
Future<void> firebaseMessagingBackgroundHandler(RemoteMessage message) async {
  await Firebase.initializeApp();
  await NotificationService.showLocalNotification(message);
}

class NotificationService {
  static final _messaging = FirebaseMessaging.instance;
  static final _localNotifications = FlutterLocalNotificationsPlugin();

  static const _channel = AndroidNotificationChannel(
    'orders_channel',
    'Order Notifications',
    description: 'Notifications for new orders and order updates',
    importance: Importance.max,
    playSound: true,
  );

  static Future<void> init() async {
    // Request permission
    await _messaging.requestPermission(alert: true, badge: true, sound: true);

    // Create Android notification channel
    await _localNotifications
        .resolvePlatformSpecificImplementation<
          AndroidFlutterLocalNotificationsPlugin
        >()
        ?.createNotificationChannel(_channel);

    // Init local notifications
    await _localNotifications.initialize(
      settings: InitializationSettings(
        android: AndroidInitializationSettings('@mipmap/ic_launcher'),
      ),
      onDidReceiveNotificationResponse: _onNotificationTap,
    );

    // Background handler
    FirebaseMessaging.onBackgroundMessage(firebaseMessagingBackgroundHandler);

    // Foreground handler
    FirebaseMessaging.onMessage.listen((message) {
      showLocalNotification(message);
    });

    // Save token to Supabase
    await saveToken();

    // Refresh token listener
    _messaging.onTokenRefresh.listen((token) async {
      await _saveTokenToSupabase(token);
    });
  }

  static Future<void> saveToken() async {
    final token = await _messaging.getToken();
    if (token != null) await _saveTokenToSupabase(token);
  }

  static Future<void> _saveTokenToSupabase(String token) async {
    final userId = Supabase.instance.client.auth.currentUser?.id;
    if (userId == null) return;

    await Supabase.instance.client.from('fcm_tokens').upsert({
      'user_id': userId,
      'token': token,
      'platform': 'android',
    }, onConflict: 'token');
  }

  static Future<void> deleteToken() async {
    final token = await _messaging.getToken();
    if (token == null) return;
    // Remove from Supabase on logout
    await Supabase.instance.client
        .from('fcm_tokens')
        .delete()
        .eq('token', token);
    await _messaging.deleteToken();
  }

  static Future<void> showLocalNotification(RemoteMessage message) async {
    final notification = message.notification;
    if (notification == null) return;

    await _localNotifications.show(
      id: notification.hashCode,
      title: notification.title,
      body: notification.body,
      notificationDetails: NotificationDetails(
        android: AndroidNotificationDetails(
          _channel.id,
          _channel.name,
          channelDescription: _channel.description,
          importance: Importance.max,
          priority: Priority.high,
          playSound: true,
          icon: '@mipmap/ic_launcher',
        ),
      ),
      payload: message.data['order_id'],
    );
  }

  static void _onNotificationTap(NotificationResponse response) {
    // Handle tap — navigate to order
    // You can use Get.toNamed or Navigator based on your setup
  }
}
