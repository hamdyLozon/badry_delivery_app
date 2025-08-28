import 'package:badry_flutter_app/core/theming/colors.dart';
import 'package:badry_flutter_app/core/theming/styles.dart';
import 'package:flutter/material.dart';

class AuthTabControllerWidget extends StatelessWidget {
  final TabController tabController;
  const AuthTabControllerWidget({super.key, required this.tabController});

  @override
  Widget build(BuildContext context) {
    return TabBar(
      controller: tabController,
      labelPadding: EdgeInsets.only(top: 12),
      dividerColor: Colors.transparent,
      indicatorColor: ColorsManager.appPrimaryColor,
      labelStyle: TextStyles.font14WhitBold,
      unselectedLabelStyle: TextStyles.font14TransparentWihtBold,
      tabs: [
        Tab(
          child: Text(
            'تسجيل الدخول',
          ),
        ),
        Tab(
          child: Text(
            'التسجيل',
          ),
        ),
      ],
    );
  }
}
