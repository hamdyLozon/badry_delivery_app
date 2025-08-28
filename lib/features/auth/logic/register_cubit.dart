import 'package:badry_flutter_app/core/helper/constant_size.dart';
import 'package:badry_flutter_app/core/helper/shared_pref_helper.dart';
import 'package:badry_flutter_app/core/networking/dio_factory.dart';
import 'package:badry_flutter_app/features/auth/data/model/register_body_request.dart';
import 'package:badry_flutter_app/features/auth/data/repo/auth_repo.dart';
import 'package:badry_flutter_app/features/auth/logic/auth_state.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class RegisterCubit extends Cubit<AuthState> {
  final AuthRepo _authRepo;
  RegisterCubit(this._authRepo) : super(const AuthState.initial());

  

  int? roleID;
  String? gender;
  TextEditingController nameController = TextEditingController();
  TextEditingController mobileNumberController = TextEditingController();
  TextEditingController emailController = TextEditingController();
  TextEditingController cityController = TextEditingController();
  TextEditingController regionController = TextEditingController();
  final formKey = GlobalKey<FormState>();

  void emitRegisterStates() async {
    emit(const AuthState.registerLoading());
    String? fcmToken;
    if (fcmToken!.isEmpty) {
      fcmToken = await FirebaseMessaging.instance.getToken();
    }
    final response = await _authRepo.register(
      RegisterBodyRequest(
          roleId: roleID!,
          gender: gender!,
          name: nameController.text,
          noMobile: mobileNumberController.text,
          email: emailController.text,
          city: cityController.text,
          region: regionController.text,
          fcmToken: fcmToken!),
    );
    response.when(
      success: (authResponse) async {
        
        await SharedPrefHelper.setData(
            SharedPrefKeys.role, authResponse.data.roleNumber);
        emit(AuthState.registerSuccess(authResponse));
      },
      failure: (apiErrorModel) {
        emit(
          AuthState.registerError(
            apiErrorModel,
          ),
        );
      },
    );
  }
}
