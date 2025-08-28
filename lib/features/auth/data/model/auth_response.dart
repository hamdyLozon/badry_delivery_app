import 'package:badry_flutter_app/core/helper/base_response.dart';
import 'package:badry_flutter_app/features/booking/data/model/trainer_schedules.dart';
import 'package:json_annotation/json_annotation.dart';

part 'auth_response.g.dart';

@JsonSerializable()
class AuthResponse extends BaseResponse {
  final AuthData data;

  AuthResponse({
    required super.status,
    required super.message,
    required this.data,
  });

  factory AuthResponse.fromJson(Map<String, dynamic> json) =>
      _$AuthResponseFromJson(json);

  Map<String, dynamic> toJson() => _$AuthResponseToJson(this);
}

@JsonSerializable()
class AuthData {
  final UserData? user;
  @JsonKey(name: 'role')
  final List<int>? role;
  @JsonKey(name: 'role_number')
  final int? roleNumber;
  final String? token;

  AuthData({
    this.roleNumber,
    this.role,
    this.user,
    this.token,
  });

  factory AuthData.fromJson(Map<String, dynamic> json) =>
      _$AuthDataFromJson(json);

  Map<String, dynamic> toJson() => _$AuthDataToJson(this);
}

@JsonSerializable()
class UserData {
  final int id;
  @JsonKey(includeFromJson: false , includeToJson: false)
  String? idForFirebase;
  final String? gender;
  final String? name;
  @JsonKey(name: 'no_mobile')
  final String? noMobile;
  final String? city;
  final String? region;
  final String? code;
  final int? verified;
  final String? image;
  @JsonKey(name: 'no_reservation')
  final String? noReservation;
  @JsonKey(name: 'care_name')
  final String? careName;
  @JsonKey(name: 'Latitude')
  final String? latitude;
  @JsonKey(name: 'Longitude')
  final String? longitude;
  final String? distance;
  final String? time;
  final int? evaluation;
  final int? accepted;
  @JsonKey(name: 'price_hour')
  final int? priceHour;
  final int? experience;
  @JsonKey(name: 'card_no')
  final String? cardNo;
  @JsonKey(name: 'Driving_Training_License')
  final String? drivingTrainingLicense;
  @JsonKey(name: 'Bank_Account_Number')
  final String? bankAccountNumber;
  @JsonKey(name: 'Verified_Driving_License')
  final String? verifiedDrivingLicense;
  @JsonKey(name: 'Trainer_People_Problems')
  final int? trainerPeopleProblems;
  final String? balance;
  final int? commission;
  @JsonKey(name: 'price_per_km')
  final int? pricePerKm;
  @JsonKey(name: 'price_per_minute')
  final int? pricePerMinute;
  @JsonKey(name: 'base_price')
  final int? basePrice;
  @JsonKey(name: 'remember_token')
  final String? rememberToken;
  @JsonKey(name: 'trainer_schedules')
  final List<TrainerSchedules>? trainerSchedules;

  UserData({
    this.idForFirebase,
    this.trainerSchedules,
    required this.id,
    this.gender,
    this.name,
    this.noMobile,
    this.city,
    this.region,
    this.code,
    this.verified,
    this.image,
    this.noReservation,
    this.careName,
    this.latitude,
    this.longitude,
    this.distance,
    this.time,
    this.evaluation,
    this.accepted,
    this.priceHour,
    this.experience,
    this.cardNo,
    this.drivingTrainingLicense,
    this.bankAccountNumber,
    this.verifiedDrivingLicense,
    this.trainerPeopleProblems,
    this.balance,
    this.commission,
    this.basePrice,
    this.pricePerKm,
    this.pricePerMinute,
    this.rememberToken,
  });

  UserData copyWith({
    int? id,
    String? idForFirebase,
    String? gender,
    String? name,
    String? noMobile,
    String? city,
    String? region,
    String? code,
    int? verified,
    String? image,
    String? noReservation,
    String? careName,
    String? latitude,
    String? longitude,
    String? distance,
    String? time,
    int? evaluation,
    int? accepted,
    int? priceHour,
    int? experience,
    String? cardNo,
    String? drivingTrainingLicense,
    String? bankAccountNumber,
    String? verifiedDrivingLicense,
    int? trainerPeopleProblems,
    String? balance,
    int? commission,
    int? pricePerKm,
    int? pricePerMinute,
    int? basePrice,
    String? rememberToken,
    List<TrainerSchedules>? trainerSchedules,
  }) {
    return UserData(
      id: id ?? this.id,
      idForFirebase: idForFirebase ?? this.idForFirebase,
      gender: gender ?? this.gender,
      name: name ?? this.name,
      noMobile: noMobile ?? this.noMobile,
      city: city ?? this.city,
      region: region ?? this.region,
      code: code ?? this.code,
      verified: verified ?? this.verified,
      image: image ?? this.image,
      noReservation: noReservation ?? this.noReservation,
      careName: careName ?? this.careName,
      latitude: latitude ?? this.latitude,
      longitude: longitude ?? this.longitude,
      distance: distance ?? this.distance,
      time: time ?? this.time,
      evaluation: evaluation ?? this.evaluation,
      accepted: accepted ?? this.accepted,
      priceHour: priceHour ?? this.priceHour,
      experience: experience ?? this.experience,
      cardNo: cardNo ?? this.cardNo,
      drivingTrainingLicense:
          drivingTrainingLicense ?? this.drivingTrainingLicense,
      bankAccountNumber: bankAccountNumber ?? this.bankAccountNumber,
      verifiedDrivingLicense:
          verifiedDrivingLicense ?? this.verifiedDrivingLicense,
      trainerPeopleProblems:
          trainerPeopleProblems ?? this.trainerPeopleProblems,
      balance: balance ?? this.balance,
      commission: commission ?? this.commission,
      pricePerKm: pricePerKm ?? this.pricePerKm,
      pricePerMinute: pricePerMinute ?? this.pricePerMinute,
      basePrice: basePrice ?? this.basePrice,
      rememberToken: rememberToken ?? this.rememberToken,
      trainerSchedules: trainerSchedules ?? this.trainerSchedules,
    );
  }

  set setIdForFirebase(String value) {
    idForFirebase = value;
  }

  factory UserData.fromJson(Map<String, dynamic> json) =>
      _$UserDataFromJson(json);

  Map<String, dynamic> toJson() => _$UserDataToJson(this);
}
