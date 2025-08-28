import 'package:badry_flutter_app/core/theming/colors.dart';
import 'package:badry_flutter_app/core/theming/styles.dart';
import 'package:badry_flutter_app/features/driver_reservation/ui/widgets/driver_reservation_bloc_builder.dart';
import 'package:badry_flutter_app/features/driver_reservation/ui/widgets/driver_reservation_tab_button.dart';
import 'package:badry_flutter_app/features/trainer_reservation/data/model/reservation_status.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class DriverReservationScreen extends StatelessWidget {
  const DriverReservationScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 3,
      child: Scaffold(
        appBar: AppBar(
          automaticallyImplyLeading: false,
          title: Text(
            'مشاويري',
            style: TextStyles.font18CloudGrayBold,
          ),
          backgroundColor: ColorsManager.stoneGray,
          centerTitle: true,
          bottom: PreferredSize(
            preferredSize: Size.fromHeight(40.h),
            child: DriverReservationTabButton(),
          ),
        ),
        body: TabBarView(
          children: [
            Stack(
              children: [
                Container(
                  color: ColorsManager.stoneGray,
                  height: 90.h,
                  width: double.infinity,
                ),
                Padding(
                  padding: EdgeInsetsDirectional.only(top: 24.h),
                  child: DriverReservationBlocBuilder(
                    reservationStatus: ReservationStatus.all,
                  ),
                ),
              ],
            ),
            Stack(
              children: [
                Container(
                  color: ColorsManager.stoneGray,
                  height: 90.h,
                  width: double.infinity,
                ),
                Padding(
                  padding: EdgeInsetsDirectional.only(top: 24.h),
                  child: DriverReservationBlocBuilder(
                    reservationStatus: ReservationStatus.expired,
                  ),
                ),
              ],
            ),
            Stack(
              children: [
                Container(
                  color: ColorsManager.stoneGray,
                  height: 90.h,
                  width: double.infinity,
                ),
                Padding(
                  padding: EdgeInsetsDirectional.only(top: 24.h),
                  child: DriverReservationBlocBuilder(
                    reservationStatus: ReservationStatus.accept,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}