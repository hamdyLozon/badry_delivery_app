import 'package:badry_flutter_app/core/helper/spacing.dart';
import 'package:badry_flutter_app/core/theming/colors.dart';
import 'package:badry_flutter_app/core/widgets/custom_app_bar.dart';
import 'package:badry_flutter_app/features/auth/ui/widgets/auth_tab_controller_widget.dart';
import 'package:badry_flutter_app/features/auth/ui/widgets/sign_in_form_widget.dart';
import 'package:badry_flutter_app/features/auth/ui/widgets/sign_up_tab_bar_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class AuthScreen extends StatefulWidget {
  const AuthScreen({super.key});

  @override
  State<AuthScreen> createState() => _AuthScreenState();
}

class _AuthScreenState extends State<AuthScreen> with TickerProviderStateMixin {
  late final TabController _tabController;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 2, vsync: this);
    _tabController.addListener(() {
      setState(() {});
    });
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBodyBehindAppBar: true,
      appBar: customAppBar(
        suffixIcon: SizedBox.shrink(),
        context,
        backgroundColor: ColorsManager.appPrimaryColor,
      ),
      body: Stack(
        children: [
          SizedBox(
            width: double.infinity,
            child: Image.asset(
              'assets/images/auth_header_image.png',
              fit: BoxFit.cover,
            ),
          ),
          Padding(
            padding: EdgeInsets.only(top: 300.h, bottom: 20.h),
            child: SingleChildScrollView(
              child: Container(
                margin: EdgeInsetsDirectional.symmetric(horizontal: 28.w),
                padding: EdgeInsetsDirectional.symmetric(horizontal: 20.w),
                width: 400.w,
                decoration: BoxDecoration(
                  color: ColorsManager.darkGray,
                  borderRadius: BorderRadius.all(Radius.circular(8.r)),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withValues(alpha: 0.05),
                      blurRadius: 10,
                      offset: const Offset(0, 4),
                    ),
                  ],
                ),
                child: Column(
                  children: [
                    AuthTabControllerWidget(tabController: _tabController),
                    verticalSpace(18.h),
                    Container(
                      color: Colors.white.withValues(alpha: 0.4),
                      width: double.infinity,
                      height: 1,
                    ),
                    verticalSpace(40.h),
                    AnimatedSwitcher(
                      duration: const Duration(milliseconds: 300),
                      child: _tabController.index == 0
                          ? const SignInFormWidget()
                          : const SignUpTabBarWidget(),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
