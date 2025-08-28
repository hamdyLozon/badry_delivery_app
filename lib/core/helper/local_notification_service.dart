import 'dart:convert';

import 'package:badry_flutter_app/core/di/dependancy_injection.dart';
import 'package:badry_flutter_app/core/helper/constant_size.dart';
import 'package:badry_flutter_app/core/helper/incoming_call_helper.dart';
import 'package:badry_flutter_app/core/helper/shared_pref_helper.dart';
import 'package:badry_flutter_app/core/routing/routes.dart';
import 'package:badry_flutter_app/features/driver_map/data/repo/trip_repository.dart';
import 'package:badry_flutter_app/features/home/logic/home_cubit.dart';
import 'package:badry_flutter_app/features/home/ui/screen/home_screen.dart';
import 'package:badry_flutter_app/features/notifications/data/repo/notification_repo.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';

class NotificationService {
  final FlutterLocalNotificationsPlugin _flutterLocalNotificationsPlugin =
      FlutterLocalNotificationsPlugin();

  final GlobalKey<NavigatorState> navigatorKey;
  final NotificationRepo notificationRepo;
  final TripRepository tripRepository;

  NotificationService(this.navigatorKey, this.notificationRepo, this.tripRepository);

  Future<void> initNotifications() async {
    const androidInit = AndroidInitializationSettings('notification');

    const iOSInit = DarwinInitializationSettings(
      requestAlertPermission: true,
      requestBadgePermission: true,
      requestSoundPermission: true,
    );

    await _flutterLocalNotificationsPlugin
        .resolvePlatformSpecificImplementation<
            IOSFlutterLocalNotificationsPlugin>()
        ?.requestPermissions(alert: true, badge: true, sound: true);

    const initSettings = InitializationSettings(
      android: androidInit,
      iOS: iOSInit,
    );

    await _flutterLocalNotificationsPlugin.initialize(
      initSettings,
      onDidReceiveNotificationResponse: (notificationResponse) async {
        final details = await _flutterLocalNotificationsPlugin
            .getNotificationAppLaunchDetails();
        if (details?.didNotificationLaunchApp ?? false) {
          final payload = details!.notificationResponse?.payload;
          if (payload != null) {
            final data = jsonDecode(payload);
            _handleNotificationClick(data);
          }
        }
      },
    );

    const AndroidNotificationChannel channel = AndroidNotificationChannel(
      'message_channel',
      'Message Notifications',
      description: 'This channel is used for default notifications.',
      importance: Importance.max,
      playSound: true,
      sound: RawResourceAndroidNotificationSound('badry_notification'),
    );

    await _flutterLocalNotificationsPlugin
        .resolvePlatformSpecificImplementation<
            AndroidFlutterLocalNotificationsPlugin>()
        ?.createNotificationChannel(channel);

    //IncomingCallHelper(notificationRepo, tripRepository,).listCallKitEvents(navigatorKey);
  }

  Future<void> showNotification(RemoteMessage message) async {
    final isCall = message.data['screen'] == 'notification_trainer_screen';

    if (isCall) {
      //IncomingCallHelper.showIncomingCall(message);
      return;
    }

    AndroidNotificationDetails androidDetails = AndroidNotificationDetails(
      'message_channel',
      'Message Notifications',
      importance: Importance.max,
      priority: Priority.high,
      playSound: true,
      sound: RawResourceAndroidNotificationSound('badry_notification'),
      icon: 'notification',
      
    );

    const iOSDetails = DarwinNotificationDetails(
        presentAlert: true,
        presentBadge: true,
        presentSound: true,
        sound: 'badry_notification.wav');

    var platformDetails =
        NotificationDetails(android: androidDetails, iOS: iOSDetails);

    int notificationId =
        DateTime.now().millisecondsSinceEpoch.remainder(100000);

    await _flutterLocalNotificationsPlugin.show(
      notificationId,
      message.notification?.title ?? '',
      message.notification?.body ?? '',
      platformDetails,
      payload: jsonEncode({
        'screen': message.data['screen'],
        'register_id': message.data['register_id'],
      }),
    );
  }

  void _handleNotificationClick(Map<String, dynamic> notificationData) {
    final screen = notificationData['screen'];
    final homeCubit = getIt<HomeCubit>();

    void navigateToHomeScreen(int index) {
      navigatorKey.currentState!.push(
        MaterialPageRoute(
          builder: (_) => BlocProvider.value(
            value: homeCubit,
            child: HomeScreen(
                isFromNotification: true, indexFromNotification: index),
          ),
        ),
      );
    }

    switch (screen) {
      case ConstantString.registerScreen:
        // Admin show the new trainer
        SharedPrefHelper.setData(SharedPrefKeys.role, 0);
        navigatorKey.currentState?.pushNamed(
          Routes.bookingScreen,
          arguments: {
            ConstantString.nearestTrainers:
                int.parse(notificationData['register_id']),
          },
        );
        break;

      case ConstantString.trainerNotificationScreen:
        // Trainer notifications
        SharedPrefHelper.setData(SharedPrefKeys.role, 1);
        navigateToHomeScreen(2);
        break;

      case ConstantString.clientBookingScreen:
        // Client reservation
        SharedPrefHelper.setData(SharedPrefKeys.role, 2);
        navigateToHomeScreen(1);
        break;

      case ConstantString.trainerBookingScreen:
        // Trainer reservation (no role change)
        navigateToHomeScreen(1);
        break;

      case ConstantString.reservationClientDriverScreen:
        // Trainer reservation (no role change)
        SharedPrefHelper.setData(SharedPrefKeys.role, 4);
        navigateToHomeScreen(1);
        break;

      case ConstantString.driverHomeScreen:
        // driver home screen
        SharedPrefHelper.setData(SharedPrefKeys.role, 3);
        navigateToHomeScreen(0);
        break;

      case ConstantString.driverClientHomeScreen:
        // client driver home screen
        SharedPrefHelper.setData(SharedPrefKeys.role, 4);
        navigateToHomeScreen(0);
        break;

      case ConstantString.reviewScreen:
        // Review section
        navigateToHomeScreen(3);
        break;

      default:
        // Optional: handle unknown screens
        print('Unknown notification screen: $screen');
    }
  }
}
