import 'package:badry_flutter_app/core/helper/firebase_real_time_helper.dart';
import 'package:badry_flutter_app/core/shared/data/repo/activation_user_repo.dart';
import 'package:badry_flutter_app/core/shared/logic/activation_user_state.dart';
import 'package:badry_flutter_app/features/auth/data/model/user_role.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class ActivationUserCubit extends Cubit<ActivationUserState> {
  final ActivationUserRepo activationUserRepo;
  final FirebaseRealTimeHelper firebaseRealTime;

  ActivationUserCubit(this.activationUserRepo, this.firebaseRealTime)
      : super(const ActivationUserState.initial());

  final Map<int, bool> userActivationMap = {};

  Future<void> emitUserActivation(
      int userId, bool currentStatus, int roleId) async {
    emit(const ActivationUserState.toggleUserActivationLoading());

    final result =
        await activationUserRepo.postActivationFromAdmin(userId, roleId);

    result.when(
      success: (response) {
        final newStatus = !currentStatus;
        userActivationMap[userId] = newStatus;

        _updateActivationStatusInFirebase(
          userId: userId,
          isActive: newStatus,
          roleId: roleId,
        );

        emit(ActivationUserState.toggleUserActivationSuccess(response));
      },
      failure: (error) {
        emit(ActivationUserState.toggleUserActivationError(error));
      },
    );
  }

  void _updateActivationStatusInFirebase({
    required int userId,
    required bool isActive,
    required int roleId,
  }) {
    int roleNumber = roleId - 1;
    final role = UserRole.mapRole(roleNumber);
    switch (role) {
      case UserRole.trainer:
        firebaseRealTime.updateTrainerLocationParameter(userId, isActiveByAdmin: isActive);
        break;
      case UserRole.driver:
        firebaseRealTime.updateDriverLocationParameter(userId, isActiveByAdmin: isActive);
        break;
      default:
        break;
    }
  }

  bool getActivationStatus(int userId, bool defaultValue) {
    return userActivationMap[userId] ?? defaultValue;
  }
}
