import 'package:badry_flutter_app/core/helper/spacing.dart';
import 'package:badry_flutter_app/core/theming/colors.dart';
import 'package:badry_flutter_app/features/my_journey/data/model/reservation.dart';
import 'package:badry_flutter_app/features/my_journey/ui/widget/comment_form_field.dart';
import 'package:badry_flutter_app/features/my_journey/ui/widget/header_reating_section_widget.dart';
import 'package:badry_flutter_app/features/my_journey/ui/widget/reating_button_widget.dart';
import 'package:badry_flutter_app/features/my_journey/ui/widget/star_rating_section_widget.dart';
import 'package:flutter/material.dart';

class RatingDialog extends StatelessWidget {
  final Reservation reservation;
  const RatingDialog({super.key, required this.reservation});

  @override
  Widget build(BuildContext context) {
    return Dialog(
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16.0),
      ),
      backgroundColor: ColorsManager.darkerGray,
      child: Container(
        padding: const EdgeInsets.all(24.0),
        constraints: const BoxConstraints(maxWidth: 350),
        child: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              HeaderReatingSectionWidget(),
              verticalSpace(24),
              StarRatingSectionWidget(),
              verticalSpace(10),
              CommentFormField(),
              verticalSpace(10),
              ReatingButtonWidget(reservation: reservation),
              verticalSpace(16),
            ],
          ),
        ),
      ),
    );
  }
}
