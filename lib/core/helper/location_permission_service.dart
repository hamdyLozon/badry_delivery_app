import 'package:permission_handler/permission_handler.dart';

class LocationPermissionService {
  Future<bool> checkAndRequest() async {
    var status = await Permission.location.status;
    if (status.isGranted) {
      return true;
    } else if (status.isDenied || status.isRestricted) {
      status = await Permission.location.request();
      return status.isGranted;
    } else if (status.isPermanentlyDenied) {
      openAppSettings();
      return false;
    }
    return false;
  }
}
