import 'package:badry_flutter_app/core/theming/colors.dart';
import 'package:badry_flutter_app/features/home/logic/home_cubit.dart';
import 'package:badry_flutter_app/features/home/ui/widgets/bottom_nav_bar_bloc_builder.dart';
import 'package:badry_flutter_app/features/home/ui/widgets/screens_toggle_bloc_builder.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class HomeScreen extends StatelessWidget {
  final bool isFromNotification;
  final int? indexFromNotification;
  const HomeScreen(
      {super.key,
      required this.isFromNotification,
      this.indexFromNotification});

  @override
  Widget build(BuildContext context) {
    Size sizeWidget = MediaQuery.of(context).size;
    if (isFromNotification && indexFromNotification != null) {
      context.read<HomeCubit>().changeNavBarItem(indexFromNotification!);
    }

    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: SystemUiOverlayStyle.light,
      child: SafeArea(
        child: Scaffold(
          bottomNavigationBar: Container(
            color: ColorsManager.veryDarkGray,
            height: sizeWidget.width * .154,
            padding: EdgeInsets.symmetric(horizontal: sizeWidget.width * .024),
            child: BottomNavBarBlocBuilder(size: sizeWidget),
          ),
          body: ScreensToggleBlocBuilder(),
        ),
      ),
    );
  }
}
