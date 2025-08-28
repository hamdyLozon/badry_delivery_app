import 'package:badry_flutter_app/core/theming/colors.dart';
import 'package:badry_flutter_app/features/driver_client_map/data/model/nearest_driver_response.dart';
import 'package:badry_flutter_app/features/driver_client_map/ui/widgets/driver_card_content_widget.dart';
import 'package:flutter/material.dart';

class DriverListItem extends StatelessWidget {
  final DriverData driver;
  final bool isSelected;

  const DriverListItem({
    super.key,
    required this.driver,
    required this.isSelected,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(vertical: 6),
      decoration: BoxDecoration(
        color: ColorsManager.offWhite,
        border: Border.all(
          color: isSelected ? ColorsManager.amber : Colors.white,
          width: 2,
        ),
        borderRadius: BorderRadius.circular(12),
      ),
      child: DriverCardContentWidget(driver: driver, isSelected: isSelected),
    );
  }
}
