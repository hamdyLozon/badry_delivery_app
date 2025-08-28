import 'dart:io';

import 'package:badry_flutter_app/core/helper/extensions.dart';
import 'package:badry_flutter_app/core/helper/image_picker.dart';
import 'package:badry_flutter_app/core/helper/platform_permission_handler.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:permission_handler/permission_handler.dart';

class LoadFileHelper {
  File? singleFile = File('');

  LoadFileHelper();

  File? get file => singleFile;

  Future<void> _pickSingleImageFromGallery(BuildContext context,Function(File) file,) async {
    try {
      final status = await PlatformPermissionHandler.requestStoragePermission();

      if (_checkPermission(status)) {
        final image = await MyImagePicker().getImageFromGallery();
        if (image != null) {
          singleFile = image;
          file(image);
        }
      } else {
        if (context.mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
                content:
                    Text('تم رفض الإذن \n يرجى منح إذن التخزين لتحديد صورة')),
          );
        }
      }
    } catch (e) {
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('خطأ \n فشل في اختيار الصورة')),
        );
      }
    }
  }

  Future<void> _takeImageFromCamera(
    BuildContext context,
    Function(File) file,
  ) async {
    try {
      final status = await PlatformPermissionHandler.requestCameraPermission();

      if (_checkPermission(status)) {
        final image = await MyImagePicker().getImageFromCamera();
        if (image != null) {
          singleFile = image;
          file(image);
        }
      } else {
        if (context.mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
                content: Text(
                    'تم رفض الإذن \n يرجى منح الكاميرا الإذن لالتقاط الصورة')),
          );
        }
      }
    } catch (e) {
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('خطأ \n فشل في اخد صورة ')),
        );
      }
    }
  }

  bool _checkPermission(PermissionStatus status) {
    switch (status) {
      case PermissionStatus.granted:
        return true;
      case PermissionStatus.denied:
      case PermissionStatus.restricted:
      case PermissionStatus.limited:
        return false;
      case PermissionStatus.permanentlyDenied:
        openAppSettings();
        return false;
      default:
        return false;
    }
  }

  Future<void> showOptionsDialog(
    BuildContext context,
    Function(File) file,
  ) async {
    if (Platform.isIOS) {
      await _showIOSOptionsDialog(context, file);
    } else {
      await _showAndroidOptionsDialog(context, file);
    }
  }

  Future<void> _showAndroidOptionsDialog(
    BuildContext context,
    Function(File) file,
  ) async {
    await showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: Text('اختار'),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              ListTile(
                leading: const Icon(Icons.photo_library),
                title: const Text('المعرض'),
                onTap: () async {
                  context.pop();
                  await _pickSingleImageFromGallery(context,file);
                },
              ),
              ListTile(
                leading: const Icon(Icons.camera_alt),
                title: const Text('الكاميرا'),
                onTap: () async {
                  context.pop();
                  await _takeImageFromCamera(context, file);
                },
              ),
            ],
          ),
        );
      },
    );
  }

  Future<void> _showIOSOptionsDialog(
    BuildContext context,
    Function(File) file,
  ) async {
    await showCupertinoModalPopup(
      context: context,
      builder: (context) => CupertinoActionSheet(
        actions: [
          CupertinoActionSheetAction(
            onPressed: () {
              Navigator.pop(context);
              _pickSingleImageFromGallery(context,file);
            },
            child: const Text('المعرض'),
          ),
          CupertinoActionSheetAction(
            onPressed: () {
              Navigator.pop(context);
              _takeImageFromCamera(context, file);
            },
            child: const Text('الكاميرا'),
          ),
        ],
        cancelButton: CupertinoActionSheetAction(
          onPressed: () => Navigator.pop(context),
          isDestructiveAction: true,
          child: const Text('الغاء'),
        ),
      ),
    );
  }
}
