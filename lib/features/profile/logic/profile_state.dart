import 'dart:io';

import 'package:badry_flutter_app/core/helper/base_response.dart';
import 'package:badry_flutter_app/core/helper/permissions_manager.dart';
import 'package:badry_flutter_app/core/networking/api_error_model.dart';
import 'package:badry_flutter_app/features/auth/data/model/auth_response.dart';
import 'package:badry_flutter_app/features/profile/data/model/rating_response.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'profile_state.freezed.dart';

@freezed
class ProfileState<T> with _$ProfileState<T> {
  const factory ProfileState.initial() = Initial;
  const factory ProfileState.getUserDataLoading() = UserDataLoading;
  const factory ProfileState.getUserDataSuccess(AuthResponse authResponse) =
      UserDataSuccess;
  const factory ProfileState.getUserDataError(ApiErrorModel apiErrorModel) =
      UserDataError;
  // change text field availability
  const factory ProfileState.profileUpdateAvaiailbilty(
      bool isAvailableForUpdate) = ProfileUpdateAvaiailbilty;
  // gender dropdown
  const factory ProfileState.changeDropdownGenderItem(String gender) =
      DropdownGenderItemChanging;
  // edit profile
  const factory ProfileState.editUserDataLoading() = UserDataEditingLoading;
  const factory ProfileState.editUserDataSuccess(AuthResponse authResponse) =
      UserDataEditingSuccess;
  const factory ProfileState.editUserDataError(ApiErrorModel apiErrorModel) =
      UserDataEditingError;
  // get trainer rating
  const factory ProfileState.getTrainerRatingLoading() =
      TrainerRatingGettingLoading;
  const factory ProfileState.getTrainerRatingSuccess(
      RatingResponse ratingResponse) = TrainerRatingGettingSuccess;
  const factory ProfileState.getTrainerRatingError(
      ApiErrorModel apiErrorModel) = TrainerRatingGettingError;
  // get trainer rating
  const factory ProfileState.logoutLoading() = LogoutLoading;
  const factory ProfileState.logoutSuccess(BaseResponse logoutResponse) =
      LogoutSuccess;
  const factory ProfileState.logoutError(ApiErrorModel apiErrorModel) =
      LogoutError;
  // pick new Image
  const factory ProfileState.changeCapturedImage(File imageFile) =
      CapturedImageChanging;
  const factory ProfileState.idCardImageChanged(File imageFile) =
      IdCardImageChanged;
  const factory ProfileState.trainingLicenseImageChanged(File imageFile) =
      TrainingLicenseImageChanged;
  const factory ProfileState.verifiedLicenseImageChanged(File imageFile) =
      VerifiedLicenseImageChanged;

  const factory ProfileState.userPermissions(
      PermissionsManager permissionsManager) = UserPermissions;
}
