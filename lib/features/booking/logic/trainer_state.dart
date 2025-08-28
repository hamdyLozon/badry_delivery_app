import 'package:badry_flutter_app/core/helper/base_response.dart';
import 'package:badry_flutter_app/core/networking/api_error_model.dart';
import 'package:badry_flutter_app/features/auth/data/model/auth_response.dart';
import 'package:badry_flutter_app/features/booking/data/model/days_and_time_response.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'trainer_state.freezed.dart';

@freezed
class TrainerState<T> with _$TrainerState<T> {
  const factory TrainerState.initial() = Initial;
  const factory TrainerState.getTrainerDataLoading() = TrainerDataLoading;
  const factory TrainerState.getTrainerDataSuccess(AuthResponse authResponse) =
      TrainerDataSuccess;
  const factory TrainerState.getTrainerDataError(ApiErrorModel apiErrorModel) =
      TrainerDataError;

  //All dayes
  const factory TrainerState.getAllDayesLoading() = AllDaysLoading;
  const factory TrainerState.getAllDayesSuccess(
      DaysAndTimeResponse dysAndTimeResponse) = AllDaysSuccess;
  const factory TrainerState.getAllDayesError(ApiErrorModel apiErrorModel) =
      AllDaysError;
  const factory TrainerState.selectDay(bool isSelectedDay) = DaySelection;

  //All times
  const factory TrainerState.getAllTimesLoading() = AllTimesLoading;
  const factory TrainerState.getAllTimesSuccess(
      DaysAndTimeResponse daysAndTimeResponse) = AllTimesSuccess;
  const factory TrainerState.getAllTimesError(ApiErrorModel apiErrorModel) =
      AllTimesError;
  const factory TrainerState.selectTime(bool isSelectedTime) = TimeSelection;
  
  //Booking Trainer Clinet
  const factory TrainerState.bookingTrainerClinetLoading() =
      TrainerClinetBookingLoading;
  const factory TrainerState.bookingTrainerClinetSuccess(
          BaseResponse bookingTrainerCliantResponse) =
      TrainerClinetBookingSuccess;
  const factory TrainerState.bookingTrainerClinetError(
      ApiErrorModel apiErrorModel) = TrainerClinetBookingError;
}
