import 'package:badry_flutter_app/core/di/dependancy_injection.dart';
import 'package:badry_flutter_app/core/helper/spacing.dart';
import 'package:badry_flutter_app/core/theming/styles.dart';
import 'package:badry_flutter_app/features/profile/logic/profile_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class CaptureImageDialog extends StatelessWidget {
  final dynamic imageFile;

  const CaptureImageDialog({
    super.key,
    required this.imageFile,
  });

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (providerContext) => getIt<ProfileCubit>(),
      child: AlertDialog(
        title: Text(
          'تم التقاط الصورة',
          style: TextStyles.font17NearBlackRegular,
        ),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Image.file(
              imageFile,
              height: 200.h,
              width: 200.w,
              fit: BoxFit.cover,
            ),
            verticalSpace(16),
            Text(
              'هل تريد حفظ هذه الصورة؟',
              style: TextStyles.font17NearBlackRegular,
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () {
              Navigator.of(context).pop();
              context.read<ProfileCubit>().cancelImageCapture();
            },
            child: Text('إلغاء', style: TextStyles.font14AmberMedium),
          ),
          TextButton(
            onPressed: () {
              Navigator.of(context).pop();
              context.read<ProfileCubit>().saveCapturedImage(imageFile.path);
            },
            child: Text('حفظ', style: TextStyles.font14AmberMedium),
          ),
        ],
      ),
    );
  }
}
