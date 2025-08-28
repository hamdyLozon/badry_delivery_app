import 'package:badry_flutter_app/core/helper/shared_pref_helper.dart';
import 'package:badry_flutter_app/features/trainer_schedules/data/model/trainer_schedule_reponse.dart';
import 'package:badry_flutter_app/features/trainer_schedules/data/repo/trainer_schedules_repo.dart';
import 'package:badry_flutter_app/features/trainer_schedules/logic/trainer_schedules_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class TrainerSchedulesCubit extends Cubit<TrainerSchedulesState> {
  final TrainerSchedulesRepo _trainerSchedulesRepo;

  TrainerScheduleReponse? trainerScheduleReponse;
  TrainerSchedulesCubit(this._trainerSchedulesRepo)
      : super(const TrainerSchedulesState.initial());

  void emitGetTrainerScheduleStates() async {
    emit(const TrainerSchedulesState.getTrainerScheduleLoading());
    final userData = await SharedPrefHelper.getUser();
    final response =
        await _trainerSchedulesRepo.getTrainerSchedules(userData!.user!.id);
    response.when(
      success: (trainerScheduleReponse) async {
        this.trainerScheduleReponse = trainerScheduleReponse;
        emit(TrainerSchedulesState.getTrainerScheduleSuccess(
            trainerScheduleReponse));
      },
      failure: (apiErrorModel) {
        emit(
          TrainerSchedulesState.getTrainerScheduleError(
            apiErrorModel,
          ),
        );
      },
    );
  }

  void emitDeleteTrainerScheduleStates(int scheduleId) async {
    emit(const TrainerSchedulesState.deleteTrainerScheduleLoading());
    final response =
        await _trainerSchedulesRepo.deleteTrainerSchedule(scheduleId);
    response.when(
      success: (trainerScheduleDeletionResponse) async {
        emit(TrainerSchedulesState.deleteTrainerScheduleSuccess(
            trainerScheduleDeletionResponse));
        emitGetTrainerScheduleStates();
      },
      failure: (apiErrorModel) {
        emit(
          TrainerSchedulesState.deleteTrainerScheduleError(
            apiErrorModel,
          ),
        );
      },
    );
  }
}
