import 'dart:convert';
import 'dart:developer';

import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:get/get.dart';

import '../controllers/chat_controller.dart';
import '../routes/app_routes.dart';
import '../utils/constants/app_constants/app_strings.dart';
import '../utils/storage/app_storage.dart';

final FirebaseMessaging _firebaseMessaging = FirebaseMessaging.instance;
ChatController chatController = Get.put(ChatController());
//ChatController chatController = Get.put(ChatController());
// Must be a top-level function to handle background messages.
@pragma('vm:entry-point')
Future<void> _firebaseMessagingBackgroundHandler(RemoteMessage message) async {
  // If you're going to use other Firebase services in the background, such as Firestore,
  // make sure you call `initializeApp` before using other Firebase services.
  await Firebase.initializeApp();
  log("Handling a background message: ${message.messageId}");
}

class NotificationService {
  // Singleton pattern to ensure only one instance of the service is created.
  static final NotificationService _instance = NotificationService._internal();

  factory NotificationService() => _instance;

  NotificationService._internal();

  final FlutterLocalNotificationsPlugin _localNotificationsPlugin =
      FlutterLocalNotificationsPlugin();

  /// Initializes both push and local notifications.
  Future<void> init() async {
    // 1. Initialize Firebase Messaging
    await _firebaseMessaging.requestPermission();
    getDeviceToken().then((value) => Storage().setDeviceToken(value));

    // 2. Set up a background message handler
    FirebaseMessaging.onBackgroundMessage(_firebaseMessagingBackgroundHandler);

    // 3. Initialize Local Notifications
    await _initLocalNotifications();

    // 4. Set up Foreground Message Handler
    _handleForegroundMessages();

    // 5. Set up handlers for when a notification is tapped
    _handleMessageTapped();
  }

  /// Initializes the local notifications plugin.
  Future<void> _initLocalNotifications() async {
    const AndroidInitializationSettings androidSettings =
        AndroidInitializationSettings('@mipmap/ic_launcher');

    const DarwinInitializationSettings iosSettings =
        DarwinInitializationSettings();

    const InitializationSettings settings = InitializationSettings(
      android: androidSettings,
      iOS: iosSettings,
    );

    await _localNotificationsPlugin.initialize(
      settings,
      onDidReceiveNotificationResponse: (details) {
        // This callback is triggered when a user taps on a local notification.
        log("Local notification tapped. Payload: ${details.payload}");
        if (details.payload != null) {
          final data = jsonDecode(details.payload!);
          if (data['notification_type'] == "chat") {
            storage.chatId(data['bill_id'].toString());
            storage.brokerId(data['sender_id'].toString());
            Get.toNamed(
              AppRoutes.chat,
              arguments: {"invoiceNumber": data['bill_no'].toString()},
            );
          }
        }
      },
    );
  }

  //! FCM Token
  Future<String> getDeviceToken() async {
    String? token = await _firebaseMessaging.getToken();
    log('device token --------> $token');
    return token!;
  }

  /// Sets up the listener for foreground messages and displays them as local notifications.
  void _handleForegroundMessages() {
    FirebaseMessaging.onMessage.listen((RemoteMessage message) {
      log('Got a message whilst in the foreground!');
      log('Message data: ${message.data}');
      final notification = message.notification;

      // if (notification != null) {
      //   log('Message also contained a notification: ${notification.title}');
      //   showLocalNotification(notification);
      // }
      if (notification != null) {
        if (message.data['notification_type'] == "chat") {
          if (chatController.isChatScreenOpen.value &&
              chatController.currentChatId == message.data['bill_id']) {
            log(
              "Message received while on chat screen — no notification shown.",
            );
            chatController.chatsByBillIdNoLoad();
          } else {
            log('Message also contained a notification: ${notification.title}');
            showLocalNotification(notification, message.data);
          }
        } else {
          log('Message also contained a notification: ${notification.title}');
          showLocalNotification(notification, message.data);
        }
      }
    });
  }

  /// Creates and displays a local notification.
  void showLocalNotification(
    RemoteNotification notification,
    Map<String, dynamic> data,
  ) {
    const AndroidNotificationDetails androidDetails =
        AndroidNotificationDetails(
          'high_importance_channel', // channel Id
          'High Importance Notifications', // channel Name
          channelDescription:
              'This channel is used for important notifications.',
          importance: Importance.max,
          priority: Priority.high,
        );

    const NotificationDetails notificationDetails = NotificationDetails(
      android: androidDetails,
    );

    // Convert full data map into JSON string payload
    final payload = jsonEncode(data);

    _localNotificationsPlugin.show(
      notification.hashCode,
      notification.title,
      notification.body,
      notificationDetails,
      payload: payload,
    );
  }

  /// Sets up handlers for tapped notifications (background & terminated states).
  void _handleMessageTapped() {
    // For when the app is opened from a background state.
    FirebaseMessaging.onMessageOpenedApp.listen((RemoteMessage message) {
      log('A new onMessageOpenedApp event was published!');
      if (message.data["notification_type"] == "chat") {
        _navigateToChatFromMessage(message);
        // Navigate to a specific screen based on message data
      }
    });

    // For when the app is opened from a terminated state.
    FirebaseMessaging.instance.getInitialMessage().then((
      RemoteMessage? message,
    ) {
      if (message != null) {
        log('Opened  app from terminated state!');
        if (message.data["notification_type"] == "chat") {
          _navigateToChatFromMessage(message);
          // Navigate to a specific screen based on message data
        }
      }
    });
  }

  void _navigateToChatFromMessage(RemoteMessage message) {
    try {
      final data = message.data;
      final billId = data['bill_id'];
      if (billId != null) {
        storage.chatId(message.data['bill_id'].toString());
        storage.brokerId(message.data['sender_id'].toString());
        Get.toNamed(
          AppRoutes.chat,
          arguments: {"invoiceNumber": message.data['bill_no'].toString()},
        );
      } else {
        log("No bill_id found in notification data");
      }
    } catch (e) {
      log("Error navigating from notification: $e");
    }
  }
}
