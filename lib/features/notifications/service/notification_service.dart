import 'dart:io';

import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/foundation.dart';
import 'package:device_info_plus/device_info_plus.dart';

import 'package:hisab_kitab/features/notifications/bloc/notification_bloc.dart';
import 'package:hisab_kitab/features/notifications/bloc/notification_event.dart';
import 'package:hisab_kitab/features/notifications/data/save_device_token_request.dart';

class NotificationService {
  static bool _initialized = false;

  final FirebaseMessaging _messaging = FirebaseMessaging.instance;
  String deviceId = 'unknown-web-id';
  String deviceName = 'Web Browser';
  static const String deviceType = 'WEB';
  Future<void> initialize(NotificationBloc notificationBloc) async {

    if (_initialized) {
      // Already listening — just re-send current token
      // (covers re-login in the same app session)
      final token = await _messaging.getToken();
      if (token != null) {
        await _registerRefreshedToken(token, notificationBloc);
      }
      return;
    }
    _initialized = true;

    // =========================================================
    // WEB
    // =========================================================

    if (kIsWeb) {
      await _initializeWeb(notificationBloc);
      return;
    }

    // =========================================================
    // MOBILE
    // =========================================================

    await _requestPermission();

    final token = await _messaging.getToken();

    if (token != null) {
      final deviceInfo = DeviceInfoPlugin();

      if (Platform.isAndroid) {
        final androidInfo = await deviceInfo.androidInfo;

        notificationBloc.add(
          RegisterDeviceToken(
            saveDeviceTokenRequest: SaveDeviceTokenRequest(
              deviceId: androidInfo.id,
              deviceName: '${androidInfo.manufacturer} ${androidInfo.model}',
              deviceType: 'ANDROID',
              fcmToken: token,
            ),
          ),
        );
      } else if (Platform.isIOS) {
        final iosInfo = await deviceInfo.iosInfo;

        notificationBloc.add(
          RegisterDeviceToken(
            saveDeviceTokenRequest: SaveDeviceTokenRequest(
              deviceId: iosInfo.identifierForVendor ?? 'unknown-ios-device',
              deviceName: '${iosInfo.name} ${iosInfo.model}',
              deviceType: 'IOS',
              fcmToken: token,
            ),
          ),
        );
      }
    }

    // =========================================================
    // TOKEN REFRESH
    // =========================================================

    _messaging.onTokenRefresh.listen((newToken) async {
      await _registerRefreshedToken(newToken, notificationBloc);
    });

    // =========================================================
    // FOREGROUND
    // =========================================================

    FirebaseMessaging.onMessage.listen((RemoteMessage message) {
      debugPrint('Foreground notification: ${message.notification?.title}');
      debugPrint('Message data: ${message.data}');
    });

    // =========================================================
    // APP OPENED FROM NOTIFICATION (background, not terminated)
    // =========================================================

    FirebaseMessaging.onMessageOpenedApp.listen((RemoteMessage message) {
      debugPrint('Notification clicked: ${message.data}');
      // Later: NotificationRouter.handle(message);
    });

    // =========================================================
    // APP OPENED FROM TERMINATED STATE
    // =========================================================

    final initialMessage = await _messaging.getInitialMessage();

    if (initialMessage != null) {
      debugPrint('App opened from notification: ${initialMessage.data}');
      // Later: NotificationRouter.handle(initialMessage);
    }
  }

  Future<void> _requestPermission() async {
    final settings = await _messaging.requestPermission(
      alert: true,
      badge: true,
      sound: true,
      provisional: false,
    );

    debugPrint('Notification permission: ${settings.authorizationStatus}');
  }

  Future<void> _registerRefreshedToken(
      String token,
      NotificationBloc notificationBloc,
      ) async {
    final deviceInfo = DeviceInfoPlugin();

    if (kIsWeb) {
      notificationBloc.add(
        RegisterDeviceToken(
          saveDeviceTokenRequest: SaveDeviceTokenRequest(
            deviceId: 'web-browser',
            deviceName: 'Web Browser',
            deviceType: 'WEB',
            fcmToken: token,
          ),
        ),
      );
      return;
    }

    if (Platform.isAndroid) {
      final androidInfo = await deviceInfo.androidInfo;

      notificationBloc.add(
        RegisterDeviceToken(
          saveDeviceTokenRequest: SaveDeviceTokenRequest(
            deviceId: androidInfo.id,
            deviceName: '${androidInfo.manufacturer} ${androidInfo.model}',
            deviceType: 'ANDROID',
            fcmToken: token,
          ),
        ),
      );
    }

    if (Platform.isIOS) {
      final iosInfo = await deviceInfo.iosInfo;

      notificationBloc.add(
        RegisterDeviceToken(
          saveDeviceTokenRequest: SaveDeviceTokenRequest(
            deviceId: iosInfo.identifierForVendor ?? 'unknown-ios-device',
            deviceName: '${iosInfo.name} ${iosInfo.model}',
            deviceType: 'IOS',
            fcmToken: token,
          ),
        ),
      );
    }
  }

  Future<void> _initializeWeb(NotificationBloc notificationBloc) async {
    await _requestPermission();
    final DeviceInfoPlugin deviceInfo = DeviceInfoPlugin();
    final WebBrowserInfo webInfo = await deviceInfo.webBrowserInfo;

    deviceId = '${webInfo.userAgent.hashCode}-${webInfo.hardwareConcurrency}';
    final String browser = webInfo.browserName.name.toUpperCase();
    final String platform = webInfo.platform ?? 'Unknown OS';
    deviceName = '$browser on $platform';
    final token = await _messaging.getToken(
      vapidKey: 'BI9RQOqjvwUEUqgxmAjBsdScdvQuEd4wmyMtmVaeOdAq45q-pWGc2N3VijOwLVRFY4J9LlPeZQTj-wjHn5y5KMk',
    ).timeout(
      const Duration(seconds: 20),
      onTimeout: () {
        debugPrint('❌ getToken() TIMED OUT after 20 seconds');
        return null;
      },
    );
    debugPrint('WEB FCM TOKEN: $token'); // 👈 add this
    if (token != null) {
      notificationBloc.add(
        RegisterDeviceToken(
          saveDeviceTokenRequest: SaveDeviceTokenRequest(
            deviceId: deviceId,
            deviceName: deviceName,
            deviceType: deviceType,
            fcmToken: token,
          ),
        ),
      );
    }

    _messaging.onTokenRefresh.listen((newToken) {
      notificationBloc.add(
        RegisterDeviceToken(
          saveDeviceTokenRequest: SaveDeviceTokenRequest(
            deviceId:deviceId,
            deviceName: deviceName,
            deviceType:deviceType,
            fcmToken: newToken,
          ),
        ),
      );
    });
  }
}