import 'package:badry_flutter_app/features/auth/data/model/user_role.dart';

class PermissionsManager {
  final UserRole role;

  PermissionsManager(this.role);

  bool canUploadIdentificationPapers() {
    return role == UserRole.trainer;
  }

  bool isTrainerProfile() {
    return role == UserRole.trainer;
  }

  bool isTrainerNotification() {
    return role == UserRole.trainer;
  }

  bool isTrainerReservationScreen() {
    return role == UserRole.trainer;
  }
}