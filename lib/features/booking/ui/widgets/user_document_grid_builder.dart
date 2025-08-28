import 'package:badry_flutter_app/features/auth/data/model/auth_response.dart';
import 'package:badry_flutter_app/features/booking/ui/widgets/document_card_item_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class UserDocumentGridBuilder extends StatelessWidget {
  final UserData userData;
  const UserDocumentGridBuilder({super.key, required this.userData});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 160.h,
      child: GridView.builder(
        scrollDirection: Axis.horizontal,
        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 1,
          mainAxisSpacing: 12.w,
          childAspectRatio: 0.8,
        ),
        itemCount: [
          if (userData.drivingTrainingLicense != null) 1 else 0,
          if (userData.verifiedDrivingLicense != null) 1 else 0,
          if (userData.cardNo != null) 1 else 0,
        ].reduce((a, b) => a + b),
        itemBuilder: (context, index) {
          final items = [
            if (userData.drivingTrainingLicense != null)
              DocumentCardItemWidget(
                title: 'رخصة تدريب القيادة',
                imagePath: userData.drivingTrainingLicense!,
              ),
            if (userData.verifiedDrivingLicense != null)
              DocumentCardItemWidget(
                title: 'رخصة قيادة موثقة',
                imagePath: userData.verifiedDrivingLicense!,
              ),
            if (userData.cardNo != null)
              DocumentCardItemWidget(
                title: 'الهوية الشخصية',
                imagePath: userData.cardNo!,
              ),
          ];

          // Apply left and right padding to first and last item
          final isFirst = index == 0;
          final isLast = index == items.length - 1;

          return Padding(
            padding: EdgeInsetsDirectional.only(
              start: isFirst ? 20.w : 0,
              end: isLast ? 20.w : 0,
            ),
            child: items[index],
          );
        },
      ),
    );
  }
}
