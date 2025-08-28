import 'package:badry_flutter_app/core/helper/constant_size.dart';
import 'package:badry_flutter_app/core/helper/shared_pref_helper.dart';
import 'package:badry_flutter_app/core/networking/dio_factory.dart';
import 'package:badry_flutter_app/features/auth/data/model/role_body_request.dart';
import 'package:badry_flutter_app/features/auth/data/model/sign_in_body_request.dart';
import 'package:badry_flutter_app/features/auth/data/repo/auth_repo.dart';
import 'package:badry_flutter_app/features/auth/logic/auth_state.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class SignInCubit extends Cubit<AuthState> {
  final AuthRepo _authRepo;
  SignInCubit(this._authRepo) : super(const AuthState.initial());

  TextEditingController mobileNumberController = TextEditingController();
  final formKey = GlobalKey<FormState>();

  void emitSignInStates() async {
    emit(const AuthState.signInLoading());
    String? fcmToken =
        await SharedPrefHelper.getSecuredString(SharedPrefKeys.fcmToken);
    if (fcmToken!.isEmpty) {
      fcmToken = await FirebaseMessaging.instance.getToken();
    }
    final response = await _authRepo.signIn(
      SignInBodyRequest(
        mobileNumber: mobileNumberController.text,
        fcmToken: fcmToken!,
      ),
    );
    response.when(
      success: (authResponse) async {

        emit(AuthState.signInSuccess(authResponse));
      },
      failure: (apiErrorModel) {
        emit(
          AuthState.signInError(
            apiErrorModel,
          ),
        );
      },
    );
  }

  void emitRoleStates(int roleId) async {
    emit(const AuthState.setRoleLoading());
    String? fcmToken =
        await SharedPrefHelper.getSecuredString(SharedPrefKeys.fcmToken);
    if (fcmToken!.isEmpty) {
      fcmToken = await FirebaseMessaging.instance.getToken();
    }
    final response = await _authRepo.setRole(
      RoleBodyRequest(
        roleId: roleId,
        fcmToken: fcmToken!,
      ),
    );
    response.when(
      success: (baseResponse) async {

        emit(AuthState.setRoleSuccess(baseResponse));
      },
      failure: (apiErrorModel) {
        emit(
          AuthState.setRoleError(
            apiErrorModel,
          ),
        );
      },
    );
  }
}
