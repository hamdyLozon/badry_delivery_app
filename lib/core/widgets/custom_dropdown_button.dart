import 'package:badry_flutter_app/core/theming/colors.dart';
import 'package:badry_flutter_app/core/theming/styles.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class CustomDropdownButton extends StatelessWidget {
  const CustomDropdownButton({
    super.key,
    required this.items,
    required this.onChanged,
    this.hint,
    this.validator,
    this.alignment = AlignmentDirectional.centerStart,
    this.autofocus = false,
    this.elevation = 8,
    required this.value,
  });

  final Map<String, dynamic> items;
  final dynamic value;
  final Function(dynamic)? onChanged;
  final Widget? hint;
  final int elevation;
  final bool autofocus;
  final AlignmentDirectional alignment;

  final String? Function(dynamic)? validator;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(10.r),
        color: ColorsManager.lightGrayish,
      ),
      child: DropdownButtonHideUnderline(
        child: DropdownButtonFormField(
          dropdownColor: ColorsManager.lightGrayish,
          value: value,
          items: dropDownItem(items),
          onChanged: onChanged,
          hint: hint,
          style: TextStyles.font16BlackRegular,
          alignment: alignment,
          autofocus: autofocus,
          elevation: elevation,
          validator: validator,
          icon: Icon(
            Icons.arrow_drop_down,
            color: Colors.black,
          ),
          decoration: InputDecoration(
            focusedBorder: OutlineInputBorder(
              borderSide: const BorderSide(
                color: ColorsManager.yellowPrimarySwatch,
                width: 1.3,
              ),
              borderRadius: BorderRadius.circular(8.0.r),
            ),
            contentPadding:
                EdgeInsets.symmetric(horizontal: 18.w, vertical: 18.h),
            border: OutlineInputBorder(
              borderRadius: BorderRadius.all(
                Radius.circular(
                  8.r,
                ),
              ),
            ),
            enabledBorder: OutlineInputBorder(
              borderSide: const BorderSide(
                color: ColorsManager.littleDarkGray,
                width: 1.3,
              ),
              borderRadius: BorderRadius.circular(8.0.r),
            ),
          ),
        ),
      ),
    );
  }

  List<DropdownMenuItem<String>> dropDownItem(
      Map<String, dynamic> displayValues) {
    return displayValues.entries.map<DropdownMenuItem<String>>((dynamic entry) {
      return DropdownMenuItem<String>(
        value: entry.key,
        child: Text(
          entry.value,
          style: TextStyles.font16BlackRegular,
        ),
      );
    }).toList();
  }
}
