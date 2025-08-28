import 'package:badry_flutter_app/core/theming/colors.dart';
import 'package:badry_flutter_app/core/theming/styles.dart';
import 'package:badry_flutter_app/features/my_journey/ui/widget/my_journey_tab_button.dart';
import 'package:badry_flutter_app/features/my_journey/ui/widget/reservation_bloc_builder.dart';
import 'package:badry_flutter_app/features/my_journey/ui/widget/review_bloc_listener.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class MyJourneyScreen extends StatelessWidget {
  const MyJourneyScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 2,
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
            child: MyJourneyTabButton(),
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
                  child: ReservationBlocBuilder(
                    isDoneJourney: true,
                  ),
                ),
                ReviewBlocListener(),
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
                  child: ReservationBlocBuilder(
                    isDoneJourney: false,
                  ),
                )
              ],
            ),
          ],
        ),
      ),
    );
  }
}
