import 'package:badry_flutter_app/core/helper/spacing.dart';
import 'package:badry_flutter_app/core/theming/colors.dart';
import 'package:badry_flutter_app/features/driver_client_map/data/model/trip_status_response.dart';
import 'package:badry_flutter_app/features/driver_client_map/ui/widgets/driver_reating_button_widget.dart';
import 'package:badry_flutter_app/features/driver_client_map/ui/widgets/driver_star_rating_section_widget.dart';
import 'package:badry_flutter_app/features/driver_client_map/ui/widgets/rate_note_form_field.dart';
import 'package:badry_flutter_app/features/my_journey/ui/widget/header_reating_section_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class DriverRatingDialog extends StatelessWidget {
  final TripData tripData;
  const DriverRatingDialog({super.key, required this.tripData});

  @override
  Widget build(BuildContext context) {
    return Dialog(
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16.0),
      ),
      backgroundColor: ColorsManager.darkerGray,
      child: Container(
        padding: const EdgeInsets.all(24.0),
        constraints: BoxConstraints(maxWidth: 350.w),
        child: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              HeaderReatingSectionWidget(),
              verticalSpace(24),
              DriverStarRatingSectionWidget(),
              verticalSpace(10),
              RateNoteFormField(),
              verticalSpace(10),
              DriverReatingButtonWidget(tripData: tripData),
              verticalSpace(16),
            ],
          ),
        ),
      ),
    );
  }
}
