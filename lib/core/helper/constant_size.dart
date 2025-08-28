import 'package:badry_flutter_app/core/routing/routes.dart';
import 'package:badry_flutter_app/core/theming/colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class ConstantSize {
  static double heightBetweenWidget = 12.h;
  static double marginLeftContainerScreen = 20.h;
  static double marginTopContainerScreen = 16.h;
  static double marginRightContainerScreen = 20.h;
  static double marginBottomContainerScreen = 28.h;
  static const int imageQuality = 10;
}

class ConstantColor {
  static const MaterialColor drawerItemIconColor =
      ColorsManager.yellowPrimarySwatch;
}

class ConstantString {
  static const nearestTrainers = 'narestTrainers';
  static const rolesNumber = 'rolesNumber';
  static const signInScreenStatus = 'signInScreenStatus';
  static const userId = 'userId';
  static const screenType = 'screenType';
  static const trainerOrDriverData = 'trainerOrDriverData';
  static const trainerSchedule = 'trainerSchedule';
  static const numberOfCallUs = '0555876834';
  static const String registerScreen = 'register_screen';
  static const String driverHomeScreen = 'driver_home_screen';
  static const String driverClientHomeScreen = 'driver_client_home_screen';
  static const String trainerNotificationScreen = 'notification_trainer_screen';
  static const String clientBookingScreen = 'client_booking_screen';
  static const String trainerBookingScreen = 'trainer_booking_screen';
  static const String reservationClientDriverScreen =
      'reservation_client_driver__screen';
  static const String reviewScreen = 'review_screen';
  static const String notificationTrainerScreen = 'notification_trainer_screen';
  static const String newClientDriverRequest = 'NewClientDriverRequest';
  //google places
  static const String language = 'ar';
  static const String components = 'country:sa';
  static const String apiKey = '';
}

const String imagesPath = 'assets/images';

class ConstantImages {
  static const String locationSvg = '$imagesPath/ic_location.svg';
  static const String carSvg = '$imagesPath/ic_car.svg';
  static const String accountStatmentSvg =
      '$imagesPath/ic_account_statment.svg';
  static const String notificationSvg = '$imagesPath/ic_notification.svg';
  static const String profileSvg = '$imagesPath/ic_profile.svg';
  static const String amberCarSvg = '$imagesPath/ic_amber_car.svg';
  static const String fillStareSvg = '$imagesPath/ic_fill_star.svg';
  static const String darkStarSvg = '$imagesPath/ic_dark_star.svg';
}

bool isLoggedInUser = false;
String userRoute = Routes.homeScreen;

class SharedPrefKeys {
  static const String userToken = 'userToken';
  static const String refreshToken = 'refreshToken';
  static const String fcmToken = 'fcmToken';
  static const String userData = 'userData';
  static const String role = 'role';
  static const String userName = 'userName';
  static const String mobileNumber = 'userName';
  static const String userId = 'userId';
  static const String latitude = 'latitude';
  static const String longitude = 'longitude';
  static const String isFillIdentificationPapers = 'isFillIdentificationPapers';
  static const String isOtherTrainerDataUploaded = 'isOtherTrainerDataUploaded';
}
