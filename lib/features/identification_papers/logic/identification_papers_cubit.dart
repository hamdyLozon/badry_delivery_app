import 'package:badry_flutter_app/core/helper/load_image_helper.dart';
import 'package:badry_flutter_app/core/helper/shared_pref_helper.dart';
import 'package:badry_flutter_app/features/auth/data/model/auth_response.dart';
import 'package:badry_flutter_app/features/identification_papers/data/identification_papers_repo.dart';
import 'package:badry_flutter_app/features/identification_papers/logic/identification_papers_state.dart';
import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class IdentificationPapersCubit extends Cubit<IdentificationPapersState> {
  final IdentificationPapersRepo _authRepo;
  late LoadFileHelper loaduserImage = LoadFileHelper();
  IdentificationPapersCubit(this._authRepo)
      : super(const IdentificationPapersState.initial());

  TextEditingController cardNumberController = TextEditingController();
  TextEditingController drivingTrainingLicenseController =
      TextEditingController();
  TextEditingController bankAccountNumberController = TextEditingController();
  TextEditingController verifiedDrivingLicenseController =
      TextEditingController();
  final formKey = GlobalKey<FormState>();

  void emitUserDataUploadingStates() async {
    emit(const IdentificationPapersState.uploadUserDataLoading());
    final userData = await SharedPrefHelper.getUser();
    final response = await _authRepo.editUserData(
        userData!.user!.id,
        FormData.fromMap(
          {
            'name': userData.user!.name!,
            'no_mobile': userData.user!.noMobile,
            'city': userData.user!.city,
            'region': userData.user!.region,
            'gender': userData.user!.gender,
            'card_no': await MultipartFile.fromFile(
              cardNumberController.text,
            ),
            'Bank_Account_Number': bankAccountNumberController.text,
            'Driving_Training_License': await MultipartFile.fromFile(
                drivingTrainingLicenseController.text),
            'Verified_Driving_License': await MultipartFile.fromFile(
                verifiedDrivingLicenseController.text),
          },
        ));
    response.when(
      success: (authResponse) async {
        updateUserData(userData, authResponse);
        emit(IdentificationPapersState.uploadUserDataSuccess(authResponse));
      },
      failure: (apiErrorModel) {
        emit(
          IdentificationPapersState.uploadUserDataError(
            apiErrorModel,
          ),
        );
      },
    );
  }

  void updateUserData(AuthData userData, AuthResponse authResponse) async {
    final updatedUser = userData.user!.copyWith(
      cardNo: authResponse.data.user!.bankAccountNumber,
      longitude: authResponse.data.user!.cardNo,
      drivingTrainingLicense: authResponse.data.user!.drivingTrainingLicense,
      verifiedDrivingLicense: authResponse.data.user!.verifiedDrivingLicense,
    );
    await SharedPrefHelper.updateUser(
      AuthData(user: updatedUser),
    );
  }
}
