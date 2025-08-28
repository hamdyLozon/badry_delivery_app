import 'package:badry_flutter_app/features/profile/data/model/rating_response.dart';
import 'package:badry_flutter_app/features/profile/ui/widget/my_review_item_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class MyReviewListBuilder extends StatelessWidget {
  final List<Rating> ratingList;
  const MyReviewListBuilder({
    super.key,
    required this.ratingList,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 300.h,
      child: ListView.builder(
        itemCount: ratingList.length,
        itemBuilder: (context, index) {
          return Padding(
            padding: EdgeInsetsDirectional.only(top: 16.h),
            child: MyReviewItemWidget(
              rating: ratingList[index],
            ),
          );
        },
      ),
    );
  }
}
