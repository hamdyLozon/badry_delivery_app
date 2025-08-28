import 'package:badry_flutter_app/core/helper/spacing.dart';
import 'package:badry_flutter_app/features/driver_client_map/data/model/nearest_driver_response.dart';
import 'package:badry_flutter_app/features/driver_client_map/ui/widgets/driver_avatar_widget.dart';
import 'package:badry_flutter_app/features/driver_client_map/ui/widgets/driver_details_widget.dart';
import 'package:badry_flutter_app/features/driver_client_map/ui/widgets/driver_meta_info_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class DriverCardContentWidget extends StatelessWidget {
  final DriverData driver;
  final bool isSelected;

  const DriverCardContentWidget({
    super.key,
    required this.driver,
    required this.isSelected,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(10.0),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(10.0.r),
      ),
      child: Row(
        children: [
          DriverAvatarWidget(imageUrl: driver.image,),
          horizontalSpace(15),
          Expanded(
              child:
                  DriverDetailsWidget(driver: driver, isSelected: isSelected)),
          DriverMetaInfoWidget(driver: driver),
        ],
      ),
    );
  }
}
