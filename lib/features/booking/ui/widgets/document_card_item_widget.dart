import 'dart:io';

import 'package:badry_flutter_app/core/networking/api_constants.dart';
import 'package:badry_flutter_app/core/theming/colors.dart';
import 'package:badry_flutter_app/core/theming/styles.dart';
import 'package:badry_flutter_app/features/booking/ui/widgets/interactive_viewer_dialog.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class DocumentCardItemWidget extends StatelessWidget {
  final String imagePath;
  final String title;
  final void Function()? onTapEdit;
  final bool isLocal;

  const DocumentCardItemWidget({
    super.key,
    required this.title,
    required this.imagePath,
    this.onTapEdit,
    this.isLocal = false,
  });

  @override
  Widget build(BuildContext context) {
    final imageUrl = isLocal
        ? imagePath
        : '${ApiConstants.apiBaseUrl}public/$imagePath';

    return GestureDetector(
      onTap: () {
        showDialog(
          context: context,
          builder: (context) => isLocal
              ? InteractiveViewerDialog.localImage(imagePath)
              : InteractiveViewerDialog(imagePath: imageUrl),
        );
      },
      child: Container(
        decoration: BoxDecoration(
          color: Colors.grey,
          border: Border.all(color: ColorsManager.amber, width: 2.w),
          borderRadius: BorderRadius.circular(12.r),
          boxShadow: [
            BoxShadow(
              color: Colors.black12,
              blurRadius: 6,
              offset: Offset(0, 2),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Expanded(
              child: ClipRRect(
                borderRadius: BorderRadius.all(Radius.circular(12.r)),
                child: Stack(
                  children: [
                    Positioned.fill(
                      child: isLocal
                          ? Image.file(
                              File(imagePath),
                              fit: BoxFit.cover,
                            )
                          : CachedNetworkImage(
                              imageUrl: imageUrl,
                              fit: BoxFit.cover,
                              placeholder: (context, url) => const Center(
                                child: CircularProgressIndicator(
                                  color: ColorsManager.amber,
                                ),
                              ),
                              errorWidget: (context, url, error) =>
                                  const Center(child: Icon(Icons.error)),
                            ),
                    ),
                    if (onTapEdit != null)
                      Positioned(
                        top: 8,
                        left: 8,
                        child: GestureDetector(
                          onTap: onTapEdit,
                          child: Container(
                            padding: const EdgeInsets.all(6),
                            decoration: const BoxDecoration(
                              color: Colors.black45,
                              shape: BoxShape.circle,
                            ),
                            child: const Icon(
                              Icons.edit,
                              color: Colors.white,
                              size: 20,
                            ),
                          ),
                        ),
                      ),
                    Positioned(
                      bottom: 0,
                      left: 0,
                      right: 0,
                      child: Container(
                        padding: EdgeInsets.symmetric(
                            vertical: 8.h, horizontal: 8.w),
                        decoration: BoxDecoration(
                          gradient: LinearGradient(
                            colors: [
                              Colors.black.withValues(alpha: .9),
                              Colors.transparent,
                            ],
                            begin: Alignment.bottomCenter,
                            end: Alignment.topCenter,
                          ),
                        ),
                        child: Text(
                          title,
                          style: TextStyles.font14AmberMedium,
                          textAlign: TextAlign.center,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
