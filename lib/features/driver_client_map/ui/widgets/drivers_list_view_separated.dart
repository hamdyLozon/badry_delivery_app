import 'package:badry_flutter_app/core/theming/colors.dart';
import 'package:badry_flutter_app/features/driver_client_map/data/model/nearest_driver_response.dart';
import 'package:badry_flutter_app/features/driver_client_map/ui/widgets/driver_list_item.dart';
import 'package:badry_flutter_app/features/driver_client_map/ui/widgets/drivers_header.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class DriversListViewSeparated extends StatelessWidget {
  final ScrollController scrollController;
  final List<DriverData> drivers;
  final int? selectedDriverId;
  final ValueChanged<int> onDriverSelected;

  const DriversListViewSeparated({
    super.key,
    required this.scrollController,
    required this.drivers,
    required this.selectedDriverId,
    required this.onDriverSelected,
  });

  @override
  Widget build(BuildContext context) {
    return ListView.separated(
      controller: scrollController,
      itemCount: drivers.length + 1,
      padding: EdgeInsets.symmetric(horizontal: 16.w),
      itemBuilder: (context, index) {
        if (index == 0) return const DriversHeader();

        final driver = drivers[index - 1];
        final isSelected = driver.id == selectedDriverId;

        return GestureDetector(
          onTap: () => onDriverSelected(driver.id),
          child: DriverListItem(driver: driver, isSelected: isSelected),
        );
      },
      separatorBuilder: (context, index) {
        if (index == 0) return const SizedBox.shrink();
        return const Divider(
          thickness: 1,
          height: 1,
          color: ColorsManager.lightSilver,
          indent: 10,
          endIndent: 10,
        );
      },
    );
  }
}
