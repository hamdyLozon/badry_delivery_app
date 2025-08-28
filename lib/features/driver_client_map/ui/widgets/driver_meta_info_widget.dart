import 'package:badry_flutter_app/core/helper/spacing.dart';
import 'package:badry_flutter_app/core/theming/colors.dart';
import 'package:badry_flutter_app/core/theming/styles.dart';
import 'package:badry_flutter_app/features/driver_client_map/data/model/nearest_driver_response.dart';
import 'package:flutter/material.dart';

class DriverMetaInfoWidget extends StatelessWidget {
  final DriverData driver;

  const DriverMetaInfoWidget({super.key, required this.driver});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Icon(
              Icons.timer_outlined,
              color: ColorsManager.amber,
            ),
            Text(driver.estimatedTimeText ?? '0 دقيقة',
                style: TextStyles.font14VeryDarkNavyRegular),
          ],
        ),
        verticalSpace(4),
        Row(
          children: [
            Icon(
              Icons.roundabout_left_rounded,
              color: ColorsManager.amber,
            ),
            Text(driver.distance ?? '0 متر',
                style: TextStyles.font14VeryDarkNavyRegular),
          ],
        ),
      ],
    );
  }
}
