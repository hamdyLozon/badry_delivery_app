import 'package:badry_flutter_app/core/helper/constant_size.dart';
import 'package:badry_flutter_app/core/helper/load_image_helper.dart';
import 'package:badry_flutter_app/core/helper/shared_pref_helper.dart';
import 'package:badry_flutter_app/features/auth/data/model/user_role.dart';
import 'package:badry_flutter_app/features/profile/data/repo/profile_repo.dart';
import 'package:badry_flutter_app/features/profile/logic/profile_state.dart';
import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:url_launcher/url_launcher.dart';

class ProfileCubit extends Cubit<ProfileState> {
  final ProfileRepo _profileRepo;
  late LoadFileHelper loaduserImage = LoadFileHelper();
  ProfileCubit(this._profileRepo) : super(const ProfileState.initial());

  TextEditingController mobileNumberController = TextEditingController();
  TextEditingController nameController = TextEditingController();
  TextEditingController cityController = TextEditingController();
  TextEditingController regionController = TextEditingController();
  // trainer
  TextEditingController experienceController = TextEditingController();
  TextEditingController carNameController = TextEditingController();
  TextEditingController priceHourController = TextEditingController();
  String idCardImagePath = '';
  String drivingTrainingLicensePath = '';
  String verifiedDrivingLicensePath = '';
  //admin
  TextEditingController basePriceController = TextEditingController();
  TextEditingController pricePerKMController = TextEditingController();
  TextEditingController pricePerMinuteController = TextEditingController();
  TextEditingController commissionController = TextEditingController();
  String? gender;
  String? imageFromResponse;
  String profileimageFromDevice = '';
  final formKey = GlobalKey<FormState>();

  final genderMap = {
    'male': 'ذكر',
    'female': 'أنثى',
  };

  void emitUserDataStates() async {
    emit(const ProfileState.getUserDataLoading());
    final userData = await SharedPrefHelper.getUser();
    final response = await _profileRepo.getUserData(userData!.user!.id);
    response.when(
      success: (authResponse) async {
        emit(ProfileState.getUserDataSuccess(authResponse));
        emit(ProfileState.profileUpdateAvaiailbilty(false));
      },
      failure: (apiErrorModel) {
        emit(
          ProfileState.getUserDataError(
            apiErrorModel,
          ),
        );
        emit(ProfileState.profileUpdateAvaiailbilty(false));
      },
    );
  }

  void emitLogoutStates() async {
    emit(const ProfileState.logoutLoading());
    final response = await _profileRepo.logout();
    response.when(
      success: (authResponse) async {
        SharedPrefHelper.clearAllData();
        SharedPrefHelper.clearAllSecuredData();
        emit(ProfileState.logoutSuccess(authResponse));
      },
      failure: (apiErrorModel) {
        emit(
          ProfileState.logoutError(
            apiErrorModel,
          ),
        );
      },
    );
  }

  void emitUserDataEditingStates() async {
    emit(const ProfileState.editUserDataLoading());

    final userData = await SharedPrefHelper.getUser();

    Map<String, dynamic> formData = await getFormDataToSpecificRole();
    final response = await _profileRepo.editUserData(
      userData!.user!.id,
      FormData.fromMap(
        {
          'name': nameController.text,
          'no_mobile': mobileNumberController.text,
          'city': cityController.text,
          'region': regionController.text,
          'gender': gender,
          'image': profileimageFromDevice.isNotEmpty
              ? await MultipartFile.fromFile(profileimageFromDevice)
              : profileimageFromDevice,
          'care_name': carNameController.text,
          ...formData,
        },
      ),
    );
    response.when(
      success: (authResponse) async {
        emit(ProfileState.editUserDataSuccess(authResponse));
        emit(ProfileState.profileUpdateAvaiailbilty(false));
      },
      failure: (apiErrorModel) {
        emit(
          ProfileState.editUserDataError(
            apiErrorModel,
          ),
        );
        emit(ProfileState.profileUpdateAvaiailbilty(false));
      },
    );
  }

  void emitGetTrainerRating() async {
    emit(const ProfileState.getTrainerRatingLoading());
    final userData = await SharedPrefHelper.getUser();
    final response = await _profileRepo.getTrainerRating(userData!.user!.id);
    response.when(
      success: (authResponse) async {
        emit(ProfileState.getTrainerRatingSuccess(authResponse));
        emit(ProfileState.profileUpdateAvaiailbilty(false));
      },
      failure: (apiErrorModel) {
        emit(
          ProfileState.getTrainerRatingError(
            apiErrorModel,
          ),
        );
      },
    );
  }

  void emitGetDriverRating() async {
    emit(const ProfileState.getTrainerRatingLoading());
    final userData = await SharedPrefHelper.getUser();
    final response =
        await _profileRepo.getAllReviewsDrivers(userData!.user!.id);
    response.when(
      success: (authResponse) async {
        emit(ProfileState.getTrainerRatingSuccess(authResponse));
        emit(ProfileState.profileUpdateAvaiailbilty(false));
      },
      failure: (apiErrorModel) {
        emit(
          ProfileState.getTrainerRatingError(
            apiErrorModel,
          ),
        );
      },
    );
  }

  void emitUpdateVisibility(bool isAvailableForUpdate) {
    emit(ProfileState.profileUpdateAvaiailbilty(isAvailableForUpdate));
  }

  void emitDropdownGenderItem(String gender) {
    this.gender = gender;
    emit(
      ProfileState.changeDropdownGenderItem(gender),
    );
  }

  // void changeImage(BuildContext context, String image) async {
  //   await loaduserImage.showOptionsDialog(
  //     context,
  //     (imageFile) {
  //       profileimageFromDevice = imageFile.path;
  //       emit(ProfileState.changeCapturedImage(imageFile));
  //     },
  //   );
  // }

  Future<void> changeImageFromDevice(
      BuildContext context, String fieldKey) async {
    await loaduserImage.showOptionsDialog(
      context,
      (imageFile) {
        final path = imageFile.path;

        switch (fieldKey) {
          case 'training':
            drivingTrainingLicensePath = path;
            emit(ProfileState.trainingLicenseImageChanged(imageFile));
            emit(ProfileState.profileUpdateAvaiailbilty(false));
            break;
          case 'verified':
            verifiedDrivingLicensePath = path;
            emit(ProfileState.verifiedLicenseImageChanged(imageFile));
            emit(ProfileState.profileUpdateAvaiailbilty(false));
            break;
          case 'id':
            idCardImagePath = path;
            emit(ProfileState.idCardImageChanged(imageFile));
            break;
          case 'profile':
            profileimageFromDevice = imageFile.path;
            emit(ProfileState.changeCapturedImage(imageFile));
            emit(ProfileState.profileUpdateAvaiailbilty(false));
            break;
        }
      },
    );
  }

  void saveCapturedImage(String imagPath) {
    emit(const ProfileState.initial());
    emitUserDataEditingStates();
  }

  void cancelImageCapture() {
    // Reset to initial state to clear the captured image
    emit(const ProfileState.initial());
  }

  void makePhoneCall(String phoneNumber) async {
    final Uri url = Uri(scheme: 'tel', path: phoneNumber);
    if (await canLaunchUrl(url)) {
      await launchUrl(url, mode: LaunchMode.externalApplication);
    } else {
      throw 'Could not launch $url';
    }
  }

  void launchInstagram(String username) async {
    final url = Uri.parse('https://www.instagram.com/$username');
    if (await canLaunchUrl(url)) {
      await launchUrl(url, mode: LaunchMode.externalApplication);
    }
  }

  void launchTwitter(String username) async {
    final url = Uri.parse('https://twitter.com/$username');
    if (await canLaunchUrl(url)) {
      await launchUrl(url, mode: LaunchMode.externalApplication);
    }
  }

  Future<Map<String, dynamic>> getFormDataToSpecificRole() async {
    if (await getUserRole() == UserRole.trainer ||
        await getUserRole() == UserRole.driver) {
      return getTrainerFormData();
    } else if (await getUserRole() == UserRole.admin) {
      return getAdminFormData();
    }
    return {};
  }

  Future<Map<String, dynamic>> getTrainerFormData() async {
  final Map<String, dynamic> data = {
    'card_no': idCardImagePath,
    'care_name': carNameController.text,
    'experience': int.tryParse(experienceController.text),
  };

  final drivingLicense = await _prepareFileIfLocal(drivingTrainingLicensePath);
  if (drivingLicense != null) {
    data['Driving_Training_License'] = drivingLicense;
  }

  final idCardImage = await _prepareFileIfLocal(idCardImagePath);
  if (idCardImage != null) {
    data['card_no'] = idCardImage;
  }

  final verifiedLicense = await _prepareFileIfLocal(verifiedDrivingLicensePath);
  if (verifiedLicense != null) {
    data['Verified_Driving_License'] = verifiedLicense;
  }

  return data;
}

bool _isLocalFile(String? path) {
  if (path == null) return false;
  return path.startsWith('/') || path.contains(':\\');
}

Future<MultipartFile?> _prepareFileIfLocal(String? path) async {
  if (_isLocalFile(path)) {
    return MultipartFile.fromFile(path!);
  }
  return null;
}

  Map<String, dynamic> getAdminFormData() {
    return {
      'base_price': int.parse(basePriceController.text),
      'price_per_km': int.parse(pricePerKMController.text),
      'price_per_minute': int.parse(pricePerMinuteController.text),
      'commission': int.parse(commissionController.text),
    };
  }

  Future<UserRole> getUserRole() async {
    final userRole = await SharedPrefHelper.getInt(SharedPrefKeys.role);
    return UserRole.mapRole(
      userRole,
    );
  }
}
