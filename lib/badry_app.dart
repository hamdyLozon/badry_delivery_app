import 'package:badry_flutter_app/core/helper/constant_size.dart';
import 'package:badry_flutter_app/core/routing/app_router.dart';
import 'package:badry_flutter_app/core/routing/routes.dart';
import 'package:badry_flutter_app/core/theming/colors.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class BadryApp extends StatelessWidget {
  final AppRouter appRouter;
  final GlobalKey<NavigatorState> navigatorKey;
  const BadryApp(
      {super.key, required this.appRouter, required this.navigatorKey});

  @override
  Widget build(BuildContext context) {
    return ScreenUtilInit(
      designSize: const Size(375, 812),
      minTextAdapt: true,
      builder: (context, child) {
        return MaterialApp(
          navigatorKey: navigatorKey,
          localizationsDelegates: context.localizationDelegates,
          supportedLocales: context.supportedLocales,
          locale: context.locale,
          title: 'Badry',
          debugShowCheckedModeBanner: false,
          theme: ThemeData(
            primarySwatch: ColorsManager.yellowPrimarySwatch,
            primaryColor: ColorsManager.amber,
            scaffoldBackgroundColor: ColorsManager.darkerGray,
          ),
          initialRoute:
          //Routes.driverTrackingScreen,
           isLoggedInUser ? userRoute : Routes.authScreen,
          onGenerateRoute: appRouter.generateRoute,
        );
      },
    );
  }
}
