import 'package:badry_flutter_app/core/helper/spacing.dart';
import 'package:badry_flutter_app/core/theming/colors.dart';
import 'package:badry_flutter_app/core/theming/styles.dart';
import 'package:badry_flutter_app/core/widgets/custom_text_form_field.dart';
import 'package:badry_flutter_app/features/profile/ui/widget/row_with_text_and_arrow_icon_widget.dart';
import 'package:flutter/material.dart';

class VisaCardWidget extends StatelessWidget {
  final String firstText;
  final String scoundText;
  final String firstHine;
  final String scoundHint;
  final Widget? suffixIcon;
  const VisaCardWidget({
    super.key,
    required this.firstText,
    required this.scoundText,
    required this.firstHine,
    required this.scoundHint, this.suffixIcon,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          flex: 5,
          child: Column(
            children: [
              RowWithTextAndArrowIconWidget(
                text: firstText,
                icon: Icon(null),
              ),
              verticalSpace(10),
              CustomTextFormField(
                hintText: firstHine,
                controller: TextEditingController(),
                validator: (p0) {
                  return null;
                },
                backgroundColor: ColorsManager.softGray,
                hintStyle: TextStyles.font17NearBlackRegular,
                suffixIcon: suffixIcon ?? SizedBox.shrink(),
              ),
            ],
          ),
        ),
        horizontalSpace(12),
        Expanded(
          flex: 3,
          child: Column(
            children: [
              RowWithTextAndArrowIconWidget(
                text: scoundText,
                icon: Icon(null),
              ),
              verticalSpace(10),
              CustomTextFormField(
                hintText: scoundHint,
                controller: TextEditingController(),
                validator: (p0) {
                  return null;
                },
                backgroundColor: ColorsManager.softGray,
                hintStyle: TextStyles.font17NearBlackRegular,
              ),
            ],
          ),
        )
      ],
    );
  }
}
