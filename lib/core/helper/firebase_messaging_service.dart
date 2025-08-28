import 'package:badry_flutter_app/core/di/dependancy_injection.dart';
import 'package:badry_flutter_app/core/helper/constant_size.dart';
import 'package:badry_flutter_app/core/helper/incoming_call_helper.dart';
import 'package:badry_flutter_app/core/helper/local_notification_service.dart';
import 'package:badry_flutter_app/core/helper/shared_pref_helper.dart';
import 'package:badry_flutter_app/core/routing/routes.dart';
import 'package:badry_flutter_app/features/home/logic/home_cubit.dart';
import 'package:badry_flutter_app/features/home/ui/screen/home_screen.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class FirebaseMessagingService {
  final GlobalKey<NavigatorState> navigatorKey;
  FirebaseMessagingService(this.navigatorKey);

  final firebaseMessaging = FirebaseMessaging.instance;

  Future<void> initFirebaseMessaging() async {
    await firebaseMessaging.requestPermission();
    final token = await firebaseMessaging.getToken();
    await SharedPrefHelper.setSecuredString(SharedPrefKeys.fcmToken, token!);
    FirebaseMessaging.onBackgroundMessage(handelBackgroundMessage);

    FirebaseMessaging.onMessage.listen((RemoteMessage message) {
      NotificationService(navigatorKey, getIt(),getIt()).showNotification(message);
    });

    FirebaseMessaging.onMessageOpenedApp.listen((RemoteMessage message) {
      handleMessageClick(message);
    });
  }

  void handleMessageClick(RemoteMessage notificationData) {
    final screen = notificationData.data['screen'];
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
                int.parse(notificationData.data['register_id']),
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

@pragma('vm:entry-point')
Future<void> handelBackgroundMessage(RemoteMessage message) async {
  print('message.data ${message.data}');
  print('message.notification ${message.notification!.android!.channelId}');
  print('message.notification ${message.notification!.android!.sound}');
  final isCall =
      message.data['screen'] == ConstantString.notificationTrainerScreen ||
          message.data['type'] == ConstantString.newClientDriverRequest;

  if (isCall) {
    //IncomingCallHelper.showIncomingCall(message);
    return;
  }
}
