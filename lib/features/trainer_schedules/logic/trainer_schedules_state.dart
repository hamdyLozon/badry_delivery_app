import 'package:badry_flutter_app/core/helper/base_response.dart';
import 'package:badry_flutter_app/core/networking/api_error_model.dart';
import 'package:badry_flutter_app/features/trainer_schedules/data/model/trainer_schedule_reponse.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'trainer_schedules_state.freezed.dart';

@freezed
class TrainerSchedulesState<T> with _$TrainerSchedulesState<T> {
  const factory TrainerSchedulesState.initial() = Initial;
  // Get trainer schedule
  const factory TrainerSchedulesState.getTrainerScheduleLoading() =
      TrainerScheduleLoading;
  const factory TrainerSchedulesState.getTrainerScheduleSuccess(
      TrainerScheduleReponse trainerScheduleReponse) = TrainerScheduleSuccess;
  const factory TrainerSchedulesState.getTrainerScheduleError(
      ApiErrorModel apiErrorModel) = TrainerScheduleError;
  // Delete trainer schedule
  const factory TrainerSchedulesState.deleteTrainerScheduleLoading() =
      TrainerScheduleDeletionLoading;
  const factory TrainerSchedulesState.deleteTrainerScheduleSuccess(
          BaseResponse trainerScheduleDeletionResponse) =
      TrainerScheduleDeletionSuccess;
  const factory TrainerSchedulesState.deleteTrainerScheduleError(
      ApiErrorModel apiErrorModel) = TrainerScheduleDeletionError;
}
