import 'package:badry_flutter_app/core/di/dependancy_injection.dart';
import 'package:badry_flutter_app/core/theming/colors.dart';
import 'package:badry_flutter_app/core/theming/styles.dart';
import 'package:badry_flutter_app/features/account_statement/logic/account_statement_cubit.dart';
import 'package:badry_flutter_app/features/account_statement/ui/widgets/trainer_account_statement.dart';
import 'package:badry_flutter_app/features/admin_view_users/ui/widgets/admin_view_users_tap_bar.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class AccountStatementScreen extends StatelessWidget {
  const AccountStatementScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 2,
      child: Scaffold(
        appBar: AppBar(
          automaticallyImplyLeading: false,
          title: Text(
            'كشف حساب',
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
            BlocProvider(
                create: (context) =>
                    getIt<AccountStatementCubit>()..getTrainerReservation(),
                child: TrainerAccountStatement(isTrainer: true,)),
            BlocProvider(
                create: (context) =>
                    getIt<AccountStatementCubit>()..getExpiredDriverReservation(),
                child: TrainerAccountStatement(isTrainer: false,)),
          ],
        ),
      ),
    );
  }
}
