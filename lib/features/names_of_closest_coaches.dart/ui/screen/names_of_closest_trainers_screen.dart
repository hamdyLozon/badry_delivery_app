import 'package:badry_flutter_app/core/theming/colors.dart';
import 'package:badry_flutter_app/core/theming/styles.dart';
import 'package:badry_flutter_app/core/widgets/custom_app_bar.dart';
import 'package:badry_flutter_app/features/location_map/data/model/nearest_trainers_response.dart';
import 'package:badry_flutter_app/features/names_of_closest_coaches.dart/ui/widgets/closest_trainers_list_builder.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';


class NamesOfClosestTrainersScreen extends StatelessWidget {
  final NearestTrainersResponse nearestTrainersResponse;
  const NamesOfClosestTrainersScreen(
      {super.key, required this.nearestTrainersResponse});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: customAppBar(
        context,
        suffixIconColor: ColorsManager.cloudGray,
        centerTitle: true,
        textWidget: Text(
          'الأقرب لديك',
          style: TextStyles.font18CloudGrayBold,
        ),
        backgroundColor: ColorsManager.stoneGray,
      ),
      body: Stack(
        children: [
          Container(
            width: double.infinity,
            height: 48.h,
            color: ColorsManager.stoneGray,
            padding:
                EdgeInsetsDirectional.only(bottom: 20.h, start: 16.h, top: 6.h),
          ),
          ClosestTrainersListBuilder(nearestTrainersResponse: nearestTrainersResponse,)
        ],
      ),
    );
  }
}
