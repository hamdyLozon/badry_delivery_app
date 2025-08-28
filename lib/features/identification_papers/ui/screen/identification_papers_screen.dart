import 'package:badry_flutter_app/core/helper/spacing.dart';
import 'package:badry_flutter_app/core/theming/colors.dart';
import 'package:badry_flutter_app/core/theming/styles.dart';
import 'package:badry_flutter_app/core/widgets/custom_app_bar.dart';
import 'package:badry_flutter_app/core/widgets/custom_button.dart';
import 'package:badry_flutter_app/features/identification_papers/logic/identification_papers_cubit.dart';
import 'package:badry_flutter_app/features/identification_papers/ui/widgets/identification_papers_bloc_listener.dart';
import 'package:badry_flutter_app/features/identification_papers/ui/widgets/identification_papers_form_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class IdentificationPapersScreen extends StatelessWidget {
  const IdentificationPapersScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: customAppBar(context,
          centerTitle: true,
          backgroundColor: ColorsManager.appPrimaryColor,
          title: 'تحميل أوراق ثبوتية'),
      body: Padding(
        padding: EdgeInsetsDirectional.symmetric(horizontal: 20.w),
        child: Center(
          child: SingleChildScrollView(
            child: Column(
              children: [
                Container(
                    padding: EdgeInsetsDirectional.symmetric(
                        horizontal: 20.w, vertical: 30.h),
                    decoration: BoxDecoration(
                      color: ColorsManager.darkGray,
                      borderRadius: BorderRadius.all(Radius.circular(8.r)),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withValues(alpha: 0.05),
                          blurRadius: 10,
                          offset: const Offset(0, 4),
                        ),
                      ],
                    ),
                    child: IdentificationPapersFormWidget()),
                verticalSpace(40.h),
                CustomButton(
                  minWidth: double.infinity,
                  onPressed: () {
                    validateThenDoUplading(context);
                  },
                  shapeBorder: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16.r),
                  ),
                  child: Text(
                    'تأكيد',
                    style: TextStyles.font17DarkGrayBold,
                  ),
                ),
                IdentificationPapersBlocListener()
              ],
            ),
          ),
        ),
      ),
    );
  }

  void validateThenDoUplading(BuildContext context) {
    if (context
        .read<IdentificationPapersCubit>()
        .formKey
        .currentState!
        .validate()) {
      context.read<IdentificationPapersCubit>().emitUserDataUploadingStates();
    }
  }
}
