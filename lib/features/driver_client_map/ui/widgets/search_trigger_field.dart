import 'package:badry_flutter_app/core/helper/spacing.dart';
import 'package:badry_flutter_app/core/theming/styles.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class SearchTriggerField extends StatelessWidget {
  final String hintText;
  final VoidCallback onTap;
  final String?
      selectedLocationText; // Optional: Display selected location instead of hint

  const SearchTriggerField({
    super.key,
    required this.hintText,
    required this.onTap,
    this.selectedLocationText,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 15.w, vertical: 10.h),
      child: InkWell(
        onTap: onTap,
        child: Container(
          padding: EdgeInsets.symmetric(vertical: 15.w, horizontal: 20.h),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(10.r),
            color: Colors.white,
          ),
          child: Row(
            children: [
              const Icon(Icons.search, color: Colors.grey),
              horizontalSpace(10),
              Expanded(
                child: Text(
                  hintText,
                  style: selectedLocationText != null
                      ? TextStyles.font16BlackRegular
                      : TextStyles.font16MediumlittleDarkGrayMedium,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
              // Optionally add a clear button if selectedLocationText is shown?
              // if (selectedLocationText != null) ...
            ],
          ),
        ),
      ),
    );
  }
}
