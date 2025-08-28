import 'package:badry_flutter_app/core/helper/constant_size.dart';
import 'package:badry_flutter_app/core/helper/shared_pref_helper.dart';
import 'package:badry_flutter_app/core/networking/dio_factory.dart';
import 'package:badry_flutter_app/features/auth/data/model/verification_code_body_request.dart';
import 'package:badry_flutter_app/features/auth/data/repo/auth_repo.dart';
import 'package:badry_flutter_app/features/auth/logic/auth_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class VerificationCodeCubit extends Cubit<AuthState> {
  final AuthRepo _authRepo;
  VerificationCodeCubit(this._authRepo) : super(const AuthState.initial());

  String? otpError = '';
  String otp = '';

  void emitVerificationCodeStates(int userId) async {
    emit(const AuthState.sendVerificationCodeLoading());
    final response = await _authRepo.sendVerificationCode(
        VerificationCodeBodyRequest(
          code: int.parse(otp),
        ),
        userId);
    response.when(
      success: (authResponse) async{
        saveUserToken(authResponse.data.token!);
        // set user data in shared pref
        await SharedPrefHelper.setUser(authResponse.data);
        emit(AuthState.sendVerificationCodeSuccess(authResponse));
      },
      failure: (apiErrorModel) {
        emit(
          AuthState.sendVerificationCodeError(
            apiErrorModel,
          ),
        );
      },
    );
  }

  bool validateOtp() {
    if (otp.length < 4) {
      otpError = "رمز التحقق يجب ان يتكون من 5 خانات";
    } else if (!RegExp(r'^[0-9]+$').hasMatch(otp)) {
      otpError = "رمز التحقق يجب ان يتكون من أرقام فقط";
    } else {
      otpError = null;
    }

    emit(AuthState.otpValidationError(otpError));

    return otpError == null;
  }

  Future<void> saveUserToken(String token) async {
    await SharedPrefHelper.setSecuredString(SharedPrefKeys.userToken, token);
    DioFactory.setTokenIntoHeaderAfterLogin(token);
  }
}
