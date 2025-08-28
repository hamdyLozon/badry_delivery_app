import 'package:badry_flutter_app/core/helper/base_response.dart';
import 'package:badry_flutter_app/core/networking/api_error_model.dart';
import 'package:badry_flutter_app/features/booking/data/model/days_and_time_response.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'trainer_selection_schedule_state.freezed.dart';

@freezed
class TrainerSelectionScheduleState<T> with _$TrainerSelectionScheduleState<T> {
  const factory TrainerSelectionScheduleState.initial() = Initial;

  //All dayes
  const factory TrainerSelectionScheduleState.getAllDayesLoading() =
      AllDaysLoading;
  const factory TrainerSelectionScheduleState.getAllDayesSuccess(
      DaysAndTimeResponse dysAndTimeResponse) = AllDaysSuccess;
  const factory TrainerSelectionScheduleState.getAllDayesError(
      ApiErrorModel apiErrorModel) = AllDaysError;
  const factory TrainerSelectionScheduleState.selectDay(bool isSelectedDay) =
      DaySelection;

  //All times
  const factory TrainerSelectionScheduleState.getAllTimesLoading() =
      AllTimesLoading;
  const factory TrainerSelectionScheduleState.getAllTimesSuccess(
      DaysAndTimeResponse daysAndTimeResponse) = AllTimesSuccess;
  const factory TrainerSelectionScheduleState.getAllTimesError(
      ApiErrorModel apiErrorModel) = AllTimesError;
  const factory TrainerSelectionScheduleState.selectTime(bool isSelectedTime) =
      TimeSelection;

  //Svae trainer selection timing
  const factory TrainerSelectionScheduleState.saveTrainerTimingLoading() =
      TrainerScheduleSelectionLoading;
  const factory TrainerSelectionScheduleState.saveTrainerTimingSuccess(
          BaseResponse bookingTrainerCliantResponse) =
      TrainerScheduleSelectionSuccess;
  const factory TrainerSelectionScheduleState.saveTrainerTimingError(
      ApiErrorModel apiErrorModel) = TrainerScheduleSelectionError;
}
