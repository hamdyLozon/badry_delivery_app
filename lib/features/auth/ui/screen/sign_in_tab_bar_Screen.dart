import 'package:badry_flutter_app/core/helper/constant_size.dart';
import 'package:badry_flutter_app/core/helper/shared_pref_helper.dart';
import 'package:badry_flutter_app/core/helper/spacing.dart';
import 'package:badry_flutter_app/core/theming/colors.dart';
import 'package:badry_flutter_app/core/widgets/custom_app_bar.dart';
import 'package:badry_flutter_app/features/auth/data/model/user_role.dart';
import 'package:badry_flutter_app/features/auth/logic/sign_in_cubit.dart';
import 'package:badry_flutter_app/features/auth/ui/widgets/role_selection_button_widget.dart';
import 'package:badry_flutter_app/features/auth/ui/widgets/roles_set_bloc_listener.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class SignInTabBarScreen extends StatelessWidget {
  final List<int> roles;
  const SignInTabBarScreen({
    super.key,
    required this.roles,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBodyBehindAppBar: true,
      appBar: customAppBar(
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
          SingleChildScrollView(
            child: Padding(
              padding: EdgeInsets.only(
                top: 300.h,
              ),
              child: Container(
                margin: EdgeInsetsDirectional.symmetric(horizontal: 28.w),
                padding: EdgeInsetsDirectional.only(
                    start: 20.w, end: 20.w, top: 40.h),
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
                    ...roles.map(
                      (role) {
                        return Column(
                          children: [
                            RoleSelectionButtonWidget(
                              buttonTitle:
                                  UserRole.convertRoleNumberToName(role),
                              onPressed: () {
                                saveRoleAndGoHomeScreen(role, context);
                              },
                            ),
                            verticalSpace(22.h),
                          ],
                        );
                      },
                    ),
                  ],
                ),
              ),
            ),
          ),
          RolesSetBlocListener()
        ],
      ),
    );
  }

  void saveRoleAndGoHomeScreen(int roleNumber, BuildContext context) {
    SharedPrefHelper.setData(SharedPrefKeys.role, roleNumber);
    context.read<SignInCubit>().emitRoleStates(
          UserRole.convertRoleNumberToRoleId(roleNumber),
        );
  }
}
