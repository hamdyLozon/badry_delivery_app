import 'package:badry_flutter_app/core/helper/spacing.dart';
import 'package:badry_flutter_app/core/theming/styles.dart';
import 'package:badry_flutter_app/features/driver_client_map/data/model/nearest_driver_response.dart';
import 'package:flutter/material.dart';

class DriverDetailsWidget extends StatelessWidget {
  final DriverData driver;
  final bool isSelected;

  const DriverDetailsWidget({
    super.key,
    required this.driver,
    required this.isSelected,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          driver.name,
          style: isSelected
              ? TextStyles.font14AmberBold
              : TextStyles.font14VeryDarkNavyBold,
        ),
        verticalSpace(4),
        Text(
          driver.careName ?? ' ',
          style: TextStyles.font14VeryDarkNavyRegular,
        ),
        verticalSpace(4),
        Row(
          children: List.generate(5, (index) {
            return Icon(
              Icons.star,
              color: index < driver.evaluation ? Colors.amber : Colors.grey,
              size: 16,
            );
          }),
        ),
      ],
    );
  }
}
