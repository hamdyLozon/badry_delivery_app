import 'package:badry_flutter_app/badry_app.dart';
import 'package:badry_flutter_app/core/di/dependancy_injection.dart';
import 'package:badry_flutter_app/core/helper/connectivity_service.dart';
import 'package:badry_flutter_app/core/helper/constant_size.dart';
import 'package:badry_flutter_app/core/helper/extensions.dart';
import 'package:badry_flutter_app/core/helper/firebase_messaging_service.dart';
import 'package:badry_flutter_app/core/helper/local_notification_service.dart';
import 'package:badry_flutter_app/core/helper/locale_settings.dart';
import 'package:badry_flutter_app/core/helper/session_expired_handler.dart';
import 'package:badry_flutter_app/core/helper/shared_pref_helper.dart';
import 'package:badry_flutter_app/core/routing/app_router.dart';
import 'package:badry_flutter_app/core/routing/routes.dart';
import 'package:badry_flutter_app/features/auth/data/model/user_role.dart';
import 'package:badry_flutter_app/no_internet_app.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:fluttertoast/fluttertoast.dart';

final GlobalKey<NavigatorState> navigatorKey = GlobalKey<NavigatorState>();

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await SystemChrome.setPreferredOrientations([DeviceOrientation.portraitUp]);

  final bool isConnected = await ConnectivityService().isConnected();

  runApp(
    isConnected
        ? await buildMainApp() 
        : const NoInternetApp(), 
  );
}

Future<Widget> buildMainApp() async {
  await EasyLocalization.ensureInitialized();
  await dotenv.load();
  await Firebase.initializeApp();
  await setupGetIt();

  final GlobalKey<NavigatorState> navigatorKey = GlobalKey<NavigatorState>();
  final firebaseMessagingService = FirebaseMessagingService(navigatorKey);

  await NotificationService(navigatorKey, getIt(),getIt()).initNotifications();
  await checkIfLoggedInUser();
  await navigateDriverOrTrainerToNextStep();
  handelSessionExpired(navigatorKey);

  await firebaseMessagingService.initFirebaseMessaging();

  RemoteMessage? initialMessage =
      await FirebaseMessaging.instance.getInitialMessage();
  if (initialMessage != null) {
    firebaseMessagingService.handleMessageClick(initialMessage);
  }

  return EasyLocalization(
    supportedLocales: localeSettings.locales,
    fallbackLocale: localeSettings.defaultLocale,
    startLocale: localeSettings.defaultLocale,
    path: 'assets/langs',
    child: BadryApp(
      appRouter: AppRouter(),
      navigatorKey: navigatorKey,
    ),
  );
}

void handelSessionExpired(GlobalKey<NavigatorState> navigatorKey) {
  SessionExpiredHandler.onSessionExpiredCallback = () {
    SharedPrefHelper.clearAllData();
    SharedPrefHelper.clearAllSecuredData();
    navigatorKey.currentState
        ?.pushNamedAndRemoveUntil(Routes.authScreen, (route) => false);
    Fluttertoast.showToast(msg: 'انتهت صلاحية الجلسة');
  };
}

Future<void> checkIfLoggedInUser() async {
  String? userToken =
      await SharedPrefHelper.getSecuredString(SharedPrefKeys.userToken);
  if (!userToken.isNullOrEmpty()) {
    isLoggedInUser = true;
  } else {
    isLoggedInUser = false;
  }
}

Future<void> navigateDriverOrTrainerToNextStep() async {
  final roleNumber = await SharedPrefHelper.getInt(SharedPrefKeys.role);
  final userData = await SharedPrefHelper.getUser();

  if (!_isDriverOrTrainer(roleNumber)) {
    userRoute = Routes.homeScreen;
    return;
  }

  final user = userData?.user;

  if (user == null || user.drivingTrainingLicense == null) {
    userRoute = Routes.authScreen;
  } else if (user.careName == null) {
    userRoute = Routes.authScreen;
  } else if (_isLocationUnset(user.latitude, user.longitude)) {
    userRoute = Routes.authScreen;
  } else {
    userRoute = Routes.homeScreen;
  }
}

bool _isDriverOrTrainer(int roleNumber) {
  final role = UserRole.mapRole(roleNumber);
  return role == UserRole.driver || role == UserRole.trainer;
}

bool _isLocationUnset(String? latitude, String? longitude) {
  return double.tryParse(latitude ?? '0') == 0 &&
      double.tryParse(longitude ?? '0') == 0;
}
