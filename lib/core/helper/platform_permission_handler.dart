import 'dart:io';
import 'package:permission_handler/permission_handler.dart';


class PlatformPermissionHandler {
  static Future<PermissionStatus> requestStoragePermission() async {
    if (Platform.isAndroid) {
      return await Permission.storage.request();
    } else {
      return await Permission.photos.request();
    }
  }

  static Future<PermissionStatus> requestCameraPermission() async {
    return await Permission.camera.request();
  }
}
