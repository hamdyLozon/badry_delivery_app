import 'package:badry_flutter_app/features/location_map/ui/widgets/location_name_item_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class LocationsListBuilder extends StatelessWidget {
  const LocationsListBuilder({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 50.h,
      margin: EdgeInsets.symmetric(vertical: 25.w),
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        itemCount: 4,
        itemBuilder: (context, index) {
          return LocationNameItemWidget();
        },
      ),
    );
  }
}
