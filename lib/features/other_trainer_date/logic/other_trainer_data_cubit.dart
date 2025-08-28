import 'dart:io';

import 'package:badry_flutter_app/core/helper/load_image_helper.dart';
import 'package:badry_flutter_app/core/helper/shared_pref_helper.dart';
import 'package:badry_flutter_app/features/auth/data/model/auth_response.dart';
import 'package:badry_flutter_app/features/other_trainer_date/data/other_trainer_data_repo.dart';
import 'package:badry_flutter_app/features/other_trainer_date/logic/other_trainer_data_state.dart';
import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class OtherTrainerDataCubit extends Cubit<OtherTrainerDataState> {
  final OtherTrainerDataRepo _otherTrainerDataRepo;
  late LoadFileHelper loaduserImage = LoadFileHelper();
  File? fileImage;
  final formKey = GlobalKey<FormState>();
  TextEditingController experienceController = TextEditingController();
  TextEditingController carNameController = TextEditingController();
  TextEditingController hourPriceController = TextEditingController();
  String? selectedGender = 'male';

  OtherTrainerDataCubit(this._otherTrainerDataRepo)
      : super(const OtherTrainerDataState.initial());

  void emitUserDataUploadingStates() async {
    emit(const OtherTrainerDataState.uploadUserDataLoading());
    final userData = await SharedPrefHelper.getUser();
    final response = await _otherTrainerDataRepo.editUserData(
        userData!.user!.id,
        FormData.fromMap(
          {
            'name': userData.user!.name!,
            'no_mobile': userData.user!.noMobile,
            'city': userData.user!.city,
            'region': userData.user!.region,
            'gender': userData.user!.gender,
            'experience': int.parse(experienceController.text),
            'care_name': carNameController.text,
            'price_hour': int.parse(hourPriceController.text),
            'image': fileImage?.path,
          },
        ));
    response.when(
      success: (authResponse) async {
        updateUserData(userData, authResponse);
        emit(OtherTrainerDataState.uploadUserDataSuccess(authResponse));
      },
      failure: (apiErrorModel) {
        emit(
          OtherTrainerDataState.uploadUserDataError(
            apiErrorModel,
          ),
        );
      },
    );
  }

  void updateUserData(AuthData userData, AuthResponse authResponse) async {
    final updatedUser = userData.user!.copyWith(
        experience: authResponse.data.user!.experience,
        careName: authResponse.data.user!.careName,
        priceHour: authResponse.data.user!.priceHour,
        );
    await SharedPrefHelper.updateUser(
      AuthData(user: updatedUser),
    );
  }
}
