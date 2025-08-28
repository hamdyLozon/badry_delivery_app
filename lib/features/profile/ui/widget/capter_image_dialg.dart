import 'dart:io';

import 'package:badry_flutter_app/core/di/dependancy_injection.dart';
import 'package:badry_flutter_app/core/theming/colors.dart';
import 'package:badry_flutter_app/core/theming/styles.dart';
import 'package:badry_flutter_app/features/profile/logic/profile_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class CapterImageDialog extends StatelessWidget {
  final File imageFile;
  final BuildContext blocBuilderContext;

  const CapterImageDialog({
    super.key,
    required this.imageFile,
    required this.blocBuilderContext,
  });

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (providerContext) => getIt<ProfileCubit>(),
      child: Dialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        backgroundColor: Colors.white,
        elevation: 6,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(14),
                child: Image.file(
                  imageFile,
                  height: 200,
                  width: double.infinity,
                  fit: BoxFit.cover,
                ),
              ),
              const SizedBox(height: 20),
              Text(
                'هل تريد حفظ هذه الصورة؟',
                style: TextStyles.font17NearBlackRegular,
              ),
              const SizedBox(height: 24),
              Row(
                children: [
                  Expanded(
                    child: OutlinedButton(
                      onPressed: () {
                        Navigator.of(blocBuilderContext).pop();
                        blocBuilderContext
                            .read<ProfileCubit>()
                            .cancelImageCapture();
                      },
                      style: OutlinedButton.styleFrom(
                        side: BorderSide(color: ColorsManager.appPrimaryColor),
                        foregroundColor: ColorsManager.appPrimaryColor,
                        padding: const EdgeInsets.symmetric(vertical: 14),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                      child: Text(
                        'إلغاء',
                        style: TextStyles.font14AmberMedium,
                      ),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: ElevatedButton(
                      onPressed: () {
                        Navigator.of(blocBuilderContext).pop();
                        blocBuilderContext
                            .read<ProfileCubit>()
                            .saveCapturedImage(imageFile.path);
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: ColorsManager.appPrimaryColor,
                        foregroundColor: Colors.white,
                        padding: const EdgeInsets.symmetric(vertical: 14),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                      child: Text(
                        'حفظ',
                        style: TextStyles.font14WhiteMedium,
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
