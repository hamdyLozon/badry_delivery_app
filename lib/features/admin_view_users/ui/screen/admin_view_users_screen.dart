import 'package:badry_flutter_app/core/di/dependancy_injection.dart';
import 'package:badry_flutter_app/core/helper/extensions.dart';
import 'package:badry_flutter_app/core/routing/routes.dart';
import 'package:badry_flutter_app/core/shared/logic/activation_user_cubit.dart';
import 'package:badry_flutter_app/core/theming/colors.dart';
import 'package:badry_flutter_app/core/theming/styles.dart';
import 'package:badry_flutter_app/features/admin_view_users/logic/admin_view_users_cubit.dart';
import 'package:badry_flutter_app/core/shared/widgets/admin_user_activation_listener.dart';
import 'package:badry_flutter_app/features/admin_view_users/ui/widgets/admin_view_driver_bloc_builder.dart';
import 'package:badry_flutter_app/features/admin_view_users/ui/widgets/admin_view_trainer_bloc_builder.dart';
import 'package:badry_flutter_app/features/admin_view_users/ui/widgets/admin_view_users_tap_bar.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class AdminViewUsersScreen extends StatelessWidget {
  const AdminViewUsersScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 2,
      child: Scaffold(
        // floatingActionButton: FloatingActionButton(
        //   onPressed: () {
        //     context.pushNamed(Routes.adminMapScreen);
        //   },
        //   backgroundColor: ColorsManager.amber,
        //   shape: const CircleBorder(),
        //   child: Icon(
        //     Icons.map_outlined,
        //     color: Colors.white,
        //   ),
        // ),
        appBar: AppBar(
          automaticallyImplyLeading: false,
          title: Text(
            'عرض المستخدمين',
            style: TextStyles.font18CloudGrayBold,
          ),
          backgroundColor: ColorsManager.stoneGray,
          centerTitle: true,
          bottom: PreferredSize(
            preferredSize: Size.fromHeight(40.h),
            child: AdminViewUsersTapBar(),
          ),
        ),
        body: TabBarView(
          children: [
            MultiBlocProvider(
              providers: [
                BlocProvider(
                  create: (context) => getIt<AdminViewUsersCubit>()
                    ..emitAdminViewTrainersStates(),
                ),
                BlocProvider(
                  create: (context) => getIt<ActivationUserCubit>(),
                ),
              ],
              child: Stack(
                children: [
                  Container(
                    color: ColorsManager.stoneGray,
                    height: 90.h,
                    width: double.infinity,
                  ),
                  Padding(
                    padding: EdgeInsetsDirectional.only(top: 24.h),
                    child: AdminViewTrainerBlocBuilder(),
                  ),
                  AdminUserActivationListener()
                ],
              ),
            ),
            MultiBlocProvider(
              providers: [
                BlocProvider(
                  create: (context) => getIt<AdminViewUsersCubit>()
                    ..emitAdminViewDriversStates(),
                ),
                BlocProvider(
                  create: (context) => getIt<ActivationUserCubit>(),
                ),
              ],
              child: Stack(
                children: [
                  Container(
                    color: ColorsManager.stoneGray,
                    height: 90.h,
                    width: double.infinity,
                  ),
                  Padding(
                    padding: EdgeInsetsDirectional.only(top: 24.h),
                    child: AdminViewDriverBlocBuilder(),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
