// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'auth_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

AuthResponse _$AuthResponseFromJson(Map<String, dynamic> json) => AuthResponse(
      status: json['status'] as bool?,
      message: json['message'] as String?,
      data: AuthData.fromJson(json['data'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$AuthResponseToJson(AuthResponse instance) =>
    <String, dynamic>{
      'status': instance.status,
      'message': instance.message,
      'data': instance.data,
    };

AuthData _$AuthDataFromJson(Map<String, dynamic> json) => AuthData(
      roleNumber: (json['role_number'] as num?)?.toInt(),
      role: (json['role'] as List<dynamic>?)
          ?.map((e) => (e as num).toInt())
          .toList(),
      user: json['user'] == null
          ? null
          : UserData.fromJson(json['user'] as Map<String, dynamic>),
      token: json['token'] as String?,
    );

Map<String, dynamic> _$AuthDataToJson(AuthData instance) => <String, dynamic>{
      'user': instance.user,
      'role': instance.role,
      'role_number': instance.roleNumber,
      'token': instance.token,
    };

UserData _$UserDataFromJson(Map<String, dynamic> json) => UserData(
      trainerSchedules: (json['trainer_schedules'] as List<dynamic>?)
          ?.map((e) => TrainerSchedules.fromJson(e as Map<String, dynamic>))
          .toList(),
      id: (json['id'] as num).toInt(),
      gender: json['gender'] as String?,
      name: json['name'] as String?,
      noMobile: json['no_mobile'] as String?,
      city: json['city'] as String?,
      region: json['region'] as String?,
      code: json['code'] as String?,
      verified: (json['verified'] as num?)?.toInt(),
      image: json['image'] as String?,
      noReservation: json['no_reservation'] as String?,
      careName: json['care_name'] as String?,
      latitude: json['Latitude'] as String?,
      longitude: json['Longitude'] as String?,
      distance: json['distance'] as String?,
      time: json['time'] as String?,
      evaluation: (json['evaluation'] as num?)?.toInt(),
      accepted: (json['accepted'] as num?)?.toInt(),
      priceHour: (json['price_hour'] as num?)?.toInt(),
      experience: (json['experience'] as num?)?.toInt(),
      cardNo: json['card_no'] as String?,
      drivingTrainingLicense: json['Driving_Training_License'] as String?,
      bankAccountNumber: json['Bank_Account_Number'] as String?,
      verifiedDrivingLicense: json['Verified_Driving_License'] as String?,
      trainerPeopleProblems: (json['Trainer_People_Problems'] as num?)?.toInt(),
      balance: json['balance'] as String?,
      commission: (json['commission'] as num?)?.toInt(),
      basePrice: (json['base_price'] as num?)?.toInt(),
      pricePerKm: (json['price_per_km'] as num?)?.toInt(),
      pricePerMinute: (json['price_per_minute'] as num?)?.toInt(),
      rememberToken: json['remember_token'] as String?,
    );

Map<String, dynamic> _$UserDataToJson(UserData instance) => <String, dynamic>{
      'id': instance.id,
      'gender': instance.gender,
      'name': instance.name,
      'no_mobile': instance.noMobile,
      'city': instance.city,
      'region': instance.region,
      'code': instance.code,
      'verified': instance.verified,
      'image': instance.image,
      'no_reservation': instance.noReservation,
      'care_name': instance.careName,
      'Latitude': instance.latitude,
      'Longitude': instance.longitude,
      'distance': instance.distance,
      'time': instance.time,
      'evaluation': instance.evaluation,
      'accepted': instance.accepted,
      'price_hour': instance.priceHour,
      'experience': instance.experience,
      'card_no': instance.cardNo,
      'Driving_Training_License': instance.drivingTrainingLicense,
      'Bank_Account_Number': instance.bankAccountNumber,
      'Verified_Driving_License': instance.verifiedDrivingLicense,
      'Trainer_People_Problems': instance.trainerPeopleProblems,
      'balance': instance.balance,
      'commission': instance.commission,
      'price_per_km': instance.pricePerKm,
      'price_per_minute': instance.pricePerMinute,
      'base_price': instance.basePrice,
      'remember_token': instance.rememberToken,
      'trainer_schedules': instance.trainerSchedules,
    };
